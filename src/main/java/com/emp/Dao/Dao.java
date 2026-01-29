package com.emp.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.emp.Entity.Employee;
import com.emp.utility.ConnectionFactory;

public class Dao {

	
	ConnectionFactory con= new ConnectionFactory();
	public void insertEmployee(Employee emp)
	{
		Connection c = con.getconnection();
		try {
			  PreparedStatement ps = c.prepareStatement(
		                "INSERT INTO emp_details (id, name, dep, sal, gender, email) VALUES (?,?,?,?,?,?)" );
			ps.setInt(1, emp.getId());
			ps.setString(2, emp.getName());
			ps.setString(3, emp.getDep());
			ps.setDouble(4, emp.getSalary());
			ps.setString(5, emp.getEmail());
			ps.setString(6, emp.getGender());
			
			int count = ps.executeUpdate();
			
			if(count==1)
			{
				System.out.println("Emp detils is inserted");
			}
			else
			{
				System.out.println("not inserted");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
	}
	
	public Employee getSingleRecord(int id) {
		Employee emp=new Employee();
		try {
			Connection c = con.getconnection();
			PreparedStatement ps = c.prepareStatement("select * from emp_details where id=?");
			ps.setInt(1, id);
			ResultSet result = ps.executeQuery();
			
			while (result.next()) {
			int i=result.getInt("id");
			String n=result.getString("name");
			String d=result.getString("dep");
			double s=result.getDouble("sal");
			String g=result.getString("gender");
			String e=result.getString("email");	 
				
			emp.setId(i);
			emp.setName(n);
			emp.setDep(d);
			emp.setSalary(s);
			emp.setGender(g);
			emp.setEmail(e);	
			
			}	
			return emp;
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	
	
	public boolean UpdateRecord(int id,double salary, String email)
	{
		
		Connection c = con.getconnection();
		try {
			PreparedStatement ps = c.prepareStatement("UPDATE emp_details SET sal=?, email=? WHERE id=?");
			ps.setDouble(1, salary);
			ps.setString(2, email);
			ps.setInt(3, id);
			int executeUpdate = ps.executeUpdate();
			if(executeUpdate==1)
			{
				return true;
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		return false;
	}
	
	
	public Boolean deleteemp(int id)
	{
		
		Connection c = con.getconnection();
		try {
			PreparedStatement ps = c.prepareStatement("DELETE FROM emp_details WHERE id=?");
			ps.setInt(1, id);
			int count = ps.executeUpdate();
			
			if(count==1)
			{
				return true;
			}
			else
			{
				System.out.println("Employee Record is Not Deleted");
			}
		} catch (SQLException e) {
		
			e.printStackTrace();
		}
		return  false;
	}
	
	public ArrayList<Employee>  selectAllemployee()
	{
		ArrayList<Employee> elist=new ArrayList<Employee>();
		
		Connection c = con.getconnection();
		try {
			Statement statement = c.createStatement();
			ResultSet rs = statement.executeQuery("select * from emp_details");
			
			while(rs.next())
			{
				Employee e=new Employee();
				
				e.setId(rs.getInt("id"));
	            e.setName(rs.getString("name"));
	            e.setDep(rs.getString("dep"));
	            e.setSalary(rs.getDouble("sal"));
	            e.setGender(rs.getString("gender"));
	            e.setEmail(rs.getString("email"));
	            
	            
				elist.add(e);
				
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		return elist;
		
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
