package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.VehicleDetail;

public interface GetVehicleDetailUseCase {
    VehicleDetail getBySlugs(String brandSlug, String generationSlug);
}
