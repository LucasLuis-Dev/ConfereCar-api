package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.ChecklistCategory;
import br.com.conferecar.api.domain.model.ChecklistPriority;
import br.com.conferecar.api.domain.model.DefectSeverity;
import br.com.conferecar.api.domain.model.RealConsumption;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

public interface ApplyApprovedKnowledgeUseCase {

    void apply(ApplyApprovedKnowledgeCommand command);

    record ApplyApprovedKnowledgeCommand(
            UUID eventId,
            UUID correlationId,
            String brandSlug,
            String generationSlug,
            List<String> pros,
            List<String> cons,
            RealConsumption realConsumption,
            List<DefectEntry> chronicDefects,
            List<ChecklistEntry> checklistItems,
            OffsetDateTime approvedAt
    ) {
        public record DefectEntry(
                String title,
                String description,
                DefectSeverity severity,
                double recurrenceScore,
                BigDecimal estimatedRepairCostBrl,
                int sourceCount
        ) {
        }

        public record ChecklistEntry(
                ChecklistCategory category,
                String title,
                String inspectionInstruction,
                ChecklistPriority priority
        ) {
        }
    }
}
