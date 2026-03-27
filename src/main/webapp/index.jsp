<%@ page language="java" %>

<html>
<head>
<style>
body {
    margin: 0;
    font-family: Arial;
}

.header {
    background: black;
    color: white;
    text-align: center;
    padding: 15px;
}

.sidebar {
    width: 200px;
    float: left;
    height: 100vh;
    background: #f2f2f2;
    padding: 20px;
}

.sidebar a {
    display: block;
    margin: 10px 0;
    text-decoration: none;
    color: black;
}

.sidebar a:hover {
    color: green;
}

.content {
    margin-left: 220px;
    padding: 20px;
    background: #eaf7ea;
    min-height: 100vh;
}
</style>
</head>

<body>

<div class="header">
    <h1>ACE Engineering College</h1>
</div>

<div class="sidebar">
    <a href="HomeServlet?section=about">About</a>
    <a href="HomeServlet?section=departments">Departments</a>
    <a href="HomeServlet?section=contact">Contact</a>
</div>

<div class="content">

<%
String section = (String) request.getAttribute("section");
if (section == null) {
    section = "about";
}
%>



<% if (section.equals("about")) { %>
<p>
ACE Engineering College was established with the objective of nurturing young engineers...
</p>

<% } else if (section.equals("departments")) { %>
<p>
Departments: CSE, ECE, IT, Mechanical, Civil.
</p>

<% } else if (section.equals("contact")) { %>
<p>
Contact: ace@gmail.com
</p>
<% } %>

</div>

</body>
</html>