# syntax=docker/dockerfile:1
# Example: docker build --build-arg SERVICE_PATH=vehicle-service/vehicle-service .
ARG SERVICE_PATH
FROM maven:3.9-eclipse-temurin-17 AS build
ARG SERVICE_PATH
WORKDIR /workspace
COPY ${SERVICE_PATH}/pom.xml ./${SERVICE_PATH}/pom.xml
COPY ${SERVICE_PATH}/src ./${SERVICE_PATH}/src
RUN mvn --batch-mode --file ${SERVICE_PATH}/pom.xml -DskipTests package

FROM eclipse-temurin:17-jre-jammy
ARG SERVICE_PATH
WORKDIR /app
COPY --from=build /workspace/${SERVICE_PATH}/target/*.jar /app/app.jar
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=65.0"
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
