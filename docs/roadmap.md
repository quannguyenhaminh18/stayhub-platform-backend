# Product & Technical Roadmap — StayHub Platform Backend

This roadmap outlines the planned development phases, technical enhancements, and feature milestones for the StayHub Platform Backend.

---

## 📌 Phase 1: Core MVP & Foundation (Current Phase)

- [x] **Project Setup & Architecture**
  - Spring Boot 4.1.0 & Java 21 project structure setup.
  - Modular Monolith architecture definition.
- [x] **Docker Infrastructure**
  - Containerization setup for PostgreSQL, Redis, RabbitMQ, MinIO, and MailHog.
- [x] **Database & Migration Foundation**
  - PostgreSQL schema design (`stayhub`) with Flyway migrations.
- [x] **Domain Modules Base Setup**
  - Setup modules: `identity`, `hotel`, `room`, `booking`, `payment`, `review`, `notification`, `common`, `config`.
- [x] **API Documentation**
  - Integration of OpenAPI 3 / Swagger UI (`springdoc-openapi`).

---

## 🚀 Phase 2: Core Feature Complete & Enhancements

- [ ] **Identity & Security**
  - Complete JWT Authentication (Access + Refresh Token flow).
  - Password hashing with BCrypt & Role-Based Access Control (RBAC).
  - User profile management & avatar upload via MinIO.
- [ ] **Hotel & Room Inventory**
  - Advanced search filters (location, price range, amenities, rating).
  - Real-time room availability checking backed by Redis cache lock.
  - Property image gallery upload & management.
- [ ] **Booking Engine**
  - Temporary room hold reservation window (15-min lock).
  - Booking state transition workflow (PENDING $\rightarrow$ CONFIRMED $\rightarrow$ CANCELLED $\rightarrow$ COMPLETED).
- [ ] **Event Notifications**
  - RabbitMQ publisher/consumer implementation for email alerts (Booking Confirmation, Payment Receipt, Cancellation).

---

## 💳 Phase 3: Payment Integration & Host Portal Features

- [ ] **Payment Processing**
  - VNPay / Stripe payment gateway integration.
  - Webhook handlers for instant payment confirmation & signature verification.
  - Automated refund handling for eligible booking cancellations.
- [ ] **Host Analytics & Management**
  - Host dashboard APIs (revenue stats, occupancy rates, upcoming bookings).
  - Dynamic pricing rules (weekend rates, seasonal surge pricing).
- [ ] **Reviews & Ratings**
  - Verified guest review submission system.
  - Rating calculation & host reply capabilities.

---

## ⚡ Phase 4: Production Readiness, Performance & Scaling

- [ ] **Performance & Caching Strategy**
  - Redis multi-layer caching for frequent queries (Hotels, Search results).
  - Database index tuning and slow query profiling.
- [ ] **Observability & Monitoring**
  - Distributed tracing integration with OpenTelemetry / Zipkin.
  - Prometheus metrics export via Spring Boot Actuator & Grafana dashboards.
- [ ] **CI/CD & Deployment**
  - GitHub Actions automated build & unit testing pipeline.
  - Production Dockerfile creation & Kubernetes (Helm Chart) deployment manifests.
