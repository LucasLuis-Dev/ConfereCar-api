package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import br.com.conferecar.api.domain.model.ChecklistCategory;
import br.com.conferecar.api.domain.model.ChecklistPriority;
import br.com.conferecar.api.domain.model.DefectSeverity;
import br.com.conferecar.api.domain.model.FuelType;
import br.com.conferecar.api.domain.model.TimingType;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

public record VehicleDetailResponse(
        VehicleCardSummaryResponse summary,
        TechnicalSpecsResponse specs,
        RealConsumptionResponse realConsumption,
        List<String> pros,
        List<String> cons,
        List<ChronicDefectResponse> chronicDefects,
        MaintenanceBasketSnapshotResponse maintenanceBasket,
        FipeReferenceSnapshotResponse fipeReference,
        List<FipeHistoryPointResponse> fipeHistory,
        List<ChecklistItemResponse> checklistItems,
        String reviewConsensus,
        List<OwnerReviewResponse> ownerReviews,
        List<ReviewVideoResponse> reviewVideos,
        OffsetDateTime updatedAt
) {
    public record TechnicalSpecsResponse(
            Integer displacementCc,
            Integer powerHp,
            BigDecimal torqueKgfm,
            FuelType fuelType,
            TimingType timingType,
            Integer trunkCapacityLiters
    ) {
    }

    public record RealConsumptionResponse(
            BigDecimal urbanKmL,
            BigDecimal highwayKmL,
            String notes
    ) {
    }

    public record ChronicDefectResponse(
            UUID id,
            String title,
            String description,
            DefectSeverity severity,
            double recurrenceScore,
            BigDecimal estimatedRepairCostBrl,
            int sourceCount
    ) {
    }

    public record MaintenanceBasketSnapshotResponse(
            BigDecimal totalMedianBrl,
            OffsetDateTime collectedAt,
            boolean staleData,
            List<MaintenanceBasketItemResponse> items
    ) {
        public record MaintenanceBasketItemResponse(
                String partCategory,
                String partName,
                BigDecimal medianPriceBrl,
                int sampleSize,
                List<String> trustedBrands
        ) {
        }
    }

    public record FipeReferenceSnapshotResponse(
            String fipeCode,
            String referenceMonth,
            BigDecimal fipePriceBrl,
            BigDecimal recommendedCashMinBrl,
            BigDecimal recommendedCashMaxBrl,
            OffsetDateTime updatedAt
    ) {
    }

    public record FipeHistoryPointResponse(
            String referenceMonth,
            LocalDate monthDate,
            BigDecimal fipePriceBrl,
            String source
    ) {
    }

    public record ChecklistItemResponse(
            UUID id,
            ChecklistCategory category,
            String title,
            String inspectionInstruction,
            ChecklistPriority priority,
            int displayOrder
    ) {
    }

    public record OwnerReviewResponse(
            UUID id,
            String authorLabel,
            String sourcePlatform,
            String sourceUrl,
            BigDecimal rating,
            String quote,
            int helpfulCount,
            OffsetDateTime createdAt
    ) {
    }

    public record ReviewVideoResponse(
            UUID id,
            String youtubeVideoId,
            String channelName,
            String title,
            String channelOpinion,
            String verdict,
            int displayOrder
    ) {
    }
}
