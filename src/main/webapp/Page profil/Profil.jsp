<%@page import="structures_DAO.ProfesseurDao"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.Period"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	EtudiantDao EDAO = new EtudiantDao();
	ProfesseurDao professeurDao = new ProfesseurDao();
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy");
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else if(P instanceof Professeur){
		typeUser = "professeur";
	}else{
		typeUser = "admin";
	}
	
	boolean estAdmin = typeUser.equals("admin");
	boolean estEtudiant = typeUser.equals("etudiant");
    boolean estProf = typeUser.equals("professeur");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%=path%>/Page profil/profil.css">
    <title>Projet collaboration</title>
</head>
<body>
    <div class="coverture-image"></div>
        
    <div class="profile-header">
        <div class="avatar"><img src="images/us.png"></div>
        <div class="user-info">
            <h1 class="user-name"><%=P.getNom() + " " + P.getPrenom()%></h1>
            <span class="user-status"><%=typeUser%></span>
        </div>
    </div>
<%
	Integer suppComp = (Integer) ses.getAttribute("supp_compte");
    if (suppComp != null) {
			if(suppComp == 0){%>
	    		<p style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Erreur lors du suppression du compte!</p>
<%	}
	  	session.removeAttribute("supp_compte");
	}
%>
    <div class="contenu-profil">
            <div class="tabs">
                <div class="tab active">Informations générales</div>
            </div>

            <div class="stats">
            <% if(estEtudiant) {%>
                <div class="stat-card">
                    <div class="stat-valeur"><%=EDAO.nombreProjetsCrees(P.getId())%></div>
                    <div class="stat-label">Projets créés</div>
                </div>
                <div class="stat-card">
                    <div class="stat-valeur"><%=EDAO.nombreParticipations(P.getId())%></div>
                    <div class="stat-label">Participations</div>
                </div>
            <%} else if(estProf){ %>
            	<div class="stat-card">
                    <div class="stat-valeur"><%=professeurDao.NombreEvaluations(P.getId())%></div>
                    <div class="stat-label">Évaluations de projets</div>
                </div>
                <div class="stat-card">
                    <div class="stat-valeur">23</div>
                    <div class="stat-label">Feedbacks soumis</div>
                </div>
            <%} %>
            </div>
    </div>

    <div class="infos">
        <div class="info-header">
            <div class="titre-info">
                <div class="info-icon">i</div>
                Informations personnelles
            </div>
        </div>
        <div class="info-body">
            <table class="profile-table">
                <tr>
                    <th>Nom complet</th>
                    <td><%=P.getNom() + " " + P.getPrenom()%></td>
                </tr>
                <tr>
                    <th>Âge</th>
                    <td><%=Period.between(P.getDateNaissance(), LocalDate.now()).getYears()%></td>
                </tr>
                <tr>
	                <th>Email</th>
	                <td><%=P.getEmail()%></td>
                </tr>
                <tr>
	                <th>Login</th>
	                <td><%=P.getLogin()%></td>
                </tr>
                <% if(estEtudiant) {%>
	                <tr>
		                <th>Filière</th>
		                <td><%=((Etudiant) P).getFiliere()%></td>
	                </tr>
	            <%}else if(estProf){ %>
	            	<tr>
		                <th>Spécialité</th>
		                <td><%=((Professeur) P).getSpécialité()%></td>
	                </tr>
	            <%} %>
                <tr>
                    <th>Date de naissance</th>
                    <td><%=P.getDateNaissance().format(formatter)%></td>
                </tr>
            </table>
        </div>
    </div>
    <div class="actions">
        <a href="<%=path%>/Accueil/contenu.jsp" class="retour" target="centre">Retour</a>
        <% if(!estAdmin) {%>
        <div class="bouttons">
                <a href="<%=path%>/SupprimerCompte?idPersonne=<%=P.getId()%>&typeUser=<%=typeUser%>" class="boutton supprimer"
		           onclick="return confirm('Êtes-vous sûr de vouloir supprimer votre compte ?');" style="margin-right: 10px;">
		           Supprimer Mon compte
		        </a>
                <a href="<%=path%>/Modifier Profile/ModifierP.jsp" class="boutton modifier">Modifier le profil</a>
        </div>
        <%} %>
    </div>
</body>
</html>