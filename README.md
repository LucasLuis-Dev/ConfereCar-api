# ConfereCar API (`ConfereCar-api`)

API pública e BFF do **ConfereCar** em **Java 21 + Spring Boot 3**, estruturada com **Arquitetura Hexagonal (Ports & Adapters)**.

## 1. Arquitetura de Pacotes

```text
br.com.conferecar.api
├── domain/                 # Java puro (sem Spring, JPA ou Jackson)
│   ├── model/              # Records imutáveis e enums do domínio
│   ├── exception/          # Exceções de negócio
│   └── port/
│       ├── in/             # Use cases (driving ports)
│       └── out/            # Repositórios e publishers (driven ports)
├── application/
│   └── service/            # Orquestração de casos de uso + idempotência
└── infrastructure/
    ├── config/             # Bean wiring, Redis Cache, RabbitMQ, OpenAPI
    └── adapter/
        ├── in/web/         # Controllers REST, DTOs e RFC 7807 ProblemDetail
        ├── in/messaging/   # Listeners RabbitMQ (KnowledgeApproved, Pricing)
        └── out/
            ├── persistence/# JPA Entities, Spring Data, Flyway (schema catalog_db)
            └── messaging/  # Publisher RabbitMQ (VehicleCatalogUpdated)
```

## 2. Pré-requisitos

Suba a infraestrutura local em [ConfereCar-infra](file:///c:/Users/lucas/Projetos/ConfereCar/ConfereCar-infra/README.md) (`docker compose up -d`) antes de iniciar a API.

## 3. Executando Localmente

```powershell
.\mvnw.cmd spring-boot:run
```

- **Swagger UI:** http://localhost:8080/swagger-ui.html
- **OpenAPI JSON:** http://localhost:8080/v3/api-docs
- **Health:** http://localhost:8080/api/v1/health

## 4. Testes

```powershell
.\mvnw.cmd test
```
