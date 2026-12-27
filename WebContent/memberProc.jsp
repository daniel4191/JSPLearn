<%@ page import="com.edu.biz.MemberService" %>
<%@ page contentType="text/html; charset=utf-8" %>

<%
	request.setCharacterEncoding("utf-8");
%>

<jsp:useBean id="member" class="com.edu.beans.Member" />
<jsp:setProperty property="*" name="member"/>

<%
	MemberService service = new MemberService();
	service.memberInsert(member);
	
	RequestDispatcher rd = request.getRequestDispatcher("memberOutput.jsp");
	rd.forward(request, response);
%>