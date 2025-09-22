package com.example.demo;

import java.time.LocalDate;

enum ReservationStatus {
    PENDING,
    APPROVED,
    CANCELLED
}

// run script  JAVA_HOME=/usr/local/opt/openjdk@21 ./mvnw clean spring-boot:ru

public record Reservation (Long id, Long userId, Long roomId, LocalDate startDate, LocalDate endDate, ReservationStatus status) {

}
