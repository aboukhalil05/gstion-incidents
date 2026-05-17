package servlet;

import dao.ReclamationDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Personne;

@WebServlet(name = "AffectationServlet", urlPatterns = {"/AffectationServlet"})
public class AffectationServlet extends HttpServlet {

    private ReclamationDAO reclamationDAO;

    @Override
    public void init() throws ServletException {
        reclamationDAO = new ReclamationDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("auth/login.jsp");
            return;
        }

        Personne user = (Personne) session.getAttribute("user");
        if (!"DSI".equals(user.getTypePersonne())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return;
        }

        try {
            int reclamationId = Integer.parseInt(request.getParameter("reclamationId"));
            int tsId = Integer.parseInt(request.getParameter("tsId"));
            
            reclamationDAO.affecterTechnicien(reclamationId, tsId, user.getId());
            response.sendRedirect("ReclamationServlet?action=listDSI");
            
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("ReclamationServlet?action=listDSI");
        }
    }
}
