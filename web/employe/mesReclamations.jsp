<%@page import="model.Reclamation"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes Réclamations - Employé</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Mes Réclamations</h2>
        <a href="${pageContext.request.contextPath}/ReclamationServlet?action=new" class="btn btn-success mb-3">Ajouter une réclamation</a>
        
        <table class="table table-striped table-hover mt-3">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Titre</th>
                    <th>Catégorie</th>
                    <th>Date Création</th>
                    <th>Priorité</th>
                    <th>Statut</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Reclamation> reclamations = (List<Reclamation>) request.getAttribute("reclamations");
                    if (reclamations != null && !reclamations.isEmpty()) {
                        for (Reclamation r : reclamations) {
                %>
                <tr>
                    <td><%= r.getId() %></td>
                    <td><%= r.getTitre() %></td>
                    <td><%= r.getCategorie() != null ? r.getCategorie().getLibelle() : "N/A" %></td>
                    <td><%= r.getDateCreation() %></td>
                    <td>
                        <span class="badge 
                            <%= "CRITIQUE".equals(r.getPriorite()) ? "bg-danger" : 
                               ("HAUTE".equals(r.getPriorite()) ? "bg-warning text-dark" : 
                               ("MOYENNE".equals(r.getPriorite()) ? "bg-primary" : "bg-secondary")) %>">
                            <%= r.getPriorite() %>
                        </span>
                    </td>
                    <td>
                        <span class="badge 
                            <%= "RESOLU".equals(r.getStatut()) ? "bg-success" : 
                               ("EN_COURS".equals(r.getStatut()) ? "bg-info text-dark" : 
                               ("FERME".equals(r.getStatut()) ? "bg-secondary" : "bg-warning text-dark")) %>">
                            <%= r.getStatut() %>
                        </span>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" class="text-center">Aucune réclamation trouvée.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <jsp:include page="../includes/footer.jsp" />
</body>
</html>
