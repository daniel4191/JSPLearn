<%@ page import="com.edu.beans.BookBean"%>
<%@ page language="java" contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="name" value="Amy"></c:set>
<c:out value="${name }"></c:out>

<c:remove var="name"/>
<c:out value="${name }"></c:out>

<%
	BookBean book = new BookBean("The Secret", "Byrne, Rhonda", "Atria Books");
	request.setAttribute("bookOne", book);
%>

<c:set var="title" value="${bookOne.title }"></c:set>
<c:out value="${title }"></c:out>

<c:set var="author" value="<%= book.getAuthor() %>"></c:set>
<c:out value="${author }"></c:out>
<hr>

<c:set var="name">Tobey</c:set>
<c:out value="${name }"></c:out>

<%
	BookBean book2 = new BookBean("The Last Lecture", "Randy Pausch", "hyperion");
	request.setAttribute("bookTwo", book2);
%>

<c:set var="title">${bookTwo.title }</c:set>
<c:out value="${title }"></c:out>

<c:set var="author"><%= book2.getAuthor() %> </c:set>
<c:out value="${author }"></c:out><br>