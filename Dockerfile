# syntax=docker/dockerfile:1
# Example: docker build --build-arg SERVICE_PATH=vehicle-service/vehicle-service .
ARG SERVICE_PATH
FROM maven:3.9-eclipse-temurin-17 AS build
ARG SERVICE_PATH
WORKDIR /workspace
COPY ${SERVICE_PATH}/pom.xml ./${SERVICE_PATH}/pom.xml
# Resolve dependencies before copying source. This layer changes only when the
# POM changes, so the GitHub Actions BuildKit cache avoids repeated downloads.
RUN for attempt in 1 2 3 4 5; do \
      mvn --batch-mode -Dmaven.wagon.http.retryHandler.count=10 --file ${SERVICE_PATH}/pom.xml dependency:go-offline && exit 0; \
      [ "$attempt" -lt 5 ] || exit 1; \
      sleep $((attempt * 30)); \
    done
COPY ${SERVICE_PATH}/src ./${SERVICE_PATH}/src
RUN for attempt in 1 2 3 4 5; do \
      mvn --batch-mode -Dmaven.wagon.http.retryHandler.count=10 --file ${SERVICE_PATH}/pom.xml -DskipTests package && exit 0; \
      [ "$attempt" -lt 5 ] || exit 1; \
      sleep $((attempt * 30)); \
    done

FROM eclipse-temurin:17-jre-jammy
ARG SERVICE_PATH
WORKDIR /app
COPY --from=build /workspace/${SERVICE_PATH}/target/*.jar /app/app.jar
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=65.0"
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
