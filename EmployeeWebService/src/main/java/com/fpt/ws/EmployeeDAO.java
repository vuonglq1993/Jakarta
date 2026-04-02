package com.fpt.ws;

import io.github.cdimascio.dotenv.Dotenv;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object – handles all DB operations for Employee.
 */
public class EmployeeDAO {

    private static final Dotenv dotenv   = Dotenv.configure()
                                                  .directory(System.getProperty("user.dir"))
                                                  .ignoreIfMissing()
                                                  .load();

    private static final String URL      = dotenv.get("DB_URL");
    private static final String USERNAME = dotenv.get("DB_USERNAME");
    private static final String PASSWORD = dotenv.get("DB_PASSWORD");

    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver not found", e);
        }
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    /** Retrieve all employees */
    public List<Employee> getAllEmployees() throws SQLException {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT id, name, salary FROM employee";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Employee e = new Employee(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getDouble("salary")
                );
                list.add(e);
            }
        }
        return list;
    }

    /** Insert a new employee, returns generated id */
    public int addEmployee(Employee e) throws SQLException {
        String sql = "INSERT INTO employee (name, salary) VALUES (?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, e.getName());
            ps.setDouble(2, e.getSalary());
            ps.executeUpdate();

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) return keys.getInt(1);
            }
        }
        return -1;
    }

    /** Update an existing employee by id */
    public boolean updateEmployee(Employee e) throws SQLException {
        String sql = "UPDATE employee SET name = ?, salary = ? WHERE id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, e.getName());
            ps.setDouble(2, e.getSalary());
            ps.setInt(3, e.getId());

            return ps.executeUpdate() > 0;
        }
    }
}
