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
	Personne user = null;
	
	EtudiantDao EDAO = new EtudiantDao();
	ProfesseurDao professeurDao = new ProfesseurDao();
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy");
	
	int idU = Integer.parseInt(request.getParameter("idUser"));
	String typeUser = request.getParameter("typeU");
	if(typeUser.equals("etudiant")) {
		user = EDAO.getEtudiantById(idU);
	}else if(typeUser.equals("professeur")){
		user = professeurDao.getProfesseurById(idU);
	}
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
    <link rel="stylesheet" href="<%=path%>/Gerer utilisateur/CSS_JS/Consulter user.css">
    <title>Projet collaboration</title>
</head>
<body>
    <div class="coverture-image"></div>
        
    <div class="profile-header">
        <div class="avatar"><img src="images/us.png"></div>
        <div class="user-info">
            <h1 class="user-name"><%=user.getNom() + " " + user.getPrenom()%></h1>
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
                    <div class="stat-valeur"><%=EDAO.nombreProjetsCrees(user.getId())%></div>
                    <div class="stat-label">Projets créés</div>
                </div>
                <div class="stat-card">
                    <div class="stat-valeur"><%=EDAO.nombreParticipations(user.getId())%></div>
                    <div class="stat-label">Participations</div>
                </div>
            <%} else if(estProf){ %>
            	<div class="stat-card">
                    <div class="stat-valeur"><%=professeurDao.NombreEvaluations(user.getId())%></div>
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
                    <td><%=user.getNom() + " " + user.getPrenom()%></td>
                </tr>
                <tr>
                    <th>Âge</th>
                    <td><%=Period.between(user.getDateNaissance(), LocalDate.now()).getYears()%></td>
                </tr>
                <tr>
	                <th>Email</th>
	                <td><%=user.getEmail()%></td>
                </tr>
                <tr>
	                <th>Login</th>
	                <td><%=user.getLogin()%></td>
                </tr>
                <% if(estEtudiant) {%>
	                <tr>
		                <th>Filière</th>
		                <td><%=((Etudiant) user).getFiliere()%></td>
	                </tr>
	            <%}else if(estProf){ %>
	            	<tr>
		                <th>Spécialité</th>
		                <td><%=((Professeur) user).getSpécialité()%></td>
	                </tr>
	            <%} %>
                <tr>
                    <th>Date de naissance</th>
                    <td><%=user.getDateNaissance().format(formatter)%></td>
                </tr>
            </table>
        </div>
    </div>
    <div class="actions">
        <%if(typeUser.equals("etudiant")) { %>
            <a href="<%=path%>/Gerer utilisateur/Gerer etudiants.jsp" class="retour">Retour</a>
        <%}else if(typeUser.equals("professeur")){ %>
       		<a href="<%=path%>/Gerer utilisateur/Gerer professeurs.jsp" class="retour">Retour</a>
        <%} %>
        <div class="bouttons">
                <a href="<%=path%>/GererUsersByAdmin?idPersonne=<%=user.getId()%>&typeUser=<%=typeUser%>&operateur=supprimer" 
                   class="boutton supprimer"
		           onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur?');" style="margin-right: 10px;">
		           Supprimer ce compte
		        </a>
                <a href="<%=path%>/Gerer utilisateur/Modifier user.jsp?typeU=<%=typeUser%>&idUser=<%=user.getId()%>" class="boutton modifier">Modifier les informations</a>
        </div>
    </div>
</body>
</html>