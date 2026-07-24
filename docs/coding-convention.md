# Coding Conventions & Best Practices — StayHub Platform Backend

This document outlines the coding standards, style guidelines, and design conventions used across the StayHub Platform Backend codebase.

---

## 1. Naming Conventions

| Code Artifact | Case Style | Example |
|---|---|---|
| **Packages** | Lowercase (single words) | `app.stayhubplatformbackend.booking` |
| **Classes / Interfaces** | PascalCase | `BookingService`, `HotelRepository` |
| **Methods / Variables** | camelCase | `calculateTotalPrice()`, `checkInDate` |
| **Constants** | UPPER_SNAKE_CASE | `DEFAULT_PAGE_SIZE`, `MAX_RETRY_COUNT` |
| **Enums** | PascalCase (Class), UPPER_SNAKE (Values) | `BookingStatus.CONFIRMED` |
| **Database Tables** | snake_case (plural) | `bookings`, `hotel_rooms` |
| **Database Columns** | snake_case | `created_at`, `total_amount` |

---

## 2. Java 21 & Spring Boot Best Practices

### Dependency Injection
- Use **Constructor Injection** with Lombok `@RequiredArgsConstructor`.
- Avoid field injection (`@Autowired` on private fields).

```java
// ✅ PREFERRED
@Service
@RequiredArgsConstructor
public class BookingServiceImpl implements BookingService {
    private final BookingRepository bookingRepository;
    private final BookingMapper bookingMapper;
}
```

### DTOs & Domain Objects
- Use Java **Records** or Lombok `@Getter`, `@Setter`, `@Builder` for Request/Response DTOs.
- Keep JPA Entities clean and separate from API DTOs. Never expose raw JPA Entities directly in REST Controller responses.

---

## 3. REST API Design Standards

### Endpoint Naming
- Use lowercase plural nouns for resource paths: `/api/v1/hotels`, `/api/v1/bookings`.
- Use standard HTTP methods:
  - `GET`: Retrieve resource(s)
  - `POST`: Create a new resource
  - `PUT`: Full update of resource
  - `PATCH`: Partial update of resource
  - `DELETE`: Remove resource

### Unified API Response Wrapper
All endpoints should return a standard API response envelope:

```json
{
  "success": true,
  "code": 200,
  "message": "Booking retrieved successfully",
  "data": { ... },
  "timestamp": "2026-07-24T15:00:00Z"
}
```

---

## 4. Exception Handling

- Do **not** catch exceptions silently or return dummy data.
- Throw custom domain exceptions extending `BusinessException` (e.g. `ResourceNotFoundException`, `BookingConflictException`).
- All exceptions are intercepted by `GlobalExceptionHandler` (`@RestControllerAdvice`) and converted into standardized HTTP error responses:

```json
{
  "success": false,
  "code": 409,
  "message": "Room is already booked for the selected date range",
  "errors": null,
  "timestamp": "2026-07-24T15:00:00Z"
}
```

---

## 5. Database & Flyway Migrations

- Every schema change must be introduced via a new Flyway SQL migration script.
- Script naming convention: `V{VERSION}__{description}.sql` (e.g. `V1__init_stayhub_schema.sql`, `V2__add_booking_indexes.sql`).
- All migration scripts must target the `stayhub` schema explicitly or set `SET search_path TO stayhub;`.

---

## 6. Code Quality & Lombok Usage

- Use MapStruct for mapping between Entity $\leftrightarrow$ DTO.
- Avoid using `@Data` on JPA Entities (can cause infinite loops with `equals`/`hashCode`/`toString`). Use `@Getter`, `@Setter`, `@ToString(exclude = ...)` instead.
