package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSummary;

public interface SearchVehiclesUseCase {
    PageResult<VehicleSummary> search(VehicleSearchCriteria criteria);
}
