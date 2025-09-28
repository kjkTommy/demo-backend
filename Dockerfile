# Используем официальное JDK 21
FROM eclipse-temurin:21-jdk-alpine

WORKDIR /app

COPY mvnw pom.xml ./
COPY .mvn .mvn

# Скачиваем зависимости (кешируем)
RUN ./mvnw dependency:go-offline

# Копируем весь проект
COPY src ./src

# Собираем JAR
RUN ./mvnw clean package -DskipTests

# Запуск приложения, берём порт из переменной окружения PORT
CMD ["sh", "-c", "java -jar target/demo-0.0.1-SNAPSHOT.jar --server.port=${PORT:-8080}"]
