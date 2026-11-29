package br.com.conferecar.api.domain.model;

import java.util.List;

public record VehicleChecklist(
        String brandSlug,
        String generationSlug,
        String displayName,
        List<ChecklistItem> items
) {
}
