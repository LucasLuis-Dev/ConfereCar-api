package br.com.conferecar.api.infrastructure.adapter.in.messaging;

import java.time.OffsetDateTime;
import java.util.UUID;

public record EventEnvelope<T>(
        UUID eventId,
        String eventType,
        OffsetDateTime occurredAt,
        String schemaVersion,
        UUID correlationId,
        T payload
) {
}
