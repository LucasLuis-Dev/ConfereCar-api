package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.VehicleChecklist;

public interface GetVehicleChecklistUseCase {
    VehicleChecklist getChecklist(String brandSlug, String generationSlug);
}
