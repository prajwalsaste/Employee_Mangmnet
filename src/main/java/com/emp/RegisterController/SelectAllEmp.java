package com.emp.RegisterController;

import java.io.IOException;
import java.util.ArrayList;

import com.emp.Entity.Employee;

import com.emp.service.RegService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class SelectAllEmp extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		
		RegService r= new RegService();
		ArrayList<Employee> s = r.selectAllemployee();
		req.setAttribute("empList", s);
		RequestDispatcher rd=req.getRequestDispatcher("allemp.jsp");
		rd.forward(req, res);
	}

}
