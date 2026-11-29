package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.HealthResponse;
import java.time.OffsetDateTime;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/health")
public class HealthController {

    @GetMapping
    public HealthResponse getHealth() {
        return new HealthResponse("UP", OffsetDateTime.now());
    }
}
