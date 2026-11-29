package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import java.time.OffsetDateTime;

public record HealthResponse(
        String status,
        OffsetDateTime timestamp
) {
}
