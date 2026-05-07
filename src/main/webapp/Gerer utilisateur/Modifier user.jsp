<%@page import="structures_DAO.ProfesseurDao"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.*"%>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.LocalDate" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	Personne user = null;
	
	EtudiantDao EDAO = new EtudiantDao();
	ProfesseurDao profDAO = new ProfesseurDao();
	
	int idU = Integer.parseInt(request.getParameter("idUser"));
	String typeUser = request.getParameter("typeU");
	if(typeUser.equals("etudiant")) {
		user = EDAO.getEtudiantById(idU);
	}else if(typeUser.equals("professeur")){
		user = profDAO.getProfesseurById(idU);
	}
 
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Modifier mon compte</title>
	<%
		String path = request.getContextPath();
	%>
	<link rel="stylesheet" href="<%=path%>/Gerer utilisateur/CSS_JS/Modifier user.css">
</head>
<body>

<div class="container">
    <h1>Modifier mon Compte</h1>
    <%
	    Integer infosChangees = (Integer) session.getAttribute("infos_changées");
	    if (infosChangees != null) {
	        if (infosChangees > 0) {
	%>
	        <div style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Informations mises à jour avec succès.</div>
	<%} else {%>
	        <div style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Aucune modification détectée.</div>
	<%}
	     session.removeAttribute("infos_changées");
	  }
	%>
    <div class="separator"></div>
    <form action="<%=path%>/GererUsersByAdmin">
    	<input type="hidden" name="idPersonne" value="<%=user.getId()%>">
        <input type="hidden" name="typeUser" value="<%=typeUser%>">
        <input type="hidden" name="operateur" value="modifier">
        <div class="form-row">
            <div class="form-group">
                <label for="nom">Nom</label>
                <input type="text" id="nom" name="nom" value="<%=user.getNom()%>" required>
            </div>
            <div class="form-group">
                <label for="prenom">Prénom</label>
                <input type="text" id="prenom" name="prenom" value="<%=user.getPrenom()%>" required>
            </div>
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<%=user.getEmail()%>" required>
        </div>
        <div class="form-group">
            <label for="dateNaissance">Date de naissance</label>
            <input type="date" id="dateNaissance" name="dateNaissance" max="2007-12-31" value="<%=user.getDateNaissance()%>" required>
        </div>

        <div class="form-group">
        	<% if (typeUser.equals("etudiant")) { %>
	            <label>Filière</label>
	                <select id="filiere" name="filiere" required>
	                    <option value="Sciences de la Matière Physique (SMP)" <%=((Etudiant) user).getFiliere().equals("Sciences de la Matière Physique (SMP)") ? "selected" : ""%>>Sciences de la Matière Physique (SMP)</option>
						<option value="Sciences de la Matière Chimie (SMC)" <%= ((Etudiant) user).getFiliere().equals("Sciences de la Matière Chimie (SMC)") ? "selected" : "" %>>Sciences de la Matière Chimie (SMC)</option>
						<option value="Sciences Mathématiques et Informatique (SMI)" <%= ((Etudiant) user).getFiliere().equals("Sciences Mathématiques et Informatique (SMI)") ? "selected" : "" %>>Sciences Mathématiques et Informatique (SMI)</option>
						<option value="Sciences de la Vie (SV)" <%= ((Etudiant) user).getFiliere().equals("Sciences de la Vie (SV)") ? "selected" : "" %>>Sciences de la Vie (SV)</option>
						<option value="Sciences de la Terre et de l'Univers (STU)" <%= ((Etudiant) user).getFiliere().equals("Sciences de la Terre et de l'Univers (STU)") ? "selected" : "" %>>Sciences de la Terre et de l'Univers (STU)</option>
						<option value="Électronique, Électrotechnique, Automatique et Informatique Industrielle" <%= ((Etudiant) user).getFiliere().equals("Électronique, Électrotechnique, Automatique et Informatique Industrielle") ? "selected" : "" %>>Électronique, Électrotechnique, Automatique et Informatique Industrielle</option>
						<option value="Chimie Analytique, Contrôle de Qualité et Environnement" <%= ((Etudiant) user).getFiliere().equals("Chimie Analytique, Contrôle de Qualité et Environnement") ? "selected" : "" %>>Chimie Analytique, Contrôle de Qualité et Environnement</option>
						<option value="Pharmacologie et Développement des Molécules Bioactives" <%= ((Etudiant) user).getFiliere().equals("Pharmacologie et Développement des Molécules Bioactives") ? "selected" : "" %>>Pharmacologie et Développement des Molécules Bioactives</option>
						<option value="Sciences Biomédicales et Qualité (SBQ)" <%= ((Etudiant) user).getFiliere().equals("Sciences Biomédicales et Qualité (SBQ)") ? "selected" : "" %>>Sciences Biomédicales et Qualité (SBQ)</option>
						<option value="Applications Matériaux Avancés (MAA)" <%= ((Etudiant) user).getFiliere().equals("Applications Matériaux Avancés (MAA)") ? "selected" : "" %>>Applications Matériaux Avancés (MAA)</option>
						<option value="Sciences Mathématiques et Applications (SMA)" <%= ((Etudiant) user).getFiliere().equals("Sciences Mathématiques et Applications (SMA)") ? "selected" : "" %>>Sciences Mathématiques et Applications (SMA)</option>
						<option value="Sciences de la Vie (SVI)" <%= ((Etudiant) user).getFiliere().equals("Sciences de la Vie (SVI)") ? "selected" : "" %>>Sciences de la Vie (SVI)</option>
						<option value="Méthodes et Procédés d'Analyse (MPA)" <%= ((Etudiant) user).getFiliere().equals("Méthodes et Procédés d'Analyse (MPA)") ? "selected" : "" %>>Méthodes et Procédés d'Analyse (MPA)</option>
						<option value="Sciences et Technologies de Laboratoire, Biotechnologies" <%= ((Etudiant) user).getFiliere().equals("Sciences et Technologies de Laboratoire, Biotechnologies") ? "selected" : "" %>>Sciences et Technologies de Laboratoire, Biotechnologies</option>
						<option value="Gestion de l'Environnement et Développement Durable (GEDD)" <%= ((Etudiant) user).getFiliere().equals("Gestion de l'Environnement et Développement Durable (GEDD)") ? "selected" : "" %>>Gestion de l'Environnement et Développement Durable (GEDD)</option>
						<option value="Master géomatique Appliquée aux Géosciences et à l'Environnement (GAGE)" <%= ((Etudiant) user).getFiliere().equals("Master géomatique Appliquée aux Géosciences et à l'Environnement (GAGE)") ? "selected" : "" %>>Master géomatique Appliquée aux Géosciences et à l'Environnement (GAGE)</option>
						<option value="Autre" <%= ((Etudiant) user).getFiliere().equals("Autre") ? "selected" : "" %>>Autre</option>
	                </select>
            <% } else { %>
            <label>Spécialité</label>
                 <input type="text" id="specialite" name="specialite" value="<%=((Professeur) user).getSpécialité()%>">
            <% } %>
        </div>
        <div class="button-group">
        <%if(typeUser.equals("etudiant")) { %>
            <a href="<%=path%>/Gerer utilisateur/Gerer etudiants.jsp" class="Annuler">Retour</a>
        <%}else if(typeUser.equals("professeur")){ %>
       		<a href="<%=path%>/Gerer utilisateur/Gerer professeurs.jsp" class="Annuler">Retour</a>
        <%} %>
            <button type="submit" class="btn-submit">Enregistrer les modifications</button>
        </div>
    </form>
</div>

</body>
</html>