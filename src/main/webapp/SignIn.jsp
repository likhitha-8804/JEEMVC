<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SignIn page</title>
<style type="text/css">
body {
    background-color: #9c8;
}
</style>
</head>
<body>
<center>
<h1>welcome to Sign In page</h1>
<form action="SignInAction.jsp" method="post">
<table>
<tr>
<td> <input type="text" name="uid" placeholder="enter user id"></td>
 </tr>
 <tr>
<td> <input type="password" name="pa" placeholder="enter password"></td>
 </tr>
 <tr>
<td style=text-align:center> <input type="submit" value="SignIn"></td>
 </tr>
</table>
</form>
<%
     String msg=request.getParameter("msg");
     if("error".equals(msg)) {
%><h2 style="color:red;">Invalid Details</h2>"
<%}
 if("invalid".equals(msg)) {
 %><h2 style="color:green;">Invalid userId/password</h2>
 <% }
 if("end".equals(msg)){
	 
 %><h2 style="color:green;">Successfully Logged Out</h2>
 <%}
 if("update".equals(msg)) {
	 
 %><h2 style="color:black;">Successfully profile is updated</h2>
 <%}
 if("noupdate".equals(msg)) {
 %><h2 style="color:green;">Successfully profile is not updated</h2>
 <% } 
 if("delete".equals(msg)) {
 %><h2 style="color:green;">Successfully profile is Deleted </h2>
 <%}
 if("notdeleted".equals(msg)) {
 %><h2 style="color:green;">Successfully profile is not deleted</h2>
 <%} %>
</center>

</body>
</html>