FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q -e -B -DskipTests dependency:go-offline
COPY src ./src
RUN mvn -q -e -B -DskipTests package
FROM eclipse-temurin:21-jre
ENV APP_HOME=/opt/app JAVA_TOOL_OPTIONS="-XX:+UseZGC -XX:MaxRAMPercentage=75"
WORKDIR ${APP_HOME}
RUN useradd -r -s /bin/false spring && chown -R spring:spring ${APP_HOME}
COPY --from=build /app/target/*.jar app.jar
USER spring
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=20s --retries=3 CMD curl -fs http://localhost:8080/actuator/health/liveness || exit 1
ENTRYPOINT ["java","-jar","/opt/app/app.jar"]
