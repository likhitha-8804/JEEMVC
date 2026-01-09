<%@page import="com.Model.DAO"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit page</title>
</head>
<body>
<%
  try {
	   
   String uid=request.getParameter("uid");
   Integer userid=Integer.parseInt(uid);
   String password=request.getParameter("pa");
   String FulName=request.getParameter("fn");
   String Email=request.getParameter("em");
   String Phno=request.getParameter("phno");
   Long phoneno=Long.parseLong(Phno);
   String gender=request.getParameter("gn");
   
   Data d=new Data();
   d.setUserId(userid);
   d.setPassword(password);
   d.setFulname(FulName);
   d.setEmail(Email);
   d.setPhoneNo(phoneno);
   d.setGender(gender);
   
   int res=DAO.update(d);
   if(res>0) {
	   response.sendRedirect("SignIn.jsp?msg=update");
   }else {
	   response.sendRedirect("SignIn.jsp?msg=noupdate");
   }
   } catch(Exception e) {
	   response.sendRedirect("SignIn.jsp?msg=error");
	   e.printStackTrace();
	   
   }
   
   
%>

</body>
</html>