package com.emp.RegisterController;

import java.io.IOException;

import com.emp.service.RegService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class UpdateController extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		
		 int id = Integer.parseInt(req.getParameter("id"));
	        double salary = Double.parseDouble(req.getParameter("sal"));
	        String email = req.getParameter("email");

	        RegService r = new RegService();
	        boolean status = r.updateRecord(id, salary, email);
	        
	        if (status) {
	            req.setAttribute("succesMsg", "Employee updated successfully");
	        } else {
	            req.setAttribute("ERRORMsg", "Employee update failed");
	        }

	        RequestDispatcher rd = req.getRequestDispatcher("Updatemp2.jsp");
	        rd.forward(req, res);

	}
}
