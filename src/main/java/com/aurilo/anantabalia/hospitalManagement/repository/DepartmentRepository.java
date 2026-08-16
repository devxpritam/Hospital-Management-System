package com.aurilo.anantabalia.hospitalManagement.repository;

import com.aurilo.anantabalia.hospitalManagement.entity.Department;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DepartmentRepository extends JpaRepository<Department, Long> {
}