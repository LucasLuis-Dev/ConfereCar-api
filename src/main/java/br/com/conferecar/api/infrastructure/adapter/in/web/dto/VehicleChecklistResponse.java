package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse.ChecklistItemResponse;
import java.util.List;

public record VehicleChecklistResponse(
        String brandSlug,
        String generationSlug,
        String displayName,
        List<ChecklistItemResponse> items
) {
}
