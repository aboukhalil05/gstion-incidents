<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter une Réclamation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">Déclarer un Incident</h4>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/ReclamationServlet?action=create" method="POST">
                            <div class="mb-3">
                                <label class="form-label">Titre de la réclamation</label>
                                <input type="text" name="titre" class="form-control" required placeholder="Ex: Problème connexion internet">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Description détaillée</label>
                                <textarea name="description" class="form-control" rows="5" required placeholder="Expliquez le problème en détail..."></textarea>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Catégorie</label>
                                    <select name="categorie_id" class="form-select" required>
                                        <option value="">Choisir une catégorie...</option>
                                        <option value="1">Matériel</option>
                                        <option value="2">Logiciel</option>
                                        <option value="3">Réseau</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Priorité</label>
                                    <select name="priorite" class="form-select" required>
                                        <option value="FAIBLE">Faible</option>
                                        <option value="MOYENNE" selected>Moyenne</option>
                                        <option value="HAUTE">Haute</option>
                                        <option value="CRITIQUE">Critique</option>
                                    </select>
                                </div>
                            </div>
                            <div class="text-end">
                                <a href="${pageContext.request.contextPath}/ReclamationServlet?action=listEmploye" class="btn btn-secondary">Annuler</a>
                                <button type="submit" class="btn btn-primary">Soumettre</button>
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
