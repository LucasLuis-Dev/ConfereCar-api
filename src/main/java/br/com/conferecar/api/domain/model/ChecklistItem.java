package br.com.conferecar.api.domain.model;

import java.util.UUID;

public record ChecklistItem(
        UUID id,
        ChecklistCategory category,
        String title,
        String inspectionInstruction,
        ChecklistPriority priority,
        int displayOrder
) {
}
