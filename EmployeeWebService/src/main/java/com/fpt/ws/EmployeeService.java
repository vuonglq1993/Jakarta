package com.fpt.ws;

import jakarta.jws.WebMethod;
import jakarta.jws.WebService;
import java.sql.SQLException;
import java.util.List;

/**
 * JAX-WS Web Service for Employee management.
 * Endpoint: http://localhost:8080/EmployeeWebService/EmployeeService
 */
@WebService(serviceName = "EmployeeService")
public class EmployeeService {

    private final EmployeeDAO dao = new EmployeeDAO();

    /**
     * 1. Retrieve all employees
     */
    @WebMethod
    public List<Employee> getEmployees() {
        try {
            return dao.getAllEmployees();
        } catch (SQLException e) {
            throw new RuntimeException("getEmployees failed: " + e.getMessage());
        }
    }

    /**
     * 2. Add a new employee record
     */
    @WebMethod
    public int addEmployees(Employee e) {
        try {
            return dao.addEmployee(e);
        } catch (SQLException ex) {
            throw new RuntimeException("addEmployees failed: " + ex.getMessage());
        }
    }

    /**
     * 3. Update an existing employee record
     */
    @WebMethod
    public boolean updateEmployee(Employee e) {
        try {
            return dao.updateEmployee(e);
        } catch (SQLException ex) {
            throw new RuntimeException("updateEmployee failed: " + ex.getMessage());
        }
    }
}
