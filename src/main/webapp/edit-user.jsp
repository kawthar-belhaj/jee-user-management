<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<html>
<head>
    <title>Modifier utilisateur</title>
    <link rel="stylesheet" href="style.css">
    
</head>
<body>
<div class="add-form">
    <h2>Modifier utilisateur</h2>
    <%
        User user = (User) request.getAttribute("user");
    %>
    <form action="edit-user" method="post">
        <input type="hidden" name="id" value="<%= user.getId() %>" />
        <label>Username:</label>
        <input type="text" name="username" value="<%= user.getUsername() %>" required /><br/>
        <label>Password:</label>
        <input type="password" name="password" value="<%= user.getPassword() %>" required /><br/>
        <input type="submit" value="Modifier" />
    </form>
 </div>
</body>
</html>
