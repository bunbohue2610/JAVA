<%@page import="giohang.giohangbo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
       <%
       
       String ms= request.getParameter("ms");
       String mssua= request.getParameter("mssua");
       String sl= request.getParameter("txtsl");
       
       giohangbo gh=(giohangbo)session.getAttribute("gh");
       if(gh!=null){
    	   if(ms!=null) gh.xoa(ms);
    	   if(mssua!=null) 
    		   gh.Them(mssua, "", (long)0, Long.parseLong(sl));
    	   session.setAttribute("gh", gh);
    	   response.sendRedirect("htgio.jsp");
       }
       %>
</body>
</html>