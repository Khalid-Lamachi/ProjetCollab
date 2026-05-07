<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.Projet"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@page import="structures_DAO.TacheDAO"%>
<%@page import="classes.Tache"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	Projet projet = projetDAO.getProjetById(idProjet);

%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Projet collaboration</title>
  <%
  		String path = request.getContextPath();
  %>
  <link rel="stylesheet" href="taches deposees.css">
</head>
<body>
  <div class="contenu">
  
    <h1 class="titre-page">Tâches déposées</h1>
<%for(Tache t : projet.getTaches()) {
	t.setChemins(TacheDAO.recupererchemins(t.getIdTache()));
	if(t.getChemins() != null && t.getChemins().size() > 0){
		for(String c : t.getChemins()){
			Personne membre = null;
			if(t.getIdMembre() != -1){
				membre = EDAO.getEtudiantById(t.getIdMembre());
			}
%>
		    <div class="tâche">
		      <h2 class="titre-tâche"><%=t.getNomTache()%></h2>
		      <%if(t.getDescriptionTache() != null && !t.getDescriptionTache().isEmpty()) {%>
		      	<p class="description"><%=t.getDescriptionTache()%></p>
		      <%}else{ %>
		      	<p class="description">Cette tâche n'a pas de description!</p>
		      <%} %>
		      <%if(membre != null) {%>
		      	<p class="auteur">Assigné à : <strong><%=membre.getPrenom() + " " + membre.getNom()%></strong></p>
		      <%}else{ %>
		      	<p class="auteur">Cette tâche n'est pas encore assignée!</strong></p>
		      <%} %>
		      <a href="<%=path%>/<%=c%>" class="bouton-telecharger" download>Télécharger le fichier</a>
		    </div>
<%		}%>
<%-- 	}else{%>
	<p style="text-align: center;padding: 60px 20px;color: #888;font-size: 1.1rem;margin-bottom: 10px;">
		Accune tâche n'est déposée pour le moment</p> --%>
<%}
}%>	
	<div class="conteneur-retour">
        <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=idProjet%>" class="btn-retour"> Retour au projet</a>
    </div>
	
  </div>
</body>
</html>
