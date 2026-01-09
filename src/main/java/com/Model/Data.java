package com.Model;

public class Data {
	private Integer userId;
	private String password;
	private String fulname;
	private String email;
	private Long phoneNo;
	private String gender;
	public Data() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Data(Integer userId, String password, String fulname, String email, Long phoneNo, String gender) {
		super();
		this.userId = userId;
		this.password = password;
		this.fulname = fulname;
		this.email = email;
		this.phoneNo = phoneNo;
		this.gender = gender;
	}
	public Integer getUserId() {
		return userId;
	}
	public void setUserId(Integer userId) {
		this.userId = userId;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getFulname() {
		return fulname;
	}
	public void setFulname(String fulname) {
		this.fulname = fulname;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public Long getPhoneNo() {
		return phoneNo;
	}
	public void setPhoneNo(Long phoneNo) {
		this.phoneNo = phoneNo;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	@Override
	public String toString() {
		return "Data [userId=" + userId + ", password=" + password + ", fulname=" + fulname + ", email=" + email
				+ ", phoneNo=" + phoneNo + ", gender=" + gender + "]";
	}
	
	

}
