<%@page import="classes.Personne"%>
<%@page import="classes.Professeur"%>
<%@page import="classes.Etudiant"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	if(ses.getAttribute("userConnecté") == null){
		response.sendRedirect(request.getContextPath()+"/Authentification.jsp");
		return;
	}
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	String op = request.getParameter("op");
	if(op != null && op.equals("deconnexion"))
	{
		    ses.invalidate();
		    response.sendRedirect("../Authentification.jsp");
	}
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else if(P instanceof Professeur) {
		typeUser = "professeur";
	}else {
		typeUser = "admin";
	}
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
    <link rel="stylesheet" href="<%= path %>/Accueil/styleAccueil.css">
</head>
<body>
<div class="cacher" id="cacher"></div>
<div class="conteneur">
    <aside class="gauche fermer" id="gauche">
        <div class="logo">
            <h1>Projet<span>Collab</span></h1>
        </div>
        <div class="menu-dynamique">
            <ul>
                <li><a href="../Projets/Projets.jsp" target="centre">Liste des projets</a></li>
                <%if(typeUser.equals("etudiant")) {%>
                	<li><a href="../Creer projet/ajouter projet.jsp" target="centre">Créer un projet</a></li>
                	<li><a href="../Invitations/invitations.jsp" target="centre">Invitations reçus</a></li>
                	<li><a href="<%=path%>/Demander Participer/Demander Participer.jsp" target="centre">Rejoindre un projet</a></li>
                <%}	else if(typeUser.equals("admin")) {%>
                	<li><a href="<%=path%>/Gerer utilisateur/Gerer.jsp" target="centre">Gestion des utilisateurs</a></li>
                	<li><a href="<%=path%>/Gestion des projets/Gerer les projets.jsp" target="centre">Gestion des projets</a></li>
                <%} %>
                
            </ul>
        </div>
        <div class="deconnecter">
            <a href="?op=deconnexion">Se déconnecter</a>
        </div>
    </aside>

    <div class="interieur">
        <header>
                                                        <!-- Partie Gauche de la barre en haut -->
            <div class="partie-gauche">
               <button class="btn-menu" id="btn-menu" title="menu">
                   <span></span>
                   <span></span>
                   <span></span>
               </button>
               
               <div class="barre-recherche">
                    <form action="<%= path %>/RechercherProjet" target="centre">
                       <input type="text" name="valeur-recherche" id="valeur-recherche" placeholder="Rechercher un projet">
                       <input type="hidden" name="TypeUtilisateur" id="TypeUtilisateur" value="<%= typeUser %>">
                       <button class="Rechercher" type="submit" title="Rechercher" value="rechercher_projet" name="rechercher_projet">
                           <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                               <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
                       </button>
                    </form>
               </div>
            </div>
                                                        <!-- Partie droite de la barre en haut -->
            <div class="partie-droite">
                <nav>
                    <ul>
                        <li><a href="contenu.jsp" class="active" target="centre">Accueil</a></li>
                        <li><a href="contenu.jsp#a-propos" target="centre">À propos</a></li>
                        <li><a href="contenu.jsp#contact" target="centre">Contact</a></li>
                        <li><a href="contenu.jsp#aide" target="centre">Aide</a></li>
                    </ul>
                </nav>
                <div class="partie-profile">
                    <div class="photo-profil">
                        <img src="images/us.png" alt="photo du profil">
                    </div>
                    <span class="nom-utilisateur"><a href="../Page profil/Profil.jsp" target="centre"><%=P.getPrenom()%> <%=P.getNom()%></a></span>
                </div>
             </div>
        </header>    
    <div class="contenu-principal">                                            
        <iframe src="contenu.jsp" id="source_Iframe" class="central"  scrolling="auto" frameborder="0" name="centre"> </iframe>
    </div>
    
    </div>
    
</div> 
<script src="Accueil.js"></script>   
</body>
</html>