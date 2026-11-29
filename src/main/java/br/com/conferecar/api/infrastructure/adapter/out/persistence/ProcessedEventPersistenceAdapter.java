package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import br.com.conferecar.api.domain.port.out.ProcessedEventRepositoryPort;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.ProcessedEventEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.repository.ProcessedEventJpaRepository;
import java.time.OffsetDateTime;
import java.util.UUID;
import org.springframework.stereotype.Component;

@Component
public class ProcessedEventPersistenceAdapter implements ProcessedEventRepositoryPort {

    private final ProcessedEventJpaRepository repository;

    public ProcessedEventPersistenceAdapter(ProcessedEventJpaRepository repository) {
        this.repository = repository;
    }

    @Override
    public boolean alreadyProcessed(UUID eventId) {
        return repository.existsById(eventId);
    }

    @Override
    public void markProcessed(UUID eventId, String eventType) {
        repository.save(new ProcessedEventEntity(eventId, eventType, OffsetDateTime.now()));
    }
}
