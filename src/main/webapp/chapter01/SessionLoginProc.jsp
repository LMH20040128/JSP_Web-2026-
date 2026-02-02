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
	request.setCharacterEncoding("utf-8");
	// Requset 영역에서 받음 
	String dbid = "soldesk";
	String dbpass = "12345";

	// request 객체에 id, pass 받아오기 
	String id = request.getParameter("id");
	String pass = request.getParameter("pass");
	// session 영역에 저장 
	session.setAttribute("id", id);
	session.setAttribute("pass", pass);
	// 5초 세션 영역 저장 
	세션유지시간: session.setMaxInactiveInterval(5); 
	%>
	<h2><%=id%>님 환영합니다.
	</h2>
	<!--  5초 뒤에 세션영역에 저장된 정보 소멸 -->
	<a href="SessionShopping.jsp">SolShop</a>

	<%-- 세션 유지 시간 <%=session.setMaxInactiveInterval(-1) %> 브라우저 닫을떄까지 무제한  --%>
	<%-- 세션 유지 시간 <%=session.setMaxInactiveInterval(604800) %> 7일 --%>
</body>
</html>