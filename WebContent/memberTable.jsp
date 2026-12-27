<%@ page contentType="text/html; charset=utf-8"%>
<%@ page import="java.sql.*" %>

<%
	Class.forName("oracle.jdbc.OracleDriver");
	String url="jdbc:oracle:thin:@127.0.0.1:1521/FREEPDB1";
	Connection conn = DriverManager.getConnection(url, "scott", "tiger");
	
	Statement stmt = conn.createStatement();
	String sql = "CREATE table member(id varchar2(10) primary key, passwd varchar2(10), name varchar2(10), mail varchar2(20))";
	stmt.executeUpdate(sql);
	out.print("member 테이블이 생성 되었습니다.");
	stmt.close();
	conn.close();
%>