<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Ajouter un utilisateur</title>
    <link rel="stylesheet" href="style.css">
    
</head>
<body>
<div class="add-form">
    <h2>Ajouter un utilisateur</h2>
    <form action="add-user" method="post">
        <label>Username:</label>
        <input type="text" name="username" required><br/>
        <label>Password:</label>
        <input type="password" name="password" required><br/>
        <label>Role:</label>
        <select name="role">
            <option value="user">User</option>
            <option value="admin">Admin</option>
        </select><br/><br/>
        <input type="submit" value="Ajouter">
    </form>
</div>

</body>
</html>
