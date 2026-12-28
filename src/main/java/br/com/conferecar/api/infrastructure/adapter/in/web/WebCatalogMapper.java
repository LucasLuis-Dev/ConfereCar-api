package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.model.Brand;
import br.com.conferecar.api.domain.model.ChecklistItem;
import br.com.conferecar.api.domain.model.FipeReference;
import br.com.conferecar.api.domain.model.MaintenanceBasket;
import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.RealConsumption;
import br.com.conferecar.api.domain.model.SitemapEntry;
import br.com.conferecar.api.domain.model.TechnicalSpecs;
import br.com.conferecar.api.domain.model.VehicleChecklist;
import br.com.conferecar.api.domain.model.VehicleDetail;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.PagedVehicleResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.SitemapVehicleEntryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleCardSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleChecklistResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.ChecklistItemResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.ChronicDefectResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.FipeHistoryPointResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.FipeReferenceSnapshotResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.MaintenanceBasketSnapshotResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.MaintenanceBasketSnapshotResponse.MaintenanceBasketItemResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.OwnerReviewResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.RealConsumptionResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.ReviewVideoResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.TechnicalSpecsResponse;
import java.util.List;
import org.springframework.stereotype.Component;

@Component
public class WebCatalogMapper {

    public BrandSummaryResponse toResponse(Brand brand) {
        return new BrandSummaryResponse(
                brand.id(),
                brand.name(),
                brand.slug(),
                brand.logoUrl(),
                brand.vehicleCount()
        );
    }

    public VehicleCardSummaryResponse toResponse(VehicleSummary summary) {
        return new VehicleCardSummaryResponse(
                summary.id(),
                summary.brandName(),
                summary.brandSlug(),
                summary.modelName(),
                summary.generationSlug(),
                summary.displayName(),
                summary.engineCode(),
                summary.yearStart(),
                summary.yearEnd(),
                summary.transmission(),
                summary.fipePriceBrl(),
                summary.fipeReferenceMonth(),
                summary.fipeReferenceYear(),
                summary.maintenanceBasketBrl(),
                summary.maintenanceTier(),
                summary.ownerRating(),
                summary.usageProfiles() != null ? List.copyOf(summary.usageProfiles()) : List.of(),
                summary.thumbnailUrl()
        );
    }

    public PagedVehicleResponse toResponse(PageResult<VehicleSummary> page) {
        return new PagedVehicleResponse(
                page.content().stream().map(this::toResponse).toList(),
                page.page(),
                page.size(),
                page.totalElements(),
                page.totalPages()
        );
    }

    public VehicleDetailResponse toResponse(VehicleDetail detail) {
        return new VehicleDetailResponse(
                toResponse(detail.summary()),
                toSpecsResponse(detail.specs()),
                toConsumptionResponse(detail.realConsumption()),
                detail.pros() != null ? List.copyOf(detail.pros()) : List.of(),
                detail.cons() != null ? List.copyOf(detail.cons()) : List.of(),
                detail.chronicDefects().stream()
                        .map(d -> new ChronicDefectResponse(
                                d.id(),
                                d.title(),
                                d.description(),
                                d.severity(),
                                d.recurrenceScore(),
                                d.estimatedRepairCostBrl(),
                                d.sourceCount()
                        ))
                        .toList(),
                toBasketResponse(detail.maintenanceBasket()),
                toFipeResponse(detail.fipeReference()),
                detail.fipeHistory() == null ? List.of() : detail.fipeHistory().stream()
                        .map(h -> new FipeHistoryPointResponse(
                                h.referenceMonth(),
                                h.monthDate(),
                                h.fipePriceBrl(),
                                h.source()
                        ))
                        .toList(),
                detail.checklistItems().stream().map(this::toChecklistItemResponse).toList(),
                detail.reviewConsensus(),
                detail.ownerReviews() == null ? List.of() : detail.ownerReviews().stream()
                        .map(r -> new OwnerReviewResponse(
                                r.id(),
                                r.authorLabel(),
                                r.sourcePlatform(),
                                r.sourceUrl(),
                                r.rating(),
                                r.quote(),
                                r.helpfulCount(),
                                r.createdAt()
                        ))
                        .toList(),
                detail.reviewVideos() == null ? List.of() : detail.reviewVideos().stream()
                        .map(v -> new ReviewVideoResponse(
                                v.id(),
                                v.youtubeVideoId(),
                                v.channelName(),
                                v.title(),
                                v.channelOpinion(),
                                v.verdict(),
                                v.displayOrder()
                        ))
                        .toList(),
                detail.updatedAt()
        );
    }

    public VehicleChecklistResponse toResponse(VehicleChecklist checklist) {
        return new VehicleChecklistResponse(
                checklist.brandSlug(),
                checklist.generationSlug(),
                checklist.displayName(),
                checklist.items().stream().map(this::toChecklistItemResponse).toList()
        );
    }

    public SitemapVehicleEntryResponse toResponse(SitemapEntry entry) {
        return new SitemapVehicleEntryResponse(entry.brandSlug(), entry.generationSlug(), entry.updatedAt());
    }

    private TechnicalSpecsResponse toSpecsResponse(TechnicalSpecs specs) {
        if (specs == null) {
            return null;
        }
        return new TechnicalSpecsResponse(
                specs.displacementCc(),
                specs.powerHp(),
                specs.torqueKgfm(),
                specs.fuelType(),
                specs.timingType(),
                specs.trunkCapacityLiters()
        );
    }

    private RealConsumptionResponse toConsumptionResponse(RealConsumption consumption) {
        if (consumption == null) {
            return null;
        }
        return new RealConsumptionResponse(
                consumption.urbanKmL(),
                consumption.highwayKmL(),
                consumption.notes()
        );
    }

    private MaintenanceBasketSnapshotResponse toBasketResponse(MaintenanceBasket basket) {
        if (basket == null) {
            return null;
        }
        List<MaintenanceBasketItemResponse> items = basket.items().stream()
                .map(item -> new MaintenanceBasketItemResponse(
                        item.partCategory(),
                        item.partName(),
                        item.medianPriceBrl(),
                        item.sampleSize(),
                        item.trustedBrands() != null ? List.copyOf(item.trustedBrands()) : List.of()
                ))
                .toList();
        return new MaintenanceBasketSnapshotResponse(
                basket.totalMedianBrl(),
                basket.collectedAt(),
                basket.staleData(),
                items
        );
    }

    private FipeReferenceSnapshotResponse toFipeResponse(FipeReference fipe) {
        if (fipe == null) {
            return null;
        }
        return new FipeReferenceSnapshotResponse(
                fipe.fipeCode(),
                fipe.referenceMonth(),
                fipe.fipePriceBrl(),
                fipe.recommendedCashMinBrl(),
                fipe.recommendedCashMaxBrl(),
                fipe.updatedAt()
        );
    }

    private ChecklistItemResponse toChecklistItemResponse(ChecklistItem item) {
        return new ChecklistItemResponse(
                item.id(),
                item.category(),
                item.title(),
                item.inspectionInstruction(),
                item.priority(),
                item.displayOrder()
        );
    }
}
