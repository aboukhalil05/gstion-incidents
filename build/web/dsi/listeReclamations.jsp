<%@page import="model.Reclamation"%>
<%@page import="model.Personne"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Toutes les Réclamations - DSI</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Gestion des Incidents</h2>
        <p class="text-muted">Vue d'ensemble de toutes les réclamations et affectation aux techniciens.</p>
        
        <table class="table table-bordered table-hover mt-3">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Titre</th>
                    <th>Employé</th>
                    <th>Date Création</th>
                    <th>Priorité</th>
                    <th>Statut</th>
                    <th>Technicien Affecté</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Reclamation> reclamations = (List<Reclamation>) request.getAttribute("reclamations");
                    List<Personne> techniciens = (List<Personne>) request.getAttribute("techniciens");
                    if (reclamations != null && !reclamations.isEmpty()) {
                        for (Reclamation r : reclamations) {
                %>
                <tr>
                    <td><%= r.getId() %></td>
                    <td><%= r.getTitre() %></td>
                    <td><%= r.getEmploye() != null ? r.getEmploye().getPrenom() + " " + r.getEmploye().getNom() : "" %></td>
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
                    <td>
                        <% if ("EN_ATTENTE".equals(r.getStatut())) { %>
                            <span class="text-danger fst-italic">Non affecté</span>
                        <% } else { %>
                            <!-- Afficher ID Technicien ou nom (pourrait être enrichi dans le DAO) -->
                            Affecté (TS ID: <%= r.getTs() != null ? r.getTs().getId() : "N/A" %>)
                        <% } %>
                    </td>
                    <td>
                        <% if ("EN_ATTENTE".equals(r.getStatut())) { %>
                            <button type="button" class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#affectModal<%= r.getId() %>">
                                Affecter TS
                            </button>
                            
                            <!-- Modal -->
                            <div class="modal fade" id="affectModal<%= r.getId() %>" tabindex="-1">
                              <div class="modal-dialog">
                                <div class="modal-content">
                                  <div class="modal-header">
                                    <h5 class="modal-title">Affecter un Technicien (Ticket #<%= r.getId() %>)</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                  </div>
                                  <form action="${pageContext.request.contextPath}/AffectationServlet" method="POST">
                                      <div class="modal-body">
                                        <input type="hidden" name="reclamationId" value="<%= r.getId() %>">
                                        <div class="mb-3">
                                            <label class="form-label">Choisir le technicien :</label>
                                            <select name="tsId" class="form-select" required>
                                                <% if (techniciens != null) { 
                                                    for (Personne ts : techniciens) { %>
                                                        <option value="<%= ts.getId() %>"><%= ts.getPrenom() %> <%= ts.getNom() %> (<%= ts.getSpecialite() != null ? ts.getSpecialite().getLibelle() : "Général" %>)</option>
                                                <%  } } %>
                                            </select>
                                        </div>
                                      </div>
                                      <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                                        <button type="submit" class="btn btn-primary">Confirmer Affectation</button>
                                      </div>
                                  </form>
                                </div>
                              </div>
                            </div>
                        <% } else { %>
                            <button class="btn btn-sm btn-secondary" disabled>Déjà affecté</button>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="8" class="text-center">Aucune réclamation trouvée.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <jsp:include page="../includes/footer.jsp" />
</body>
</html>
