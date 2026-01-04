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
         String masach= request.getParameter("ma");
         String tensach= request.getParameter("ta");
         String gia= request.getParameter("gia");
         
         giohangbo gh= null;
         if(session.getAttribute("gh")==null){
        	 gh= new giohangbo();
        	 session.setAttribute("gh",gh);
         }
         gh=(giohangbo) session.getAttribute("gh");
         gh.Them(maao,tenao,Long.parseLong(gia), (long)1);
         session.setAttribute("gh",gh);
         response.sendRedirect("htgio.jsp");
       %>
   
</body>
</html>