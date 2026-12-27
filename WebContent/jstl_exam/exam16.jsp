<%@ page language="java" contentType="text/html; charset=utf-8"%>
<%@ page import="java.io.*, java.util.*, java.sql.*"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<sql:setDataSource var="myoracle2"
	driver="oracle.jdbc.OracleDriver"
	url="jdbc:oracle:thin:@127.0.0.1:1521/FREEPDB1"
	user="scott"
	password="tiger"/>

<sql:query dataSource="${myoracle2 }" var="result">
	select * from dept
</sql:query>

<table border="1">
	<tr>
		<th>DEPTNO</th><th>DNAME</th><th>Location</th>
	</tr>
	<c:forEach var="row" items="${result.rows }">
		<tr>
			<td><c:out value="${row.deptno }"></c:out></td>
			<td><c:out value="${row.dname }"></c:out></td>
			<td><c:out value="${row.loc }"></c:out></td>
		</tr>
	</c:forEach>
</table>