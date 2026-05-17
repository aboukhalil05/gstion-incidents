package servlet;

import dao.ReclamationDAO;
import dao.CommentaireDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Personne;
import model.Reclamation;
import model.Categorie;

@WebServlet(name = "ReclamationServlet", urlPatterns = {"/ReclamationServlet"})
public class ReclamationServlet extends HttpServlet {

    private ReclamationDAO reclamationDAO;
    private CommentaireDAO commentaireDAO;
    private dao.PersonneDAO personneDAO;

    @Override
    public void init() throws ServletException {
        reclamationDAO = new ReclamationDAO();
        commentaireDAO = new CommentaireDAO();
        personneDAO = new dao.PersonneDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("auth/login.jsp");
            return;
        }

        Personne user = (Personne) session.getAttribute("user");
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "listEmploye":
                    request.setAttribute("reclamations", reclamationDAO.getReclamationsByEmploye(user.getId()));
                    request.getRequestDispatcher("employe/mesReclamations.jsp").forward(request, response);
                    break;
                case "listDSI":
                    request.setAttribute("reclamations", reclamationDAO.getAllReclamations());
                    request.setAttribute("techniciens", personneDAO.getAllTechniciens());
                    request.getRequestDispatcher("dsi/listeReclamations.jsp").forward(request, response);
                    break;
                case "listTS":
                    request.setAttribute("reclamations", reclamationDAO.getReclamationsByTechnicien(user.getId()));
                    request.getRequestDispatcher("ts/mesTickets.jsp").forward(request, response);
                    break;
                case "viewTS":
                    int id = Integer.parseInt(request.getParameter("id"));
                    // In a full app, you might fetch the single reclamation, but for now we pass the ID to view
                    request.setAttribute("reclamationId", id);
                    request.setAttribute("commentaires", commentaireDAO.getCommentairesByReclamation(id));
                    request.getRequestDispatcher("ts/traiter.jsp").forward(request, response);
                    break;
                case "new":
                    request.getRequestDispatcher("employe/ajouterReclamation.jsp").forward(request, response);
                    break;
                default:
                    response.sendRedirect("LoginServlet");
                    break;
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("LoginServlet");
        }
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
        String action = request.getParameter("action");

        try {
            if ("create".equals(action)) {
                String titre = request.getParameter("titre");
                String description = request.getParameter("description");
                String priorite = request.getParameter("priorite");
                int categorieId = Integer.parseInt(request.getParameter("categorie_id"));
                
                Reclamation r = new Reclamation();
                r.setTitre(titre);
                r.setDescription(description);
                r.setPriorite(priorite);
                r.setEmploye(user);
                Categorie c = new Categorie();
                c.setId(categorieId);
                r.setCategorie(c);
                
                reclamationDAO.createReclamation(r);
                response.sendRedirect("ReclamationServlet?action=listEmploye");
            } else if ("updateStatut".equals(action)) {
                int reclamationId = Integer.parseInt(request.getParameter("reclamationId"));
                String statut = request.getParameter("statut");
                reclamationDAO.updateStatut(reclamationId, statut);
                response.sendRedirect("ReclamationServlet?action=listTS");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("ReclamationServlet");
        }
    }
}
