package com.emp.Entity;

public class Employee {
	private int id;
	private String name;
	private String dep;
	private double salary;
	private String  gender;
	private String email;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDep() {
		return dep;
	}
	public void setDep(String dep) {
		this.dep = dep;
	}
	public double getSalary() {
		return salary;
	}
	public void setSalary(double salary) {
		this.salary = salary;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public Employee(int id, String name, String dep, double salary, String gender, String email) {
	
		this.id = id;
		this.name = name;
		this.dep = dep;
		this.salary = salary;
		this.gender = gender;
		this.email = email;
	}
	public Employee() {
		
	}
	
	

}
