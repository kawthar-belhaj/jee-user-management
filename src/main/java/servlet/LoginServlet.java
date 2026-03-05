package servlet;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // On récupère l'utilisateur complet (avec rôle)
        User user = userDAO.getUserByCredentials(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole()); // stocker le rôle
            response.sendRedirect("user-list"); // redirection vers la liste des utilisateurs
        } else {
            request.setAttribute("error", "Identifiants incorrects !");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
