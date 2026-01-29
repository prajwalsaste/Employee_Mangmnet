<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>
body {
    font-family: Arial, sans-serif;
    background-color: #e6f2ff;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.form-box {
    background: #fff;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    width: 350px;
}

.form-box h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

.form-box label {
    display: block;
    margin-bottom: 6px;
    color: #555;
    font-weight: bold;
}

.form-box input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

.form-box input[type="submit"] {
    width: 100%;
    padding: 12px;
    background: #28a745;
    color: #fff;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
}
</style>

</head>
<body>

<div class="form-box">
    <h2>Update Employee</h2>

    <form action="update" method="post">
        <label>Enter Employee ID</label>
        <input type="text" name="id" placeholder="Employee ID" required>
        <input type="text"name="sal"placeholder="Employee salary" required>
        <input type="text"name="email"placeholder="Employee Email" required>
        <input type="submit" value="Update">
    </form>
</div>

</body>
</html>
