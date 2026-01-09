<%@page import="com.Model.DAO"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Action page</title>
</head>
<body>
<% 
   String uid=request.getParameter("uid");
   Integer userId=Integer.parseInt(uid);
   Data d=new Data();
   d.setUserId(userId);
   int res=DAO.delete(d);
   if(res>0) {
	   response.sendRedirect("SignIn.jsp?msg=delete");
   }else {
	   response.sendRedirect("SignIn.jsp?msg=notdeleted");
   }
   
%>

</body>
</html>