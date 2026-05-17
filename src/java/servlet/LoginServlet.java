package servlet;

import dao.LoginDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Personne;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private LoginDAO loginDAO;

    @Override
    public void init() throws ServletException {
        loginDAO = new LoginDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("auth/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        Personne user = loginDAO.authenticate(email, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            // Redirect based on role
            switch (user.getTypePersonne()) {
                case "DSI":
                    response.sendRedirect("ReclamationServlet?action=listDSI");
                    break;
                case "TS":
                    response.sendRedirect("ReclamationServlet?action=listTS");
                    break;
                case "EMPLOYE":
                    response.sendRedirect("ReclamationServlet?action=listEmploye");
                    break;
                default:
                    response.sendRedirect("LoginServlet?error=role");
                    break;
            }
        } else {
            response.sendRedirect("auth/login.jsp?error=1");
        }
    }
}
