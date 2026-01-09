<%@page import="java.util.ListIterator"%>
<%@page import="java.util.List"%>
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
  String uid=request.getParameter("uid");
  Integer userId=Integer.parseInt(uid);
  //out.println(uid);
  Data d=new Data();
  d.setUserId(userId);
  List li=DAO.fetch(d);
  ListIterator ii=li.listIterator();
  while(ii.hasNext()){
	  Data d2=(Data)ii.next(); 
  
%>
<form action="Edit.jsp" method="post">
<table border="1">
<tr> <th>UserId</th> <td> <input type="text" name="uid" value="<%=d2.getUserId() %>"></td></tr>
<tr> <th>Password</th> <td><input type="text" name="pa" value="<%=d2.getPassword() %>"></td></tr>
<tr> <th>FulName</th> <td><input type="text" name="fn" value="<%=d2.getFulname() %>"></td></tr>
<tr> <th>Email</th> <td><input type="email" name="em" value="<%=d2.getEmail() %>"></td></tr>
<tr> <th>PhoneNo</th> <td><input type="number" name="phno" value="<%=d2.getPhoneNo() %>"></td></tr>
<tr> <th>Gender</th> <td><input type="text" name="gn" value="<%=d2.getGender() %>"></td></tr>
<tr> <td colspan="2" style="text-align:center;"><input type="submit" value="Edit"></td></tr>
</table>
</form>
<%} %>
</body>
</html>