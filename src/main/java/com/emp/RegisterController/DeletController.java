package com.emp.RegisterController;

import java.io.IOException;

import com.emp.service.RegService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DeletController extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		RegService r=new RegService();
		
		int id=Integer.parseInt(req.getParameter("id"));
		
		Boolean deleteemp = r.deleteemp(id);
		
		if(deleteemp)
		{
			req.setAttribute("successMsg", "Employee Record Is Deleted");
		}
		else
		{
			req.setAttribute("ErrorMsg", "Employee Record Is Not Deleted");
		}
		
		RequestDispatcher rd= req.getRequestDispatcher("Dashbord.jsp");
		rd.forward(req, res);
	}

}
