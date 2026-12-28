package br.com.conferecar.api.infrastructure.adapter.out.persistence.repository;

import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.FipePriceHistoryEntity;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FipePriceHistoryJpaRepository extends JpaRepository<FipePriceHistoryEntity, UUID> {

    List<FipePriceHistoryEntity> findByGenerationIdOrderByMonthDateAsc(UUID generationId);

    Optional<FipePriceHistoryEntity> findByGenerationIdAndMonthDate(UUID generationId, LocalDate monthDate);
}
