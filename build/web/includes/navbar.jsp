<%@page import="model.Personne"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Personne loggedUser = (Personne) session.getAttribute("user");
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Support Informatique</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav me-auto">
        <% if (loggedUser != null) { %>
            <% if ("EMPLOYE".equals(loggedUser.getTypePersonne())) { %>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/ReclamationServlet?action=listEmploye">Mes Réclamations</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/ReclamationServlet?action=new">Nouvelle Réclamation</a></li>
            <% } else if ("DSI".equals(loggedUser.getTypePersonne())) { %>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/ReclamationServlet?action=listDSI">Toutes les Réclamations</a></li>
            <% } else if ("TS".equals(loggedUser.getTypePersonne())) { %>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/ReclamationServlet?action=listTS">Mes Tickets</a></li>
            <% } %>
        <% } %>
      </ul>
      <ul class="navbar-nav">
        <% if (loggedUser != null) { %>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                  <%= loggedUser.getPrenom() %> <%= loggedUser.getNom() %> (<%= loggedUser.getTypePersonne() %>)
                </a>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/LogoutServlet">Déconnexion</a></li>
                </ul>
            </li>
        <% } %>
      </ul>
    </div>
  </div>
</nav>
