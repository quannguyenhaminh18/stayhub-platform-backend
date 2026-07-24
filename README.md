# StayHub Platform Backend

![Java](https://img.shields.io/badge/Java-21-orange?style=flat-square&logo=openjdk)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.1.0-brightgreen?style=flat-square&logo=springboot)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue?style=flat-square&logo=postgresql)
![Redis](https://img.shields.io/badge/Redis-7-red?style=flat-square&logo=redis)
![RabbitMQ](https://img.shields.io/badge/RabbitMQ-3-orange?style=flat-square&logo=rabbitmq)
![CI/CD Pipeline](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-blue?style=flat-square&logo=githubactions)

High-performance, scalable backend RESTful API platform for **StayHub** — a modern hotel and accommodation booking service. Built using Spring Boot 4, Java 21, and an event-driven modular monolith architecture.

---

## 📌 Project Overview

StayHub Platform Backend manages the core domain operations for online accommodation booking. It provides robust REST APIs handling user authentication, property listing management, real-time room availability, reservation processing, payment transactions, guest reviews, and asynchronous notifications.

### Key Capabilities
- **Authentication & RBAC**: Secure user access control with fine-grained permissions.
- **Inventory & Search**: Detailed property and room management with pricing and availability.
- **Booking Engine**: Complete reservation lifecycle (hold, confirm, cancel, complete).
- **Asynchronous Operations**: Event-driven notification system backed by RabbitMQ message broker.
- **Database Versioning**: Automated schema migration powered by Flyway.

---

## 📚 Project Documentation

Detailed project guides and specifications can be found in the [`docs/`](docs/) directory:

- 🏗️ [**System Architecture**](docs/architecture.md) — Modular monolith design, domain context boundaries, data architecture, and event-driven messaging.
- 📐 [**Coding Conventions**](docs/coding-convention.md) — Code style, REST API standards, naming rules, exception handling, and Flyway guidelines.
- 🗺️ [**Product & Tech Roadmap**](docs/roadmap.md) — Development milestones from MVP to production readiness and scaling.


---

## 🛠️ Tech Stack

| Domain | Technology / Tool | Description |
|---|---|---|
| **Language & Runtime** | Java 21 | Modern LTS Java release |
| **Framework** | Spring Boot 4.1.0 | Core backend framework (Spring MVC, Security, Data JPA, Actuator) |
| **Database** | PostgreSQL 16 | Relational primary database (`stayhub` schema) |
| **Database Migration**| Flyway | Version-controlled DB migrations |
| **Cache & Session** | Redis 7 | In-memory data store for caching & session management |
| **Message Broker** | RabbitMQ | Event-driven async task processing & queuing |
| **Object Storage** | MinIO | S3-compatible object storage for images and media assets |
| **Email Testing** | MailHog | SMTP server for local development email testing |
| **API Documentation** | OpenAPI 3 / Swagger | Auto-generated interactive API docs (`springdoc-openapi`) |
| **Build System** | Gradle | Dependency management and build automation |
| **Code Generation** | Lombok & MapStruct | Boilerplate reduction and fast DTO mapping |

---

## 🏗️ Architecture

StayHub Backend follows a **Modular Monolith Architecture** designed for high maintainability, clear domain separation, and seamless future microservice extraction if needed.

```
src/main/java/app/stayhubplatformbackend/
├── identity/       # User & Authentication Bounded Context
├── hotel/          # Hotel & Property Management Context
├── room/           # Room & Inventory Context
├── booking/        # Reservation Engine Context
├── payment/        # Payment & Transaction Context
├── review/         # Ratings & Feedback Context
├── notification/   # Async Email & Push Notification Context
├── common/         # Cross-cutting Utilities & Global Exception Handling
└── config/         # Infrastructure & Security Configurations
```

### Architectural Principles
- **Layered Architecture inside Modules**: Controller $\rightarrow$ Service $\rightarrow$ Repository $\rightarrow$ Database Entity.
- **Event-Driven Integration**: Decoupled asynchronous event messaging between domain services via RabbitMQ (e.g. Booking Created $\rightarrow$ Trigger Email Notification).
- **Isolated Schema**: Database operations are scoped under dedicated schema (`stayhub`).

---

## 📦 Modules

The application is structured into the following core modules:

- **`identity`**: User registration, login, JWT token issuance, password resets, role-based authorization (Admin, Host, Guest).
- **`hotel`**: Management of properties, facilities, locations, images, and search filtering.
- **`room`**: Room types, pricing models, daily availability schedules, and amenity options.
- **`booking`**: Reservation workflow, status tracking, hold windows, and cancellation policies.
- **`payment`**: Payment processing workflows, invoice records, and gateway integration hooks.
- **`review`**: Verified guest reviews, property ratings, and response management.
- **`notification`**: Event-driven notification handlers for email, SMS, or push updates.
- **`common`**: Global exception handlers, base models/DTOs, response wrappers, and helper utilities.
- **`config`**: Security configurations, Redis caches, RabbitMQ queues/exchanges, and OpenAPI setups.

---

## 🐳 Docker Infrastructure

Infrastructure dependencies are fully containerized using Docker Compose for simple local setup.

### Available Services & Ports

| Service | Container Name | Internal Port | Host Port | Purpose / Management |
|---|---|---|---|---|
| **PostgreSQL** | `stayhub-postgres` | `5432` | `5432` | Primary Relational DB |
| **Redis** | `stayhub-redis` | `6379` | `6379` | Cache Store |
| **RabbitMQ** | `stayhub-rabbitmq` | `5672`, `15672` | `5672`, `15672` | Broker (`http://localhost:15672`) |
| **MinIO** | `stayhub-minio` | `9000`, `9001` | `9000`, `9001` | Console (`http://localhost:9001`) |
| **MailHog** | `stayhub-mailhog` | `1025`, `8025` | `1025`, `8025` | Mail Web UI (`http://localhost:8025`) |

---

## 🚀 Run Local

### Prerequisites
- **JDK 21** installed and configured (`JAVA_HOME`)
- **Docker** & **Docker Compose**
- **Git**

### Step-by-Step Setup

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd stayhub-platform-backend
   ```

2. **Configure Environment Variables**:
   Ensure `.env` file exists in the root directory (refer to `.env` for default credentials):
   ```env
   POSTGRES_DB=stayhub
   POSTGRES_USER=stayhub
   POSTGRES_PASSWORD=stayhub

   RABBITMQ_HOST=localhost
   RABBITMQ_PORT=5672
   RABBITMQ_USER=rabbitmq
   RABBITMQ_PASSWORD=rabbitmq

   MINIO_ROOT_USER=minioadmin
   MINIO_ROOT_PASSWORD=minioadmin
   ```

3. **Start Infrastructure Services**:
   ```bash
   # Run base infrastructure (PostgreSQL, Redis, RabbitMQ, MinIO)
   docker compose up -d

   # (Optional) Run with dev profile to include MailHog
   docker compose --profile dev up -d
   ```

4. **Build & Run Application**:
   - **Linux / macOS**:
     ```bash
     ./gradlew bootRun
     ```
   - **Windows (PowerShell / CMD)**:
     ```powershell
     .\gradlew.bat bootRun
     ```

5. **Verify API & Documentation**:
   - **OpenAPI / Swagger UI**: `http://localhost:8080/swagger-ui.html`
   - **RabbitMQ Dashboard**: `http://localhost:15672` (User/Password: `rabbitmq`/`rabbitmq`)
   - **MinIO Console**: `http://localhost:9001` (User/Password: `minioadmin`/`minioadmin`)
   - **MailHog Web UI**: `http://localhost:8025`
