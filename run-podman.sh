#!/usr/bin/env bash
set -e

echo "Killing previous instance"
podman stop guess-the-song-backend

echo "Building Spring Boot JAR..."
./mvnw clean package -DskipTests

echo "Building Podman image..."
podman build -t guess-the-song-backend .

echo "Running container..."
podman rm -f guess-the-song-backend || true
podman run -d -p 8080:8080 --name guess-the-song-backend guess-the-song-backend

echo "App is running at http://localhost:8080"
