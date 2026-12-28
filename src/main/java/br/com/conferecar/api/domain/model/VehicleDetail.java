package br.com.conferecar.api.domain.model;

import java.time.OffsetDateTime;
import java.util.List;

public record VehicleDetail(
        VehicleSummary summary,
        TechnicalSpecs specs,
        RealConsumption realConsumption,
        List<String> pros,
        List<String> cons,
        List<ChronicDefect> chronicDefects,
        MaintenanceBasket maintenanceBasket,
        FipeReference fipeReference,
        List<FipeHistoryPoint> fipeHistory,
        List<ChecklistItem> checklistItems,
        String reviewConsensus,
        List<OwnerReview> ownerReviews,
        List<ReviewVideo> reviewVideos,
        OffsetDateTime updatedAt
) {
}
