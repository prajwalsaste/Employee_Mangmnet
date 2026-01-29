<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>

<style>
body {
    font-family: Arial, sans-serif;
    background-color: #e6f2ff;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    gap: 40px;
    margin: 0;
}

/* ===== FORM CONTAINER ===== */
.form-box {
    background: #fff;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    width: 350px;
}

/* ===== HEADING ===== */
.form-box h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

/* ===== LABEL ===== */
.form-box label {
    display: block;
    margin-bottom: 6px;
    font-weight: bold;
    color: #555;
}

/* ===== INPUT ===== */
.form-box input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

/* ===== BUTTON ===== */
.form-box input[type="submit"] {
    width: 100%;
    padding: 12px;
    background: #007BFF;
    color: white;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
}

.form-box input[type="submit"]:hover {
    background: #0056b3;
}
</style>

</head>
<body>

<!-- Search Employee -->
<div class="form-box">
    <h2>Search Employee</h2>
    <form action="viewEmployee" method="get">
        <label>Enter Employee ID</label>
        <input type="text" name="id" placeholder="Employee ID" required>
        <input type="submit" value="Search">
    </form>
</div>

<!-- View All Employees (SAME DESIGN) -->
<div class="form-box">
    <h2>View Employees</h2>
    <form action="AllEmp" method="get">
        <label>View all employee records</label>
        <input type="text" name="allemp" value="All Employees" disabled>
        <input type="submit" name ="seeall"value="View All">
    </form>
</div>

</body>
</html>
