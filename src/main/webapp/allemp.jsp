<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<!-- Bootstrap CSS (optional) -->
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
table {
    width: 70%;
    margin: 50px auto;
    border-collapse: collapse;
    font-family: Arial, sans-serif;
}
th, td {
    border: 1px solid #333;
    padding: 10px;
    text-align: center;
}
th {
    background-color: #2c3e50;
    color: white;
}
tr:nth-child(even) {
    background-color: #f2f2f2;
}
</style>

</head>

<body>

<h2 align="center">Employee Details</h2>



<table>
<thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Department</th>
        <th>Salary</th>
        <th>Gender</th>
        <th>Email</th>
    </tr>
</thead>

<tbody>
    <c:forEach var="emp" items="${emplist}">
        <tr>
            <td>${emp.id}</td>
            <td>${emp.name}</td>
            <td>${emp.dep}</td>
            <td>${emp.salary}</td>
            <td>${emp.gender}</td>
            <td>${emp.email}</td>
        </tr>
    </c:forEach>
</tbody>
</table>


</body>
</html>
