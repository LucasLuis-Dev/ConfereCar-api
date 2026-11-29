package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.SitemapEntry;
import java.util.List;

public interface GetSitemapVehiclesUseCase {
    List<SitemapEntry> listPublishedVehicles();
}
