package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import br.com.conferecar.api.domain.model.ChecklistItem;
import br.com.conferecar.api.domain.model.ChronicDefect;
import br.com.conferecar.api.domain.model.FipeHistoryPoint;
import br.com.conferecar.api.domain.model.FipeReference;
import br.com.conferecar.api.domain.model.MaintenanceBasket;
import br.com.conferecar.api.domain.model.MaintenanceBasketItem;
import br.com.conferecar.api.domain.model.OwnerReview;
import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.PricingSyncTarget;
import br.com.conferecar.api.domain.model.RealConsumption;
import br.com.conferecar.api.domain.model.ReviewVideo;
import br.com.conferecar.api.domain.model.SitemapEntry;
import br.com.conferecar.api.domain.model.TechnicalSpecs;
import br.com.conferecar.api.domain.model.VehicleChecklist;
import br.com.conferecar.api.domain.model.VehicleDetail;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSortOption;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase.ApplyApprovedKnowledgeCommand;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase.UpdateFipeReferenceCommand;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase.UpdateMaintenanceBasketCommand;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.BasketItemJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.ConsumptionJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.ProsConsJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.SpecsJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.ChecklistItemEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.ChronicDefectEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.FipePriceHistoryEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.FipeSnapshotEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.MaintenanceBasketSnapshotEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.VehicleGenerationEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.repository.FipePriceHistoryJpaRepository;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.repository.VehicleGenerationJpaRepository;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class VehicleCatalogPersistenceAdapter implements VehicleCatalogRepositoryPort {

    private static final int STALE_BASKET_DAYS = 14;

    private final VehicleGenerationJpaRepository generationRepository;
    private final FipePriceHistoryJpaRepository fipeHistoryRepository;

    public VehicleCatalogPersistenceAdapter(
            VehicleGenerationJpaRepository generationRepository,
            FipePriceHistoryJpaRepository fipeHistoryRepository
    ) {
        this.generationRepository = generationRepository;
        this.fipeHistoryRepository = fipeHistoryRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public PageResult<VehicleSummary> search(VehicleSearchCriteria criteria) {
        Specification<VehicleGenerationEntity> spec = VehicleGenerationSpecifications.fromCriteria(criteria);
        Pageable pageable = PageRequest.of(criteria.page(), criteria.size(), resolveSort(criteria.sort()));
        Page<VehicleGenerationEntity> result = generationRepository.findAll(spec, pageable);
        List<VehicleSummary> items = result.getContent().stream().map(this::toSummary).toList();
        return new PageResult<>(items, result.getNumber(), result.getSize(), result.getTotalElements(), result.getTotalPages());
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<VehicleDetail> findDetailBySlugs(String brandSlug, String generationSlug) {
        return generationRepository.findPublishedBySlugs(brandSlug, generationSlug)
                .map(this::toDetail);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<VehicleChecklist> findChecklistBySlugs(String brandSlug, String generationSlug) {
        return generationRepository.findPublishedBySlugs(brandSlug, generationSlug)
                .map(entity -> new VehicleChecklist(
                        entity.getModel().getBrand().getSlug(),
                        entity.getSlug(),
                        entity.getDisplayName(),
                        entity.getChecklistItems().stream().map(this::toChecklistItem).toList()
                ));
    }

    @Override
    @Transactional(readOnly = true)
    public List<SitemapEntry> findAllPublishedForSitemap() {
        return generationRepository.findAllPublishedForSitemap().stream()
                .map(p -> new SitemapEntry(p.getBrandSlug(), p.getGenerationSlug(), p.getUpdatedAt()))
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<PricingSyncTarget> findAllPublishedPricingTargets() {
        return generationRepository.findAllPublishedWithPricing().stream()
                .map(entity -> {
                    List<String> categories = entity.getMaintenanceBasket() != null
                            && entity.getMaintenanceBasket().getItems() != null
                            ? entity.getMaintenanceBasket().getItems().stream()
                                    .map(BasketItemJson::partCategory)
                                    .toList()
                            : List.of();
                    FipeSnapshotEntity fipe = entity.getFipeSnapshot();
                    return new PricingSyncTarget(
                            entity.getId(),
                            entity.getModel().getBrand().getSlug(),
                            entity.getModel().getBrand().getName(),
                            entity.getModel().getName(),
                            entity.getSlug(),
                            entity.getDisplayName(),
                            entity.getYearStart(),
                            entity.getYearEnd(),
                            fipe != null ? fipe.getFipeCode() : null,
                            fipe != null ? fipe.getReferenceYear() : entity.getYearStart(),
                            fipe != null ? fipe.getFipePriceBrl() : null,
                            categories
                    );
                })
                .toList();
    }

    @Override
    @Transactional
    public Optional<UUID> applyApprovedKnowledge(ApplyApprovedKnowledgeCommand command) {
        return generationRepository.findAnyBySlugs(command.brandSlug(), command.generationSlug())
                .map(entity -> {
                    entity.setProsCons(new ProsConsJson(command.pros(), command.cons()));
                    if (command.realConsumption() != null) {
                        entity.setConsumption(new ConsumptionJson(
                                command.realConsumption().urbanKmL(),
                                command.realConsumption().highwayKmL(),
                                command.realConsumption().notes()
                        ));
                    }

                    entity.getChronicDefects().clear();
                    for (var defect : command.chronicDefects()) {
                        entity.getChronicDefects().add(new ChronicDefectEntity(
                                UUID.randomUUID(),
                                entity,
                                defect.title(),
                                defect.description(),
                                defect.severity(),
                                defect.recurrenceScore(),
                                defect.estimatedRepairCostBrl(),
                                defect.sourceCount()
                        ));
                    }

                    entity.getChecklistItems().clear();
                    int order = 1;
                    for (var item : command.checklistItems()) {
                        entity.getChecklistItems().add(new ChecklistItemEntity(
                                UUID.randomUUID(),
                                entity,
                                item.category(),
                                item.title(),
                                item.inspectionInstruction(),
                                item.priority(),
                                order++
                        ));
                    }

                    entity.setUpdatedAt(command.approvedAt() != null ? command.approvedAt() : OffsetDateTime.now());
                    generationRepository.save(entity);
                    return entity.getId();
                });
    }

    @Override
    @Transactional
    public Optional<UUID> updateMaintenanceBasket(UpdateMaintenanceBasketCommand command) {
        return generationRepository.findAnyBySlugs(command.brandSlug(), command.generationSlug())
                .map(entity -> {
                    List<BasketItemJson> jsonItems = command.items().stream()
                            .map(i -> new BasketItemJson(
                                    i.partCategory(),
                                    i.partName(),
                                    i.medianPriceBrl(),
                                    i.sampleSize(),
                                    i.trustedBrands()
                            ))
                            .toList();

                    OffsetDateTime collectedAt = command.collectedAt() != null
                            ? command.collectedAt()
                            : OffsetDateTime.now();

                    MaintenanceBasketSnapshotEntity snapshot = entity.getMaintenanceBasket();
                    if (snapshot == null) {
                        snapshot = new MaintenanceBasketSnapshotEntity(
                                entity,
                                command.totalMedianBrl(),
                                command.maintenanceTier(),
                                jsonItems,
                                collectedAt
                        );
                        entity.setMaintenanceBasket(snapshot);
                    } else {
                        snapshot.setTotalMedianBrl(command.totalMedianBrl());
                        snapshot.setMaintenanceTier(command.maintenanceTier());
                        snapshot.setItems(jsonItems);
                        snapshot.setCollectedAt(collectedAt);
                    }

                    entity.setMaintenanceTier(command.maintenanceTier());
                    entity.setUpdatedAt(collectedAt);
                    generationRepository.save(entity);
                    return entity.getId();
                });
    }

    @Override
    @Transactional
    public Optional<UUID> updateFipeReference(UpdateFipeReferenceCommand command) {
        return generationRepository.findAnyBySlugs(command.brandSlug(), command.generationSlug())
                .map(entity -> {
                    OffsetDateTime updatedAt = command.updatedAt() != null
                            ? command.updatedAt()
                            : OffsetDateTime.now();
                    LocalDate monthDate = PortugueseMonthParser.parseMonthDate(command.referenceMonth(), updatedAt);

                    FipePriceHistoryEntity historyEntry = fipeHistoryRepository
                            .findByGenerationIdAndMonthDate(entity.getId(), monthDate)
                            .orElse(null);
                    if (historyEntry == null) {
                        historyEntry = new FipePriceHistoryEntity(
                                UUID.randomUUID(),
                                entity,
                                command.fipeCode(),
                                command.referenceMonth(),
                                monthDate,
                                command.fipePriceBrl(),
                                "FIPE_API",
                                updatedAt
                        );
                    } else {
                        historyEntry.setFipeCode(command.fipeCode());
                        historyEntry.setReferenceMonth(command.referenceMonth());
                        historyEntry.setFipePriceBrl(command.fipePriceBrl());
                        historyEntry.setSource("FIPE_API");
                        historyEntry.setRecordedAt(updatedAt);
                    }
                    fipeHistoryRepository.save(historyEntry);

                    FipeSnapshotEntity fipe = entity.getFipeSnapshot();
                    if (fipe == null) {
                        fipe = new FipeSnapshotEntity(
                                entity,
                                command.fipeCode(),
                                command.referenceMonth(),
                                command.referenceYear(),
                                command.fipePriceBrl(),
                                command.recommendedCashMinBrl(),
                                command.recommendedCashMaxBrl(),
                                updatedAt
                        );
                        entity.setFipeSnapshot(fipe);
                        entity.setUpdatedAt(updatedAt);
                    } else {
                        LocalDate currentMonthDate = PortugueseMonthParser.parseMonthDate(
                                fipe.getReferenceMonth(),
                                fipe.getUpdatedAt()
                        );
                        if (!monthDate.isBefore(currentMonthDate)) {
                            fipe.setFipeCode(command.fipeCode());
                            fipe.setReferenceMonth(command.referenceMonth());
                            fipe.setReferenceYear(command.referenceYear());
                            fipe.setFipePriceBrl(command.fipePriceBrl());
                            fipe.setRecommendedCashMinBrl(command.recommendedCashMinBrl());
                            fipe.setRecommendedCashMaxBrl(command.recommendedCashMaxBrl());
                            fipe.setUpdatedAt(updatedAt);
                            entity.setUpdatedAt(updatedAt);
                        }
                    }

                    generationRepository.save(entity);
                    return entity.getId();
                });
    }

    private Sort resolveSort(VehicleSortOption sort) {
        if (sort == null) {
            return Sort.by(Sort.Direction.DESC, "popularityScore");
        }
        return switch (sort) {
            case PRICE_ASC -> Sort.by(Sort.Direction.ASC, "fipeSnapshot.fipePriceBrl");
            case PRICE_DESC -> Sort.by(Sort.Direction.DESC, "fipeSnapshot.fipePriceBrl");
            case MAINTENANCE_ASC -> Sort.by(Sort.Direction.ASC, "maintenanceBasket.totalMedianBrl");
            case POPULARITY_DESC -> Sort.by(Sort.Direction.DESC, "popularityScore");
        };
    }

    private VehicleSummary toSummary(VehicleGenerationEntity entity) {
        BigDecimal fipePrice = entity.getFipeSnapshot() != null
                ? entity.getFipeSnapshot().getFipePriceBrl()
                : null;
        String fipeRefMonth = entity.getFipeSnapshot() != null
                ? entity.getFipeSnapshot().getReferenceMonth()
                : null;
        Integer fipeRefYear = entity.getFipeSnapshot() != null
                ? entity.getFipeSnapshot().getReferenceYear()
                : null;
        BigDecimal basketPrice = entity.getMaintenanceBasket() != null
                ? entity.getMaintenanceBasket().getTotalMedianBrl()
                : null;

        return new VehicleSummary(
                entity.getId(),
                entity.getModel().getBrand().getName(),
                entity.getModel().getBrand().getSlug(),
                entity.getModel().getName(),
                entity.getSlug(),
                entity.getDisplayName(),
                entity.getEngineCode(),
                entity.getYearStart(),
                entity.getYearEnd(),
                entity.getTransmission(),
                fipePrice,
                fipeRefMonth,
                fipeRefYear,
                basketPrice,
                entity.getMaintenanceTier(),
                entity.getOwnerRating(),
                entity.getUsageProfiles() != null ? entity.getUsageProfiles() : List.of(),
                entity.getThumbnailUrl()
        );
    }

    private VehicleDetail toDetail(VehicleGenerationEntity entity) {
        SpecsJson specsJson = entity.getSpecs();
        TechnicalSpecs specs = specsJson == null ? null : new TechnicalSpecs(
                specsJson.displacementCc(),
                specsJson.powerHp(),
                specsJson.torqueKgfm(),
                specsJson.fuelType(),
                specsJson.timingType(),
                specsJson.trunkCapacityLiters()
        );

        ConsumptionJson consumptionJson = entity.getConsumption();
        RealConsumption consumption = consumptionJson == null ? null : new RealConsumption(
                consumptionJson.urbanKmL(),
                consumptionJson.highwayKmL(),
                consumptionJson.notes()
        );

        ProsConsJson prosCons = entity.getProsCons();
        List<String> pros = prosCons != null && prosCons.pros() != null ? prosCons.pros() : List.of();
        List<String> cons = prosCons != null && prosCons.cons() != null ? prosCons.cons() : List.of();

        List<ChronicDefect> defects = entity.getChronicDefects().stream()
                .map(d -> new ChronicDefect(
                        d.getId(),
                        d.getTitle(),
                        d.getDescription(),
                        d.getSeverity(),
                        d.getRecurrenceScore(),
                        d.getEstimatedRepairCostBrl(),
                        d.getSourceCount()
                ))
                .toList();

        MaintenanceBasket basket = null;
        if (entity.getMaintenanceBasket() != null) {
            MaintenanceBasketSnapshotEntity b = entity.getMaintenanceBasket();
            boolean stale = b.getCollectedAt().isBefore(OffsetDateTime.now().minusDays(STALE_BASKET_DAYS));
            List<MaintenanceBasketItem> basketItems = b.getItems().stream()
                    .map(i -> new MaintenanceBasketItem(
                            i.partCategory(),
                            i.partName(),
                            i.medianPriceBrl(),
                            i.sampleSize(),
                            i.trustedBrands()
                    ))
                    .toList();
            basket = new MaintenanceBasket(b.getTotalMedianBrl(), b.getCollectedAt(), stale, basketItems);
        }

        FipeReference fipe = null;
        if (entity.getFipeSnapshot() != null) {
            FipeSnapshotEntity f = entity.getFipeSnapshot();
            fipe = new FipeReference(
                    f.getFipeCode(),
                    f.getReferenceMonth(),
                    f.getFipePriceBrl(),
                    f.getRecommendedCashMinBrl(),
                    f.getRecommendedCashMaxBrl(),
                    f.getUpdatedAt()
            );
        }

        List<FipeHistoryPoint> fipeHistory = fipeHistoryRepository
                .findByGenerationIdOrderByMonthDateAsc(entity.getId())
                .stream()
                .map(h -> new FipeHistoryPoint(
                        h.getReferenceMonth(),
                        h.getMonthDate(),
                        h.getFipePriceBrl(),
                        h.getSource()
                ))
                .toList();

        List<ChecklistItem> checklist = entity.getChecklistItems().stream()
                .map(this::toChecklistItem)
                .toList();

        List<OwnerReview> reviews = entity.getOwnerReviews().stream()
                .map(r -> new OwnerReview(
                        r.getId(),
                        r.getAuthorLabel(),
                        r.getSourcePlatform(),
                        r.getSourceUrl(),
                        r.getRating(),
                        r.getQuote(),
                        r.getHelpfulCount(),
                        r.getCreatedAt()
                ))
                .toList();

        List<ReviewVideo> videos = entity.getReviewVideos().stream()
                .map(v -> new ReviewVideo(
                        v.getId(),
                        v.getYoutubeVideoId(),
                        v.getChannelName(),
                        v.getTitle(),
                        v.getChannelOpinion(),
                        v.getVerdict(),
                        v.getDisplayOrder()
                ))
                .toList();

        return new VehicleDetail(
                toSummary(entity),
                specs,
                consumption,
                pros,
                cons,
                defects,
                basket,
                fipe,
                fipeHistory,
                checklist,
                entity.getReviewConsensus(),
                reviews,
                videos,
                entity.getUpdatedAt()
        );
    }

    private ChecklistItem toChecklistItem(ChecklistItemEntity item) {
        return new ChecklistItem(
                item.getId(),
                item.getCategory(),
                item.getTitle(),
                item.getInspectionInstruction(),
                item.getPriority(),
                item.getDisplayOrder()
        );
    }
}
