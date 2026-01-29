<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;
    background:#f1f5f9;
}

/* ===== NAVBAR ===== */
.navbar {
    height:60px;
    background:#0f172a;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 30px;
}

.logo{
    color:#38bdf8;
    font-size:20px;
    font-weight:bold;
}

.navbar ul{
    list-style:none;
    display:flex;
}

.navbar ul li{
    margin-left:18px;
}

.navbar ul li a{
    color:white;
    text-decoration:none;
    padding:8px 12px;
    border-radius:5px;
}

.navbar ul li a:hover{
    background:#38bdf8;
    color:#0f172a;
}

.logout{
    background:#ef4444;
}

.logout:hover{
    background:#dc2626;
}

/* ===== MAIN WRAPPER ===== */
.container{
    max-width:1100px;
    margin:30px auto;
    padding:0 20px;
}

/* ===== MESSAGE ===== */
.message{
    color:green;
    margin-bottom:20px;
    font-weight:bold;
}

/* ===== WELCOME SECTION ===== */
.welcome{
    background:white;
    padding:30px;
    border-radius:6px;
    border:1px solid #ddd;
    margin-bottom:30px;
}

.welcome h2{
    margin-bottom:10px;
    color:#0f172a;
}

.welcome p{
    color:#555;
}

/* ===== DASHBOARD BLOCKS ===== */
.blocks{
    display:grid;
    grid-template-columns: repeat(2, 1fr);
    gap:20px;
    margin-bottom:30px;
}

.block{
    background:white;
    padding:25px;
    border:1px solid #ddd;
    border-radius:6px;
}

.block h3{
    margin-bottom:10px;
    color:#0f172a;
}

.block p{
    color:#555;
}

/* ===== SEARCH SECTION ===== */
.search-box{
    background:white;
    padding:25px;
    border:1px solid #ddd;
    border-radius:6px;
    margin-bottom:30px;
}

.search-box h3{
    margin-bottom:15px;
    color:#0f172a;
}

.search-box input[type="text"]{
    padding:8px;
    width:250px;
}

.search-box input[type="submit"]{
    padding:8px 14px;
    cursor:pointer;
}

/* ===== FOOTER ===== */
footer{
    background:#e5e7eb;
    padding:14px;
    text-align:center;
    color:#444;
}
</style>

</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="logo">Employee Management System</div>
    <ul>
        <li><a href="index.jsp">Add Employee</a></li>
        <li><a href="ViewEmployee.jsp">View Employees</a></li>
        <li><a href="Update.jsp">Update Employee</a></li>
        <li><a href="deleteEmployee.jsp">Delete Employee</a></li>
        <li><a href="logout" class="logout">Logout</a></li>
    </ul>
</nav>

<div class="container">

    <!-- SUCCESS MESSAGE -->
    <div class="message">${succesMsg}</div>
    <h1 style="color:green">${successMsg}</h1>
    <h1 style="color:red">${ErrorMsg}</h1>

    <!-- WELCOME -->
    <div class="welcome">
        <h2>Welcome to Employee Dashboard</h2>
        <p>
            This dashboard allows you to manage employee records efficiently
            using Add, View, Update, and Delete operations.
        </p>
    </div>

    <!-- INFO BLOCKS -->
    <div class="blocks">
        <div class="block">
            <h3>Employee Operations</h3>
            <p>
                Manage employee related tasks including add, update, and delete
                operations from the system.
            </p>
        </div>

        <div class="block">
            <h3>System Navigation</h3>
            <p>
                Use the navigation bar above to move between different modules
                of the application.
            </p>
        </div>
    </div>

    <!-- SEARCH (FOOTER KE UPAR) -->
    <div class="search-box">
        <h3>Search Employee</h3>
        <form action="viewEmployee" method="get">
            <input type="text" name="id" placeholder="Enter Employee ID" required>
            <input type="submit" value="Search">
        </form>
    </div>

</div>

<footer>
    © 2026 Employee Management System
</footer>

</body>
</html>
