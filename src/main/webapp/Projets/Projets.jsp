<%@page import="java.util.List"%>
<%@page import="classes.*"%>
<%@page import="structures_DAO.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else if(P instanceof Professeur) {
		typeUser = "professeur";
	}else {
		typeUser = "admin";
	}
	EtudiantDao EDAO = new EtudiantDao();
	PersonneDAO PersDAO = new PersonneDAO();
	ProjetDAO projetDAO = new ProjetDAO();
	List<Projet> allProjets = PersDAO.allProjets(); 
	
	boolean estAdmin = typeUser.equals("admin");
	boolean estEtudiant = typeUser.equals("etudiant");
    boolean estProf = typeUser.equals("professeur");
%>
<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%= path %>/Projets/Projets.css">
</head>
<body>
<div class="conteneur">
<%
    Integer projetSupprime = (Integer) session.getAttribute("nb_projets_supprimes");
    if (projetSupprime != null) {
        if (projetSupprime != 0) { 
%>
    	<p style="color:green;text-align:center;font-weight:500;">Projet supprimé avec succès.</p>
<%
        }else {
%>
    	<p style="color:red;text-align:center;font-weight:500;">Erreur lors de la suppression du projet.</p>
<%
        }
        session.removeAttribute("nb_projets_supprimes");
    }
%>
<% if(estEtudiant) {%>
	<h1>Mes projets</h1>
	<div class="projets">
	<%for(Projet projet:allProjets) {  
		Personne chef = EDAO.getEtudiantById(projet.getIdChef());
		boolean estChef = chef.getId() == P.getId();
		if(chef != null && estChef) {
	%>
	<div class="Projet">
        <div class="en-tete">
            <div class="titre"><%= projet.getNomProjet()%></div>
            <a href="../Gerer Projet/Gerer projet.jsp?idProjet=<%=projet.getIdProjet()%>" class="btn" target="centre">Gérer mon projet</a>
        </div>
        <div class="infos">
        	<div class="detail">
                <span class="nom-detail">Filière :</span>
                <span class="valeur-detail"><%= projet.getFiliere() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Date Limite :</span>
                <span class="valeur-detail"><%= projet.getDateFin() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Nombre de Membres :</span>
                <span class="valeur-detail"><%=projetDAO.nombreMembres(projet.getIdProjet())%></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Chef du projet :</span>
                <% if( chef != null) { %>
                	<span class="valeur-detail"><%= chef.getNom() +" "+chef.getPrenom() %></span>
                <%}else{ %>
                	<span class="valeur-detail">Le chef de ce projet n'est plus dans notre plateforme!</span>
                <%} %>
            </div>
            <div class="detail">
                <span class="nom-detail">Description:</span>
                <% if(projet.getDescription().length() > 0) { %>
                	<span class="valeur-detail" style="text-align:right;"><%= projet.getDescription() %></span>
                <%} else { %>
                	<span class="valeur-detail">Pas de description!</span>
                <%} %>
            </div>
        </div>
    </div>
	<%
		}
	}
	%>
	</div>
	
	<h1>Autre projets</h1>
		<div class="projets">
	<%for(Projet projet:allProjets) {  
		Personne chef = EDAO.getEtudiantById(projet.getIdChef());
		boolean estChef = chef.getId() == P.getId();
		if(chef != null && !estChef) {
	%>
	<div class="Projet">
        <div class="en-tete">
            <div class="titre"><%= projet.getNomProjet()%></div>
            <a href="../Gerer Projet/Gerer projet.jsp?idProjet=<%= projet.getIdProjet()%>" class="btn" target="centre">Consulter le projet</a>
        </div>
        <div class="infos">
        	<div class="detail">
                <span class="nom-detail">Filière :</span>
                <span class="valeur-detail"><%= projet.getFiliere() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Date Limite :</span>
                <span class="valeur-detail"><%= projet.getDateFin() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Nombre de Membres :</span>
                <span class="valeur-detail"><%=projetDAO.nombreMembres(projet.getIdProjet())%></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Chef du projet :</span>
                <% if( chef != null) { %>
                	<span class="valeur-detail"><%= chef.getNom() +" "+chef.getPrenom() %></span>
                <%}else{ %>
                	<span class="valeur-detail">Le chef de ce projet n'est plus dans notre plateforme!</span>
                <%} %>
            </div>
            <div class="detail">
                <span class="nom-detail">Description:</span>
                <% if(projet.getDescription().length() > 0) { %>
                	<span class="valeur-detail" style="text-align:right;"><%= projet.getDescription() %></span>
                <%} else { %>
                	<span class="valeur-detail">Pas de description!</span>
                <%} %>
            </div>
        </div>
    </div>
	<%
		}
	}
	%>
	</div>
<%}else if(estProf || estAdmin) { %>
	<h1>Liste des projets</h1>
	<div class="projets">
	<%for(Projet projet:allProjets) {  
		Personne chef = EDAO.getEtudiantById(projet.getIdChef());
	%>
	<div class="Projet">
        <div class="en-tete">
            <div class="titre"><%= projet.getNomProjet()%></div>
            <%if(estProf) { %>
            <a href="../Gerer Projet/Gerer projet.jsp?idProjet=<%= projet.getIdProjet()%>" class="btn" target="centre">Consulter le projet</a>
            <%} else if(estAdmin) { %>
            <a href="../Gerer Projet/Gerer projet.jsp?idProjet=<%= projet.getIdProjet()%>" class="btn" target="centre">Gérer le projet</a>
            <%} %>
        </div>
        <div class="infos">
        	<div class="detail">
                <span class="nom-detail">Filière :</span>
                <span class="valeur-detail"><%= projet.getFiliere() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Date Limite :</span>
                <span class="valeur-detail"><%= projet.getDateFin() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Nombre de Membres :</span>
                <span class="valeur-detail"><%=projetDAO.nombreMembres(projet.getIdProjet())%></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Chef du projet :</span>
                <% if( chef != null) { %>
                	<span class="valeur-detail"><%= chef.getNom() +" "+chef.getPrenom() %></span>
                <%}else{ %>
                	<span class="valeur-detail">Le chef de ce projet n'est plus dans notre plateforme!</span>
                <%} %>
            </div>
            <div class="detail">
                <span class="nom-detail">Description:</span>
                <% if(projet.getDescription().length() > 0) { %>
                	<span class="valeur-detail" style="text-align:right;"><%= projet.getDescription() %></span>
                <%} else { %>
                	<span class="valeur-detail">Pas de description!</span>
                <%} %>
            </div>
        </div>
    </div>
	<%} %>
	</div>
<%} %>


</div>
</body>
</html>