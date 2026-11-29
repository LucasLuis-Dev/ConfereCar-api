package br.com.conferecar.api.domain.port.out;

import java.util.UUID;

public interface ProcessedEventRepositoryPort {

    boolean alreadyProcessed(UUID eventId);

    void markProcessed(UUID eventId, String eventType);
}
