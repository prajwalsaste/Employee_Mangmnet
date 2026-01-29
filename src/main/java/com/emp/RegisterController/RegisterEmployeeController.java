package com.emp.RegisterController;

import java.io.IOException;

import com.emp.Entity.Employee;
import com.emp.service.RegService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegisterEmployeeController extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		int id= Integer.parseInt(req.getParameter("id"));
		String name= req.getParameter("name");
		String dep= req.getParameter("dep");
		double salary=Double.parseDouble(req.getParameter("salary"));
		String email= req.getParameter("email");
		String gender= req.getParameter("gender");
		
		Employee e=new Employee(id ,name,dep,salary,email,gender);
		RegService r=new RegService();
		r.serviceInsert(e);
		
		req.setAttribute("succesMsg", "Employee registered successfully!");

	//	req.setAttribute("ERRORMsg", "UNABALE TO Employee registered successfully!");
		req.getRequestDispatcher("Dashbord.jsp").forward(req, res);

		
	}

}
