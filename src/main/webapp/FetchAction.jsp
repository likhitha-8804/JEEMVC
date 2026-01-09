<%@page import="java.util.ListIterator"%>
<%@page import="com.Model.DAO"%>
<%@page import="java.util.List"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FetchAction page</title>
</head>
<body>
<center>
<h3>Login Successful</h3>
<%
    String uid=(String)session.getAttribute("uid");
    Integer userid=Integer.parseInt(uid);
    String password=(String)session.getAttribute("password");
    
    Data d=new Data();
    d.setUserId(userid);
    d.setPassword(password);
    List li=DAO.fetch(d);
    ListIterator ii=li.listIterator();
    while(ii.hasNext()) 
    {
    	Data d2=(Data)ii.next();
   %> <table border="1">
   <tr>
   <th>UserId</th><th>Password</th><th>Fulname</th><th>Email</th><th>PhoneNo</th><th>Gender</th>
   <th>Edit</th><th>Delete</th>
   </tr>
 
<tr>
   <td><%=d2.getUserId() %></td>
   <td><%=d2.getPassword() %></td>
   <td><%=d2.getFulname() %></td>
   <td><%=d2.getEmail() %></td>
   <td><%=d2.getPhoneNo() %></td>
   <td><%=d2.getGender() %></td>
   <td><a href="EditAction.jsp?uid=<%=d2.getUserId() %>">Edit</a></td>
   <td><a href="DeleteAction.jsp?uid=<%=d2.getUserId() %>">Delete</a></td>
  </tr>
  </table>
  <%}%> 
  <a href ="EndAction.jsp?msg=end">Logout</a>
</center>
</body>
</html>