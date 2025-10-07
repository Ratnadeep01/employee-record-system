package com.example.Employee.Record.System.controllers;

import org.springframework.web.bind.annotation.RestController;

import com.example.Employee.Record.System.models.EmployeeModel;
import com.example.Employee.Record.System.services.EmployeeService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;


@RestController
@CrossOrigin("*")
@RequestMapping("/api")
public class EmployeeController {
    @Autowired
    private EmployeeService empService;

    
    @PostMapping("/postEmployee")
    public ResponseEntity<String> postEmployee(@RequestBody EmployeeModel emp) {
        try {
            empService.insertEmployee(emp);
            return ResponseEntity.status(HttpStatus.CREATED).body("Created Successfully");
        }catch(DataAccessException dae) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Database Server Error: " + dae.getMessage());

        }catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Failed to create complaint: " + e.getMessage());
        }
    }

    @GetMapping("/getEmployees")
    public ResponseEntity<Object> getEmployee() {
        try {
            return ResponseEntity.status(HttpStatus.CREATED).body(empService.getEmployee());
        }catch(DataAccessException dae) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Database Server Error: " + dae.getMessage());

        }catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Failed to create complaint: " + e.getMessage());
        }
    }


    
}
