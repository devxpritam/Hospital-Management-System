package com.aurilo.anantabalia.hospitalManagement.repository;

import com.aurilo.anantabalia.hospitalManagement.entity.Doctor;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DoctorRepository extends JpaRepository<Doctor, Long> {
}