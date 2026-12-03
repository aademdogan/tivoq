# syntax=docker/dockerfile:1
# --- Build ---
FROM eclipse-temurin:21-jdk AS build
WORKDIR /workspace
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B -q dependency:go-offline
COPY src/ src/
# Testler CI'da ayrı adımda (Docker erişimi olan ortamda) çalışır.
RUN ./mvnw -B -q package -DskipTests && \
    java -Djarmode=tools -jar target/tivoq-backend-*.jar extract --layers --launcher --destination target/extracted

# --- Runtime ---
FROM eclipse-temurin:21-jre
RUN groupadd --system tivoq && useradd --system --gid tivoq --home /app tivoq
WORKDIR /app
COPY --from=build /workspace/target/extracted/dependencies/ ./
COPY --from=build /workspace/target/extracted/spring-boot-loader/ ./
COPY --from=build /workspace/target/extracted/snapshot-dependencies/ ./
COPY --from=build /workspace/target/extracted/application/ ./
USER tivoq
EXPOSE 8080
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -Duser.timezone=UTC"
ENTRYPOINT ["java", "org.springframework.boot.loader.launch.JarLauncher"]
