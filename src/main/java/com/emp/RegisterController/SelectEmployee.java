package com.emp.RegisterController;

import java.io.IOException;
import java.util.List;

import com.emp.Dao.Dao;
import com.emp.Entity.Employee;
import com.emp.service.RegService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class SelectEmployee extends HttpServlet{

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        Dao dao = new Dao();
     
   int id = Integer.parseInt(req.getParameter("id"));
		
   RegService r = new RegService();
	Employee emp = r.getEmployeeById(id);
		
	
		req.setAttribute("emp", emp);
		
	RequestDispatcher rd = req.getRequestDispatcher("result.jsp");
		rd.forward(req, res);
       
		
	}
}
