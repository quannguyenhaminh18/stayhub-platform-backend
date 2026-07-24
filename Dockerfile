# Build Stage
FROM gradle:8.7-jdk21 AS builder
WORKDIR /app

# Cache dependencies
COPY gradle/ gradle/
COPY gradlew build.gradle settings.gradle ./
RUN ./gradlew dependencies --no-daemon || true

# Copy source code and build bootable JAR
COPY src/ src/
RUN ./gradlew bootJar --no-daemon -x test

# Runtime Stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# Create non-root user for security best practices
RUN addgroup -S stayhub && adduser -S stayhub -G stayhub

COPY --from=builder /app/build/libs/*.jar app.jar

USER stayhub:stayhub

EXPOSE 8080

ENV JAVA_OPTS="-XX:+UseG1GC -XX:MaxRAMPercentage=75.0"

ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
