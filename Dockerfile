# Etapa 1: Build da aplicacao
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /build

# Cache de dependencias Maven
COPY pom.xml .
RUN mvn -q dependency:go-offline

# Compilacao e empacotamento
COPY src ./src
RUN mvn -q -DskipTests package

# Etapa 2: Execucao da aplicacao
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Usuario sem privilegios administrativos
RUN addgroup -S spring && adduser -S spring -G spring

USER spring

COPY --from=build /build/target/sgp-spring-api.jar app.jar

EXPOSE 8000

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
