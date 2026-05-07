<%@page import="structures_DAO.*"%>
<%@page import="java.util.List"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	ProjetDAO projetDAO = new ProjetDAO();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <%
    	String path = request.getContextPath();
    %>
    <link rel="stylesheet" href="<%=path%>/Assigner une tache/Assigner tache.css">
</head>
<body>
    <div class="conteneur">
    <h1>Assigner une tâche à un membre du projet</h1>
    <%
	Integer nbAssign = (Integer) ses.getAttribute("assignation");
    if (nbAssign != null) {
			if(nbAssign != 0){%>
	    		<p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Tâche assignée avec succès.</p>
	<%		}else {%>
				<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'assignation de la tâche!</p>
	<%		}
	  	session.removeAttribute("assignation");
	}
	%>
        <div class="liste-taches-membres">
            <form action="<%=path%>/AssignerTache" method="post">
            <input type="hidden" name="id_projet" value = "<%=idProjet%>">
                <p><strong>Choisir une tâche :</strong></p>
                <%long n = projet.getTaches().stream()
                			.filter(tache -> tache.getIdMembre() == -1 && "en cours".equals(tache.getEtat())).count();
                if(n == 0) {%>
                	<span style="font-style: italic;text-align: center;color: grey;font-size: 0.9rem;margin-left: 40%;">
                		Pas de tâches disponibles pour le moment!
                	</span>
                <%}else{
	                for(Tache T : projet.getTaches()) {
	                	if(T.getEtat().equals("en cours") && T.getIdMembre() == -1) {
	            %>
	                	<label><input type="radio" name="tache_assignée" value="<%=T.getIdTache()%>" required><%=T.getNomTache()%></label><br>
	            <%
	                	}
	                } 
                }
                %>
                
                <p><strong>Assigner à :</strong></p>
                <%if(projetDAO.getAllMembres(idProjet).size() == 0) {%>
                	<span style="font-style: italic;text-align: center;color: grey;font-size: 0.9rem;margin-left: 42%;">
                		Pas de membres dans ce projet!
                	</span>
                <%}else{
                	for(Personne personne : projetDAO.getAllMembres(idProjet)) {%>
                	<label><input type="radio" name="membre_assignée" value="<%=personne.getId()%>" required>
                			<%=personne.getNom() + " " + personne.getPrenom()%></label><br>
				<%
                	}
                } %>
                <div class="bouttons">
                    <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=idProjet%>" class="annuler">Retour</a>
                    <button type="submit" class="envoyer">Assigner la tâche</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>