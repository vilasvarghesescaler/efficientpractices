# ==========================================================
# BASE IMAGE - Java 17 Runtime
# ==========================================================

FROM eclipse-temurin:17-jre-jammy

# ==========================================================
# IMAGE METADATA
# ==========================================================

LABEL org.opencontainers.image.title="Spring PetClinic" \
      org.opencontainers.image.description="Spring Boot PetClinic Application"

# ==========================================================
# APPLICATION DIRECTORY
# ==========================================================

WORKDIR /app

# ==========================================================
# CREATE NON-ROOT USER
# ==========================================================

RUN groupadd --system --gid 10001 appgroup && \
    useradd --system \
            --uid 10001 \
            --gid 10001 \
            --no-create-home \
            --shell /usr/sbin/nologin \
            appuser

# ==========================================================
# COPY VALIDATED APPLICATION ARTIFACT
# ==========================================================

COPY --chown=10001:10001 target/spring-petclinic-*.jar /app/app.jar

# ==========================================================
# JVM CONFIGURATION FOR CONTAINERS
# ==========================================================

ENV JAVA_TOOL_OPTIONS="-XX:InitialRAMPercentage=25.0 \
-XX:MaxRAMPercentage=65.0 \
-XX:+ExitOnOutOfMemoryError \
-Djava.io.tmpdir=/tmp"

# ==========================================================
# RUN AS NON-ROOT USER
# ==========================================================

USER 10001:10001

# ==========================================================
# APPLICATION PORT
# ==========================================================

EXPOSE 8080

# ==========================================================
# START APPLICATION
# ==========================================================

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
