package br.com.conferecar.api.domain.port.out;

import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.PricingSyncTarget;
import br.com.conferecar.api.domain.model.SitemapEntry;
import br.com.conferecar.api.domain.model.VehicleChecklist;
import br.com.conferecar.api.domain.model.VehicleDetail;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase.ApplyApprovedKnowledgeCommand;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase.UpdateFipeReferenceCommand;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase.UpdateMaintenanceBasketCommand;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface VehicleCatalogRepositoryPort {

    PageResult<VehicleSummary> search(VehicleSearchCriteria criteria);

    Optional<VehicleDetail> findDetailBySlugs(String brandSlug, String generationSlug);

    Optional<VehicleChecklist> findChecklistBySlugs(String brandSlug, String generationSlug);

    List<SitemapEntry> findAllPublishedForSitemap();

    List<PricingSyncTarget> findAllPublishedPricingTargets();

    Optional<UUID> applyApprovedKnowledge(ApplyApprovedKnowledgeCommand command);

    Optional<UUID> updateMaintenanceBasket(UpdateMaintenanceBasketCommand command);

    Optional<UUID> updateFipeReference(UpdateFipeReferenceCommand command);
}
