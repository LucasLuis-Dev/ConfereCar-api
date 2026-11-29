package br.com.conferecar.api.infrastructure.adapter.out.persistence.repository;

import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.ProcessedEventEntity;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProcessedEventJpaRepository extends JpaRepository<ProcessedEventEntity, UUID> {
}
