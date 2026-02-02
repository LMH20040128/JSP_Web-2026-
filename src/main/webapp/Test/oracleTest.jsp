<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, util.DBUtil" %>

<html>
<head>
<meta charset="UTF-8">
<title>Oracle 연결 테스트</title>
</head>
<body>

<h2>Oracle DB 테스트</h2>

<%
try(
    Connection conn = DBUtil.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM userinfo");
    ResultSet rs = ps.executeQuery();
){
    out.println("✅ 연결됨<br>");

    if(rs.next()){
        out.println("👤 회원 수 : " + rs.getInt(1) + "<br>");
    } else {
        out.println("⚠️ rs.next()가 false임 (이건 거의 안 나옴)<br>");
    }

} catch(Exception e){
    out.println("<h3>❌ 실패</h3>");
    out.println("<pre>");
    e.printStackTrace(new java.io.PrintWriter(out));
    out.println("</pre>");
}
%>

</body>
</html>
