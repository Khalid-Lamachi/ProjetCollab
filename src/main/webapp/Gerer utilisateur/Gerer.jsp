<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="structures_DAO.ProfesseurDao"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession(); 
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	ProfesseurDao ProfDAO = new ProfesseurDao();
	EtudiantDao EDAO = new EtudiantDao();
	
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de la plateforme</title>
    <%
    	String path = request.getContextPath();
    %>
    <link rel="stylesheet" href="<%=path%>/Gerer utilisateur/CSS_JS/Gerer.css">
</head>
<body>
    <div class="conteneur">
        <div class="entete">
            <h1>Gestion des utilisateurs</h1>
            <p>Panneau d'administration - Choisissez un type d'utilisateur à gérer</p>
        </div>

        <div class="cartes-utilisateur">
            <a href="<%=path%>/Gerer utilisateur/Gerer etudiants.jsp" class="carte">
                <img src="images/etudiants.png" width="150" height="150" alt="Étudiants">
                <h3 class="titre-carte">Étudiants</h3>
                <p class="description-carte">
                    Consulter, modifier ou supprimer des comptes étudiants. Gérer les <br> inscriptions et les profils.
                </p>
            </a>

            <a href="<%=path%>/Gerer utilisateur/Gerer professeurs.jsp" class="carte">
                <img src="images/professeur.png" width="150" height="150" alt="Professeurs">
                <h3 class="titre-carte">Professeurs</h3>
                <p class="description-carte">
                    Consulter, modifier ou supprimer des comptes professeurs. Gérer les <br> comptes des professeurs.
                </p>
            </a>
        </div>

        <div class="statistiques">
            <div class="bloc-stats">
                <span class="nombre" id="nbEtudiants"><%=EDAO.nombreEtudiants()%></span>
                <span class="libelle">Étudiants</span>
            </div>
            <div class="bloc-stats">
                <span class="nombre" id="nbProfesseurs"><%=ProfDAO.nombreProfesseurs()%></span>
                <span class="libelle">Professeurs</span>
            </div>
            <div class="bloc-stats">
                <span class="nombre" id="nbTotal"><%=EDAO.nombreEtudiants() + ProfDAO.nombreProfesseurs()%></span>
                <span class="libelle">Total des utilisateurs</span>
            </div>
        </div>
    </div>
</body>
</html>
