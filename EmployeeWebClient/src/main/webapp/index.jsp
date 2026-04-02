<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.fpt.ws.*" %>
<%@ page import="java.util.List" %>
<%
    /* --- Call getEmployees via web service stub --- */
    EmployeeService_Service service = new EmployeeService_Service();
    EmployeeService         port    = service.getEmployeeServicePort();
    List<Employee>          list    = port.getEmployees();

    /* Handle add form submission */
    String msg = "";
    if ("add".equals(request.getParameter("action"))) {
        Employee e = new Employee();
        e.setName(request.getParameter("name"));
        e.setSalary(Double.parseDouble(request.getParameter("salary")));
        int newId = port.addEmployees(e);
        msg = "Added successfully! New ID = " + newId;
        list = port.getEmployees(); // refresh list
    }

    /* Handle update form submission */
    if ("update".equals(request.getParameter("action"))) {
        Employee e = new Employee();
        e.setId(Integer.parseInt(request.getParameter("id")));
        e.setName(request.getParameter("name"));
        e.setSalary(Double.parseDouble(request.getParameter("salary")));
        boolean ok = port.updateEmployee(e);
        msg = ok ? "Updated successfully!" : "Update failed – ID not found.";
        list = port.getEmployees();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FPT Employee Manager</title>
    <style>
        body  { font-family: Arial, sans-serif; margin: 30px; background: #f4f6f9; }
        h1    { color: #003366; }
        h2    { color: #0055aa; margin-top: 40px; }
        table { border-collapse: collapse; width: 100%; background: #fff; }
        th    { background: #003366; color: #fff; padding: 10px; }
        td    { padding: 8px 12px; border: 1px solid #ccc; text-align: center; }
        tr:nth-child(even) { background: #eef2f7; }
        .form-box { background: #fff; padding: 20px; border-radius: 6px;
                    box-shadow: 0 2px 6px rgba(0,0,0,.12); max-width: 420px; }
        input[type=text], input[type=number] {
            width: 100%; padding: 7px; margin: 5px 0 12px; box-sizing: border-box;
            border: 1px solid #aaa; border-radius: 4px; }
        button { background: #003366; color: #fff; padding: 8px 20px;
                 border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background: #0055aa; }
        .msg  { color: green; font-weight: bold; margin: 10px 0; }
    </style>
</head>
<body>

<h1>FPT – Employee Web Service Demo</h1>

<% if (!msg.isEmpty()) { %>
    <p class="msg"><%= msg %></p>
<% } %>

<!-- ===== Employee List ===== -->
<h2>All Employees</h2>
<table>
    <tr><th>ID</th><th>Name</th><th>Salary (VND)</th></tr>
    <% for (Employee e : list) { %>
    <tr>
        <td><%= e.getId() %></td>
        <td><%= e.getName() %></td>
        <td><%= String.format("%,.0f", e.getSalary()) %></td>
    </tr>
    <% } %>
</table>

<!-- ===== Add Employee ===== -->
<h2>Add Employee</h2>
<div class="form-box">
    <form method="post" action="index.jsp">
        <input type="hidden" name="action" value="add">
        <label>Name:</label>
        <input type="text" name="name" required placeholder="Nguyen Van A">
        <label>Salary:</label>
        <input type="number" name="salary" required placeholder="15000000" min="0">
        <button type="submit">Add</button>
    </form>
</div>

<!-- ===== Update Employee ===== -->
<h2>Update Employee</h2>
<div class="form-box">
    <form method="post" action="index.jsp">
        <input type="hidden" name="action" value="update">
        <label>ID:</label>
        <input type="number" name="id" required placeholder="1" min="1">
        <label>New Name:</label>
        <input type="text" name="name" required placeholder="New Name">
        <label>New Salary:</label>
        <input type="number" name="salary" required placeholder="20000000" min="0">
        <button type="submit">Update</button>
    </form>
</div>

</body>
</html>
