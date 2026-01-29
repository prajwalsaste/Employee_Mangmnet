<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Form</title>
<style>
    body {
        font-family: Arial, sans-serif;
       
         background-color: #e6f2ff; /* Light blue background */
        
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    form {
        background: #fff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        width: 350px;
    }

    form input {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 4px;
        transition: border-color 0.3s;
    }

    form input:focus {
        border-color: #007BFF;
        outline: none;
    }

    button {
        width: 100%;
        padding: 12px;
        background: #007BFF;
        color: #fff;
        border: none;
        border-radius: 4px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s;
    }

    button:hover {
        background: #0056b3;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }
</style>
</head>
<body>

<form action="UserReg"method="post">
    <h2>Employee Form</h2>
    <input type="number" name="id" placeholder="Enter Employee Id">
    <input type="text" name="name" placeholder="Enter Employee Name">
    <input type="text" name="dep" placeholder="Enter Employee Department">
    <input type="text" name="salary" placeholder="Enter Employee Salary">
    <input type="text" name="email" placeholder="Enter Employee Email">
    <input type="text" name="gender" placeholder="Enter Employee Gender">

    <button type="submit">Submit</button>
</form>

</body>
</html>
















