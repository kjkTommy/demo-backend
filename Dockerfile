# Используем официальное JDK 21
FROM eclipse-temurin:21-jdk-alpine

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем Maven wrapper и pom.xml
COPY mvnw pom.xml ./
COPY .mvn .mvn

# Скачиваем зависимости, чтобы использовать кеш Docker
RUN ./mvnw dependency:go-offline

# Копируем весь проект
COPY src ./src

# Собираем JAR
RUN ./mvnw clean package -DskipTests

# Указываем порт приложения
EXPOSE 8080

# Запуск приложения
CMD ["java", "-jar", "target/demo-0.0.1-SNAPSHOT.jar"]
