package servlet;

import dao.CommentaireDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Personne;

@WebServlet(name = "CommentaireServlet", urlPatterns = {"/CommentaireServlet"})
public class CommentaireServlet extends HttpServlet {

    private CommentaireDAO commentaireDAO;

    @Override
    public void init() throws ServletException {
        commentaireDAO = new CommentaireDAO();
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
        
        try {
            int reclamationId = Integer.parseInt(request.getParameter("reclamationId"));
            String contenu = request.getParameter("contenu");
            
            commentaireDAO.addCommentaire(reclamationId, user.getId(), contenu);
            
            // Redirect back to the view page for TS
            if ("TS".equals(user.getTypePersonne())) {
                response.sendRedirect("ReclamationServlet?action=viewTS&id=" + reclamationId);
            } else {
                // If DSI or Employe can comment, handle redirect here
                response.sendRedirect("ReclamationServlet");
            }
            
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("ReclamationServlet");
        }
    }
}
