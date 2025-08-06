# === Stage 1: Extract layers from Spring Boot JAR ===
FROM eclipse-temurin:21-jdk AS build

ARG JAR_FILE=target/*.jar
COPY ${JAR_FILE} app.jar

RUN java -Djarmode=layertools -jar app.jar extract --destination=dependencies

# === Stage 2: Final image ===
FROM eclipse-temurin:21-jre

VOLUME /tmp
WORKDIR /app

# Copy extracted layers into separate image layers
#COPY --from=build dependencies/dependencies/ ./dependencies/
#COPY --from=build dependencies/spring-boot-loader/ ./spring-boot-loader/
#COPY --from=build dependencies/snapshot-dependencies/ ./snapshot-dependencies/
#COPY --from=build dependencies/application/ ./application/

ENTRYPOINT ["java", "org.springframework.boot.loader.JarLauncher"]