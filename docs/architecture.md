# Architecture Documentation — StayHub Platform Backend

## 1. Architectural Overview

StayHub Backend is engineered using a **Modular Monolith** architecture pattern with **Event-Driven Messaging**. This architecture balances high developer productivity, simple local deployment, and clear domain boundaries, allowing individual modules to be easily refactored into microservices if needed.

```mermaid
graph TD
    Client[Client Apps / Web / Mobile] -->|REST / HTTPS| Gateway[Spring Security & Controllers]
    
    subgraph Modular Monolith Domain Modules
        Gateway --> Identity[Identity Context]
        Gateway --> Hotel[Hotel Context]
        Gateway --> Room[Room Context]
        Gateway --> Booking[Booking Engine]
        Gateway --> Payment[Payment Context]
        Gateway --> Review[Review Context]
    end

    subgraph Data & Storage Infrastructure
        Identity & Hotel & Room & Booking & Payment & Review -->|JPA / JDBC| Postgres[(PostgreSQL DB)]
        Identity & Room -->|Cache / Session| Redis[(Redis Cache)]
        Hotel & Room -->|S3 API| MinIO[(MinIO Object Store)]
    end

    subgraph Event Broker & Async Workers
        Booking & Payment -->|Publish Events| RabbitMQ{RabbitMQ Exchange}
        RabbitMQ -->|Consume Events| Notification[Notification Worker Module]
        Notification -->|SMTP| MailHog[MailHog / Email Provider]
    end
```

---

## 2. Layered Architecture inside Modules

Each domain module (`hotel`, `booking`, `identity`, etc.) maintains a clean 4-tier internal structure:

```
app.stayhubplatformbackend.<module>/
├── controller/     # REST Endpoints, HTTP Request/Response Handling
├── dto/            # Data Transfer Objects (Requests & Responses)
├── entity/         # JPA Database Entities
├── mapper/         # MapStruct interfaces for Entity <-> DTO conversion
├── repository/     # Spring Data JPA Repositories
└── service/        # Business Logic & Domain Transaction Boundaries
```

### Layer Responsibilities
- **Controller**: Accepts HTTP requests, validates input using `@Valid`, invokes services, and returns unified REST responses.
- **Service**: Implements business rules, manages transactional boundaries (`@Transactional`), and fires domain events.
- **Repository**: Handles data access operations using Spring Data JPA.
- **Entity**: Encapsulates DB table structure with Flyway-managed schema constraints.
- **Mapper**: Provides high-performance, type-safe bean mapping generated at compile time via MapStruct.

---

## 3. Data & Storage Architecture

### PostgreSQL
- **Schema Isolation**: All application tables live in the `stayhub` schema.
- **Schema Management**: Managed via **Flyway** migration scripts (`classpath:db/migration/V1__*.sql`).
- **Connection Pooling**: Managed by **HikariCP** with optimized pool sizing.

### Redis
- Used for short-lived session management, OTP/token blacklisting, and high-read caching (e.g. hotel search filters & room availability caching).

### MinIO
- S3-compatible object storage for uploading and serving property photos, room gallery images, and user profile avatars.

---

## 4. Event-Driven Messaging (RabbitMQ)

To maintain loose coupling between domain modules, heavy background tasks and cross-domain actions use asynchronous message queuing via RabbitMQ.

```mermaid
sequenceDiagram
    participant User
    participant BookingController
    participant BookingService
    participant RabbitMQ
    participant NotificationConsumer
    participant MailService

    User->>BookingController: POST /api/v1/bookings
    BookingController->>BookingService: createBooking(dto)
    BookingService->>BookingService: Save reservation to Postgres (PENDING)
    BookingService->>RabbitMQ: Publish 'booking.created' event
    BookingService-->>User: 201 Created (Booking Details)
    
    Note over RabbitMQ,NotificationConsumer: Asynchronous Event Processing
    RabbitMQ->>NotificationConsumer: Consume 'booking.created' message
    NotificationConsumer->>MailService: Render & Send Email Confirmation
```

---

## 5. Security Architecture

- **Authentication**: Stateless JWT (JSON Web Token) authentication flow.
- **Authorization**: Role-Based Access Control (RBAC) enforced via `@PreAuthorize` annotations:
  - `ROLE_GUEST`: Browse hotels, book rooms, leave reviews.
  - `ROLE_HOST`: Manage owned properties, rooms, view incoming reservations.
  - `ROLE_ADMIN`: Platform governance, user management, global reports.
