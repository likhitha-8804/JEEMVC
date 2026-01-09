<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign up page</title>
<style type="text/css">
body {
    background-color: #9c8;
}
</style>
</head>
<body>
<center>
<h1>Welcome to signup page</h1>
<form action="SignUpAction.jsp" method="post">
 <table>
 <tr>
 <td> <input type="text" name="uid" placeholder="Enter user id"> </td>
 </tr>
 <tr>
 <td> <input type="password" name="pa" placeholder="Enter password"> </td>
 </tr>
  <tr>
 <td> <input type="text" name="fn" placeholder="Enter fulname"> </td>
 </tr>
  <tr>
 <td> <input type="Email" name="em" placeholder="Enter Email id"> </td>
 </tr>
  <tr>
 <td> <input type="Number" name="phno" placeholder="Enter phoneno"> </td>
 </tr>
  <tr>
 <td>
  Gender: 
  <input type="radio" name="gn" value="Male" >Male
  <input type="radio" name="gn" value="Female" >female
  </td>
 </tr>
 <tr style=text-align:center>
  <td><input type="submit" value="sign up"></tr>
 </tr>
 
 </table>
</form>
<% 
String msg=request.getParameter("msg");
if("valid".equals(msg)) {
%>
<h3 style="color:green;">Account is Created Successfully</h3>
<%}
if("invalid".equals(msg)) {	
%>
<h3 style="color: red;">something went wrong</h3>
<%}
if("error".equals(msg)) {

%>
<h3 style="color: red;">invalid Access</h3>
<%}
%>
<i>click here if already registered? <a href="signup.jsp">signup</a></i>
</center>
</body>
</html>