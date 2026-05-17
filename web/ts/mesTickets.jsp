<%@page import="model.Reclamation"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes Tickets - Technicien</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Tickets Assignés</h2>
        
        <div class="row mt-4">
            <%
                List<Reclamation> reclamations = (List<Reclamation>) request.getAttribute("reclamations");
                if (reclamations != null && !reclamations.isEmpty()) {
                    for (Reclamation r : reclamations) {
            %>
            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm border-<%= "CRITIQUE".equals(r.getPriorite()) ? "danger" : ("RESOLU".equals(r.getStatut()) || "FERME".equals(r.getStatut()) ? "success" : "primary") %>">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <span class="fw-bold">#<%= r.getId() %> <%= r.getCategorie() != null ? " - " + r.getCategorie().getLibelle() : "" %></span>
                        <span class="badge 
                            <%= "RESOLU".equals(r.getStatut()) ? "bg-success" : 
                               ("EN_COURS".equals(r.getStatut()) ? "bg-info text-dark" : 
                               ("FERME".equals(r.getStatut()) ? "bg-secondary" : "bg-warning text-dark")) %>">
                            <%= r.getStatut() %>
                        </span>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title"><%= r.getTitre() %></h5>
                        <p class="card-text text-muted small">Par: <%= r.getEmploye() != null ? r.getEmploye().getPrenom() + " " + r.getEmploye().getNom() : "Inconnu" %></p>
                        <p class="card-text text-truncate"><%= r.getDescription() %></p>
                    </div>
                    <div class="card-footer bg-transparent border-top-0 text-end">
                        <a href="${pageContext.request.contextPath}/ReclamationServlet?action=viewTS&id=<%= r.getId() %>" class="btn btn-outline-primary btn-sm">Traiter le ticket</a>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="col-12 text-center text-muted">
                <p>Aucun ticket ne vous a été assigné pour le moment.</p>
            </div>
            <% } %>
        </div>
    </div>

    <jsp:include page="../includes/footer.jsp" />
</body>
</html>
