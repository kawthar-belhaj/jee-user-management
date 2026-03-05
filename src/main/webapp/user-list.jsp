<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, model.User" %>
<html>
<head>
    <title>Liste des utilisateurs</title>
    <link rel="stylesheet" href="style.css">
    
</head>
<body>
<div class="navbar">
    <div class="nav-left">
        <a href="add-user.jsp">Ajouter un utilisateur</a>
    </div>
    <div class="nav-right">
        <a href="logout">Logout</a>
    </div>
</div>

    <h2>Utilisateurs</h2>
    <table border="1">
        <tr>
            <th>ID</th><th>Username</th><th>Password</th><th>Actions</th>
        </tr>
        <%
            List<User> users = (List<User>) request.getAttribute("users");
            for(User u : users){
        %>
        <tr>
            <td><%= u.getId() %></td>
            <td><%= u.getUsername() %></td>
            <td><%= u.getPassword() %></td>
            <td>
                <a href="edit-user?id=<%= u.getId() %>">Edit</a>
                <a href="delete-user?id=<%= u.getId() %>">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

</body>
</html>
