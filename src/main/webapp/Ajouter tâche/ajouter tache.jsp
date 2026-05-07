<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
%>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%= path %>/Ajouter tâche/ajouter tache.css">
</head>
<body>
<div class="conteneur">
    <form action="<%= path %>/AjouterTache" method="post" id="ajouterTache">
        <h1>Ajouter tâche</h1>
        <%
	    Integer lignesAjoutees = (Integer) request.getAttribute("nb_lignes");
	    if (lignesAjoutees != null) {
	    	if(lignesAjoutees != 0) {
		%>
	       <p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Tâche ajoutée avec succès.</p>
		<%}else {%>
	    	<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'ajout de la tâche!</p>
	    <%
			}
	    }
	    %>
        <div class="groupe">
            <label>Nom de la tâche</label>
            <input type="text" name="nomTache" id="nomTache" placeholder="Nom" required>
        </div>
        <div class="groupe">
            <label>Date limite</label>
            <input type="date" name="dateFin" id="dateFin" min="" required>
        </div>
        <div class="groupe">
            <label>Description<span> (facultatif, ne dépassez pas 500 caractères)</span></label>
            <textarea name="description" id="description" oninput="autotext(this)" placeholder="Décrivez votre tâche..."  maxlength="500"></textarea>
            <p id="compteur">0 caractères</p>
        </div>
        <div class="groupe">
            <label>État de la tâche</label>
            <select name="etatTache">
                <option value="non commencé" selected>Non commencé</option>
                <option value="en cours">En cours</option>
                <option value="terminée">Terminée</option>
            </select>
        </div>
        <input type="hidden" name="id_projet" value="<%=idProjet%>">
        <div class="bouttons">
            <a href="<%=path %>/Gerer Projet/Gerer projet.jsp?idProjet=<%= idProjet%>" class="annuler">Retour</a>
            <button type="submit" class="envoyer">Créer tâche</button>
        </div>
    </form>
</div>
    <script src="<%=path%>/Ajouter tâche/ajouter tache.js"></script>    
</body>
</html>