package br.com.conferecar.api.domain.exception;

public class VehicleNotFoundException extends RuntimeException {

    public VehicleNotFoundException(String brandSlug, String generationSlug) {
        super("Vehicle generation not found: %s/%s".formatted(brandSlug, generationSlug));
    }

    public VehicleNotFoundException(String generationSlug) {
        super("Vehicle generation not found: %s".formatted(generationSlug));
    }
}
