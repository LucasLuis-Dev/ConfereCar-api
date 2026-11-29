package br.com.conferecar.api.domain.port.in;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

public interface UpdateFipeReferenceUseCase {

    void update(UpdateFipeReferenceCommand command);

    record UpdateFipeReferenceCommand(
            UUID eventId,
            UUID correlationId,
            String brandSlug,
            String generationSlug,
            String fipeCode,
            String referenceMonth,
            int referenceYear,
            BigDecimal fipePriceBrl,
            BigDecimal recommendedCashMinBrl,
            BigDecimal recommendedCashMaxBrl,
            OffsetDateTime updatedAt
    ) {
    }
}
