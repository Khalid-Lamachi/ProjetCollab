<%@page import="classes.*"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else {
		typeUser = "professeur";
	}
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	int idTache = Integer.parseInt(request.getParameter("idTache"));
	
	ProjetDAO projetDAO = new ProjetDAO();
	Tache T = projetDAO.getTacheById(idTache, idProjet);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%=path%>/Modifier l'état d'une tâche/modifier etat tache.css">
</head>
<body>
    <div class="conteneur">
        <h1>Modifier l'état de la tâche :<%=T.getNomTache()%></h1>
        <%
		    Integer lignesAjoutees = (Integer) request.getAttribute("nb_lignes");
		    if (lignesAjoutees != null) {
		    	if(lignesAjoutees != 0) {
		%>
	       <p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">L'état de la tâche est modifiée avec succès.</p>
		<%}else {%>
	    	<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de la modification l'état de la tâche!</p>
	    <%
				}
	    	}
	    %>
            <div class="infos">
        	<div class="detail">
                <span class="nom-detail">Nom de la tâche :</span>
                <span class="valeur-detail"><%= T.getNomTache() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Date Limite :</span>
                <span class="valeur-detail"><%= T.getDateFin() %></span>
            </div>
            <div class="detail">
                <span class="nom-detail">Description de la tâche :</span>
                <% if(T.getDescriptionTache().length() > 0) { %>
                	<span class="valeur-detail" style="text-align:right;"><%= T.getDescriptionTache() %></span>
                <%} else { %>
                	<span class="valeur-detail" style="text-align:right;">Pas de description!</span>
                <%} %>
            </div>
            <div class="detail">
                <span class="nom-detail">État de la tâche :</span>
                <span class="valeur-detail"><%= T.getEtat() %></span>
            </div>
        </div>
        <form action="<%=path%>/modifierEtatTache">
            <div class="groupe">
                <label>Nouvelle état de la tâche</label>
                <select name="NouvelleEtat">
                <%if(T.getEtat().equals("non commencé")) {%>
	                    <option value="en cours">En cours</option>
	                    <option value="terminée">Terminée</option>
	            <%} else if(T.getEtat().equals("en cours")) {%>
	            		<option value="non commencé" selected>Non commencé</option>
	                    <option value="terminée">Terminée</option>
	             <%} else if(T.getEtat().equals("terminée")) {%> 
	             		<option value="non commencé" selected>Non commencé</option>
	                    <option value="en cours">En cours</option>
	             <%} %>      
                </select>
                <input type="hidden" name="id_projet" value="<%=idProjet%>">
                <input type="hidden" name="id_tache" value="<%=idTache%>">
            </div>
            <div class="bouttons">
                <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%= idProjet%>" class="annuler">Retour</a>
                <button type="submit" class="envoyer">Valider</button>
            </div>
        </form>
    </div>
   
</body>
</html>