package br.com.conferecar.api.domain.model;

import java.util.UUID;

public record Brand(
        UUID id,
        String name,
        String slug,
        String logoUrl,
        long vehicleCount
) {
}
