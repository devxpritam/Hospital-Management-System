package com.aurilo.anantabalia.hospitalManagement.repository;

import com.aurilo.anantabalia.hospitalManagement.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AppointmentRepository extends JpaRepository<Appointment, Long> {
}