<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<html>
<head>
</head>
<body>
	<%
		Enumeration<String> list = request.getHeaderNames();
		while (list.hasMoreElements()){
			String key = list.nextElement();
			out.print("<br>" + key + " : " + request.getHeader(key));
		}
	%>
</body>
</html>