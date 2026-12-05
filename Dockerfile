# Image de base : Java 17, JRE uniquement, version Alpine (légère)
FROM eclipse-temurin:17-jre-alpine

# Dossier de travail dans le conteneur
WORKDIR /app

# Sécurité : création d'un utilisateur non-root
RUN addgroup -S app && adduser -S app -G app

# Copie du .jar construit par Maven
COPY target/democyber-0.0.1-SNAPSHOT.jar app.jar

# L'application tourne avec l'utilisateur non-root
USER app

# Port utilisé par Spring Boot
EXPOSE 8080

# Commande de démarrage
ENTRYPOINT ["java", "-jar", "app.jar"]