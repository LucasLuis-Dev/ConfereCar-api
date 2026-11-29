package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import java.util.List;

public record PagedVehicleResponse(
        List<VehicleCardSummaryResponse> content,
        int page,
        int size,
        long totalElements,
        int totalPages
) {
}
