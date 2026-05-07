<%@page import="classes.Tache"%>
<%@page import="structures_DAO.TacheDAO"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	int idTache = Integer.parseInt(request.getParameter("idTache"));
	Tache tache = TacheDAO.getTacheById(idTache);
	
	ProjetDAO projetDAO = new ProjetDAO();

%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Déposer une tâche</title>
  <%
  	String path = request.getContextPath();
  %>
  <link rel="stylesheet" href="<%=path%>/Deposer Tache/deposer tache.css">
</head>
<body>
  <div class="conteneur">
    <h1>Déposer la tâche: <%=tache.getNomTache()%></h1>
    <%
	    Integer nbLignes = (Integer) ses.getAttribute("nb_lignes");
	    if (nbLignes != null) {
	        if (nbLignes > 0) {
	%>
	            <div style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Tâche ajoutée avec succès !</div>
	<%
	        } else {
	%>
	            <div style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Aucune tâche n'a été déposée.</div>
	<%
	        }
	        ses.removeAttribute("nb_lignes");
	    }
	%>
    <form action="<%=path%>/DeposerTache" method="post" enctype="multipart/form-data" id="depoTache">
	  <div class="depos">
		<label>Déposer la tâche: </label>
		<div class="formats">
            <strong>Formats acceptés:</strong> PDF (.pdf), Images (.jpg, .jpeg, .png) - Taille max: 10MB
        </div>
		<div class="doc">
		<p><strong>Choisir ou glisser un fichier</strong></p><br>
			<input type="hidden" name="idMembre" value="<%=tache.getIdMembre()%>">
			<input type="hidden" name="idProjet" value="<%=idProjet%>">
			<input type="hidden" name="idTache" value="<%=idTache%>">
			
			<input type="file" id="fileTache" name="fileTache" accept=".pdf, .png, .jpg, .jpeg">
		</div>
	  </div>
	  
	  <div class="bouttons">
		<a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=idProjet%>" class="annuler">Annuler</a>
		<button type="submit" class="deposer">Déposer</button>
	  </div>
    </form>
  </div>
</body>
</html>