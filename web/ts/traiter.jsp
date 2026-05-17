<%@page import="model.Commentaire"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Traiter Réclamation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <% Integer reclamationId = (Integer) request.getAttribute("reclamationId"); %>
        
        <div class="row">
            <div class="col-md-8">
                <div class="card mb-4 shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">Ticket #<%= reclamationId %> - Action</h5>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/ReclamationServlet?action=updateStatut" method="POST">
                            <input type="hidden" name="reclamationId" value="<%= reclamationId %>">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Modifier le statut du ticket :</label>
                                <select name="statut" class="form-select w-50">
                                    <option value="EN_COURS">En Cours</option>
                                    <option value="RESOLU">Résolu</option>
                                    <option value="FERME">Fermé (Impossible à rouvrir)</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-warning">Mettre à jour le statut</button>
                            <a href="${pageContext.request.contextPath}/ReclamationServlet?action=listTS" class="btn btn-secondary ms-2">Retour</a>
                        </form>
                    </div>
                </div>

                <div class="card shadow-sm">
                    <div class="card-header bg-light">
                        <h5 class="mb-0">Historique et Commentaires</h5>
                    </div>
                    <div class="card-body">
                        <%
                            List<Commentaire> commentaires = (List<Commentaire>) request.getAttribute("commentaires");
                            if (commentaires != null && !commentaires.isEmpty()) {
                                for (Commentaire c : commentaires) {
                                    boolean isTS = "TS".equals(c.getPersonne().getTypePersonne());
                        %>
                        <div class="mb-3 p-3 rounded <%= isTS ? "bg-light border border-primary" : "bg-white border" %>">
                            <div class="d-flex justify-content-between mb-2">
                                <strong><%= c.getPersonne().getPrenom() %> <%= c.getPersonne().getNom() %> 
                                    <span class="badge <%= isTS ? "bg-primary" : "bg-secondary" %>"><%= c.getPersonne().getTypePersonne() %></span>
                                </strong>
                                <small class="text-muted"><%= c.getDateCommentaire() %></small>
                            </div>
                            <p class="mb-0"><%= c.getContenu() %></p>
                        </div>
                        <%
                                }
                            } else {
                        %>
                        <p class="text-muted fst-italic">Aucun commentaire pour le moment.</p>
                        <% } %>
                    </div>
                    <div class="card-footer">
                        <form action="${pageContext.request.contextPath}/CommentaireServlet" method="POST">
                            <input type="hidden" name="reclamationId" value="<%= reclamationId %>">
                            <div class="input-group">
                                <textarea name="contenu" class="form-control" placeholder="Ajouter une note de suivi ou une solution..." required></textarea>
                                <button class="btn btn-primary" type="submit">Envoyer</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="../includes/footer.jsp" />
</body>
</html>
