package com.emp.service;

import java.util.ArrayList;

import com.emp.Dao.Dao;
import com.emp.Entity.Employee;

public class RegService {
	Dao d=new Dao();
	
	
	public void serviceInsert(Employee emp)
	{
		d.insertEmployee(emp);
	}
	
	
	 public Employee getEmployeeById(int id) {
	        return d.getSingleRecord(id);
	    }
	 
	 public boolean updateRecord(int id, double salary, String email)
	 {
	     return d.UpdateRecord(id, salary, email);
	 }
	 
	public Boolean  deleteemp(int id)
	{
		return d.deleteemp(id);
		
	}
	
	public ArrayList<Employee>  selectAllemployee()
	{
		return d.selectAllemployee();
	}
}
