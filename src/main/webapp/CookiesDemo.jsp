<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<html>
<head>
<title>CookiesDemo</title>
</head>

<body>



<h2>CookiesDemo</h2>

<form action="CookiesDemo.jsp" method="get">

Name :
<input type="text" name="usernm">

<input type="submit" value="Submit Query">

</form>

</body>
</html>
CookiesDemo.jsp: 
<%@ page import="jakarta.servlet.http.Cookie" %>

<html>
<head>
<title>Session Management using Cookies</title>
</head>

<body>

<h2>Session Management using Cookies</h2>

<%
String username = request.getParameter("usernm");

Cookie[] cookies = request.getCookies();

int visitCount = 0;
boolean userExists = false;

if (cookies != null) {

for (Cookie cookie : cookies) {

if (cookie.getName().equals("visitCount")) {
visitCount = Integer.parseInt(cookie.getValue());
}

if (cookie.getName().equals("username")) {
userExists = true;
}

}

}



visitCount++;

Cookie visitCookie = new Cookie("visitCount", String.valueOf(visitCount));
visitCookie.setMaxAge(60 * 60 * 24);

response.addCookie(visitCookie);

if (!userExists && username != null) {

Cookie userCookie = new Cookie("username", username);
userCookie.setMaxAge(60 * 60 * 24);

response.addCookie(userCookie);
}

%>

<p>Hello <%= username != null ? username : "Guest" %>
You have hit the page <%= visitCount %> time(s)</p>

<a href="CookiesDemo.jsp?usernm=<%= username %>">Hit Again</a>

</body>
</html>
