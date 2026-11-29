package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.util.UUID;

public record ChronicDefect(
        UUID id,
        String title,
        String description,
        DefectSeverity severity,
        double recurrenceScore,
        BigDecimal estimatedRepairCostBrl,
        int sourceCount
) {
}
