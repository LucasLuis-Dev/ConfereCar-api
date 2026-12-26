# ConfereCar API (`ConfereCar-api`)

API pública e BFF da plataforma **ConfereCar** em **Java 21 + Spring Boot 3.4.5**, construída com **Arquitetura Hexagonal (Ports & Adapters)**, migrations **Flyway** (`catalog_db`), cache com degradação graciosa e mensageria assíncrona via **RabbitMQ**.

- **Produção (Render Free):** https://conferecar-api.onrender.com
- **Health Check:** https://conferecar-api.onrender.com/actuator/health
- **Documentação global e ADRs:** [ConfereCar-infra](https://github.com/LucasLuis-Dev/ConfereCar-infra)

## 1. Arquitetura Hexagonal

```text
br.com.conferecar.api
├── domain/                       # Java puro (zero dependências de Spring, JPA ou Jackson)
│   ├── model/                    # Records imutáveis e enums de domínio
│   ├── exception/                # Exceções de negócio (ex.: VehicleNotFoundException)
│   └── port/
│       ├── in/                   # Use cases (driving ports)
│       └── out/                  # Repositórios e publishers (driven ports)
├── application/
│   └── service/                  # Orquestração de casos de uso + idempotência
└── infrastructure/
    ├── config/                   # Beans, Cache (Redis/in-memory), RabbitMQ, CORS, OpenAPI
    └── adapter/
        ├── in/web/               # Controllers REST, DTOs, Mapper e RFC 7807 ProblemDetail
        ├── in/messaging/         # Listeners RabbitMQ (KnowledgeApproved, PricingUpdated)
        └── out/
            ├── persistence/      # Entidades JPA, Specifications, Repositories, Flyway
            └── messaging/        # RabbitCatalogEventPublisher e NoOpCatalogEventPublisher
```

### Regras de Dependência
- `domain` não importa frameworks.
- `application` conhece apenas `domain` (ports `in`/`out`).
- `infrastructure` adapta HTTP, banco de dados, cache e mensageria às portas do domínio.

## 2. Endpoints Principais

| Método | Rota | Descrição |
| :--- | :--- | :--- |
| `GET` | `/api/v1/health` | Status da aplicação e metadados da API. |
| `GET` | `/api/v1/brands` | Lista marcas ativas com contagem de veículos (cache: 30 min). |
| `GET` | `/api/v1/vehicles` | Busca paginada com filtros (`q`, `brandSlug`, `minPrice`, `maxPrice`, `transmission`, `maintenanceTier`, `usageProfile`, `sort`, `page`, `size`). |
| `GET` | `/api/v1/vehicles/{brandSlug}/{generationSlug}` | Ficha completa (Raio-X): specs, consumo, FIPE, cesta de manutenção, defeitos crônicos, reviews e vídeos (cache: 10 min). |
| `GET` | `/api/v1/vehicles/{brandSlug}/{generationSlug}/checklist` | Roteiro pré-compra específico da geração/motorização. |
| `GET` | `/api/v1/sitemap/vehicles` | Lista de slugs para geração de sitemap/SEO (cache: 15 min). |
| `GET` | `/actuator/health` | Probe de liveness/readiness usado pelo Render. |
| `GET` | `/swagger-ui.html` | Interface interativa OpenAPI. |
| `GET` | `/v3/api-docs` | Especificação OpenAPI em JSON. |

Erros de validação e negócio retornam payloads padronizados em **RFC 7807 (`ProblemDetail`)** via `GlobalExceptionHandler`.

## 3. Migrations Flyway (`catalog_db`)

O catálogo atual contém **12 marcas** e **79 gerações/motorizações** populadas automaticamente via Flyway (`create-schemas: true`):

| Versão | Conteúdo |
| :--- | :--- |
| `V1` | Schema inicial `catalog_db` e índices. |
| `V2` | Seed inicial do MVP. |
| `V3` | `owner_rating`, `review_consensus` e tabela `owner_reviews`. |
| `V4` | Seed de carros populares brasileiros. |
| `V5` | Tabela `review_videos` com avaliações de canais automotivos. |
| `V6`–`V8` | Seminovos populares (OLX) e carros de entrada / primeiro carro. |
| `V9` | Coluna `source_url` em `owner_reviews` e backfill de links verificados. |
| `V10`–`V13` | Pacotes de expansão, versões manuais, versões de entrada e 12ª marca. |

## 4. Perfis Spring (`default` vs. `prod`)

| Aspecto | `default` (Local Docker) | `prod` (Render Free + Neon) |
| :--- | :--- | :--- |
| Banco | PostgreSQL local (`localhost:5433/conferecar`) | Neon PostgreSQL 17 (SSL direto, HikariCP max `5`) |
| Cache | Redis (`DB 0`) com fallback para banco | `ConcurrentMapCacheManager` em memória |
| Mensageria | RabbitMQ (`conferecar.events`) | `NoOpCatalogEventPublisher` (listeners desativados) |
| Health indicators | Redis e RabbitMQ habilitados | `management.health.redis/rabbit.enabled=false` |

## 5. Variáveis de Ambiente

| Variável | Padrão (`default`) | Uso |
| :--- | :--- | :--- |
| `PORT` / `SERVER_PORT` | `8080` | Porta HTTP (injetada pelo Render). |
| `SPRING_PROFILES_ACTIVE` | `default` | Use `prod` em nuvem. |
| `DB_URL` | `jdbc:postgresql://localhost:5433/conferecar?currentSchema=catalog_db` | URL JDBC do PostgreSQL (use host direto no Neon, sem `-pooler`). |
| `DB_USER` | `catalog_user` | Usuário do schema `catalog_db`. |
| `DB_PASSWORD` | `catalog_dev` | Senha do banco (segredo em produção). |
| `REDIS_ENABLED` | `true` (`false` em `prod`) | Ativa/desativa `RedisCacheManager`. |
| `REDIS_HOST` / `REDIS_PORT` / `REDIS_DB` | `localhost` / `6379` / `0` | Conexão Redis. |
| `RABBITMQ_ENABLED` | `true` (`false` em `prod`) | Ativa/desativa listeners e publisher RabbitMQ. |
| `RABBITMQ_HOST` / `RABBITMQ_PORT` | `localhost` / `5672` | Broker AMQP. |
| `RABBITMQ_USER` / `RABBITMQ_PASSWORD` | `conferecar` / `conferecar_dev` | Credenciais RabbitMQ. |
| `CONFERECAR_CORS_ALLOWED_ORIGINS` | `http://localhost:4200,http://localhost:4000,https://*.vercel.app` | Origens permitidas via `allowedOriginPatterns`. |

## 6. Executando Localmente, Build e Testes

### Local (com `ConfereCar-infra` rodando)

```powershell
.\mvnw.cmd spring-boot:run
```

### Testes unitários e de integração MVC

```powershell
.\mvnw.cmd test
```

### Empacotamento e Docker (Render Free 512 MB)

```powershell
.\mvnw.cmd package -DskipTests
docker build -t conferecar-api .
```

O `Dockerfile` usa `eclipse-temurin:21-jre-alpine`, usuário não-root (`conferecar`) e flags de JVM dimensionadas para o plano Free (`-XX:+UseSerialGC -XX:MaxRAMPercentage=70.0 -Xss512k`).
