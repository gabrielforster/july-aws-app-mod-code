FROM maven:3.8.3-openjdk-17 as builder

WORKDIR /app
COPY pom.xml ./
COPY src ./src/

RUN mvn package -DskipTests

FROM openjdk:17-jdk-slim

COPY --from=builder /app/target/orders-*.jar /orders.jar

ENTRYPOINT ["java", "-Dspring.profiles.active=prod", "-jar", "/orders.jar"]
