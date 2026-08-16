package com.aurilo.anantabalia.hospitalManagement.controller;

import com.aurilo.anantabalia.hospitalManagement.dto.AppointmentResponseDto;
import com.aurilo.anantabalia.hospitalManagement.dto.CreateAppointmentRequestDto;
import com.aurilo.anantabalia.hospitalManagement.dto.PatientResponseDto;
import com.aurilo.anantabalia.hospitalManagement.service.AppointmentService;
import com.aurilo.anantabalia.hospitalManagement.service.PatientService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/patients")
@RequiredArgsConstructor
public class PatientController {

    private final PatientService patientService;
    private final AppointmentService appointmentService;

    @PostMapping("/appointments")
    public ResponseEntity<AppointmentResponseDto> createNewAppointment(@RequestBody CreateAppointmentRequestDto createAppointmentRequestDto) {
        return ResponseEntity.status(HttpStatus.CREATED).body(appointmentService.createNewAppointment(createAppointmentRequestDto));
    }

    @GetMapping("/profile")
    private ResponseEntity<PatientResponseDto> getPatientProfile() {
        Long patientId = 4L;
        return ResponseEntity.ok(patientService.getPatientById(patientId));
    }

}
