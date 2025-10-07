package com.example.Employee.Record.System.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.Employee.Record.System.models.EmployeeModel;
import com.example.Employee.Record.System.repositories.EmployeeRepository;

@Service
public class EmployeeService {
    @Autowired
    private EmployeeRepository empRepo;
    public void insertEmployee(EmployeeModel emp) {
        empRepo.save(emp);
    }

    public List<EmployeeModel> getEmployee() {
        return empRepo.findAll();
    }
}
