<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
    
</head>
<body>
    <h2>Connexion</h2>
    <form action="login" method="post">
        <label>Username:</label>
        <input type="text" name="username" required /><br/>
        <label>Password:</label>
        <input type="password" name="password" required /><br/>
        <input type="submit" value="Login" />
    </form>

    <p style="color:red;">
        ${error}
    </p>
</body>
</html>
