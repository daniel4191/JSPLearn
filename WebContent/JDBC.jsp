<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
	// 1. JDBC Driver 로딩
	Class.forName("oracle.jdbc.driver.OracleDriver");

	// 2.DB접속
	String url = "jdbc:oracle:thin:@localhost:1521/FREEPDB1";
	Connection conn = DriverManager.getConnection(url, "scott", "tiger");
	
	// 3. Statemet or PreparedStatement 객체 생성
	Statement stmt = conn.createStatement();
	
	//4.SQL 실행
	// stmt.executeUpdate("create table test(id varchar2(5), pwd varchar2(5))");
	/*
	stmt.executeUpdate("insert into test values ('aa', '11')");
	stmt.executeUpdate("insert into test values ('bb', '22')");
	stmt.executeUpdate("insert into test values ('cc', '33')");
	*/
	
	/* ResultSet rs = stmt.executeQuery("select * from test");
	while (rs.next()){
		out.print(("<br>"+rs.getString("id") + ":" + rs.getString(2)));
	} */
	
	String id = request.getParameter("id");
	String pwd = request.getParameter("pwd");
	
	PreparedStatement pstmt = conn.prepareStatement("insert into test values(?,?)");
	pstmt.setString(1, id);
	pstmt.setString(2, pwd);
	pstmt.executeUpdate();
	
	
	// 5.자원해제
	// rs.close();
	stmt.close();
	conn.close();
%>