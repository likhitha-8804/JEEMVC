<%@page import="java.sql.Connection"%>
<%@page import="com.Model.DAO"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up Action page</title>
</head>
<body>
<center>
Hello
<h1>SignUp Action</h1>
<%-- Hello --%>

<%     try {
	

       String uid=request.getParameter("uid");
       Integer userId=Integer.parseInt(uid);
       String password=request.getParameter("pa");
	   String fulname=request.getParameter("fn");
	   String email=request.getParameter("em");
	   String phno=request.getParameter("phno");
	   Long phoneNo=Long.parseLong(phno);
	   
  	   String gender=request.getParameter("gn");
  	   /*
  	   out.println(uid);
  	   out.println(password);
  	   out.println(fulname);
  	   out.println(email);
  	   out.println(phno);
  	   out.println(gender);
  	   */
  	   
      Data d=new Data();
  	  d.setUserId(userId);
  	  d.setPassword(password);
  	  d.setFulname(fulname);
  	  d.setEmail(email);
  	  d.setPhoneNo(phoneNo);
  	  d.setGender(gender);
  	  
  	  int res=DAO.insert(d);
  	  if(res>0) {
  		  response.sendRedirect("signup.jsp?msg=valid");
  	  }else {
  		  response.sendRedirect("signup.jsp?msg=invalid");
  	  }
    }catch(Exception e) {
    	response.sendRedirect("signup.jsp?msg=error");
    	e.printStackTrace();
    	
    }
  	  /*
  	   out.println(d.getUserId());
	   out.println(d.getPassword());
	   out.println(d.getFulname());
	   out.println(d.getEmail());
	   out.println(d.getPhoneNo());
	   out.println(d.getGender());
	   */
  	
	  Connection con=DAO.mycon();
	  out.println(con);
%>

</center>
</body>
</html>