# Use a slim JDK 21 base image
FROM docker.io/library/eclipse-temurin:21-jdk-jammy AS builder

# Optional: create app directory
WORKDIR /app

# Copy the Spring Boot JAR into the container
COPY target/GTS-0.0.1-SNAPSHOT.jar app.jar

# Expose the default Spring Boot port
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
