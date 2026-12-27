<%@ page import="com.edu.beans.BookBean" %>
<%@ page language="java" contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<% BookBean book = new BookBean();%>

<c:set target="<%=book %>" property="title" value="The Secret"></c:set>
<%=book.getTitle()%><br>

<c:set var="b" value="<%=book %>"></c:set>
<c:set target="${b }" property="author" value="Byrne, Rhonda"></c:set>
${b.author}