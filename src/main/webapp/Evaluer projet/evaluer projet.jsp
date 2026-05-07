<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="classes.*"%>
<%@page import="structures_DAO.*"%>
<%@page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy");
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	ProfesseurDao ProfDAO = new ProfesseurDao();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
	
	Etudiant chef = EDAO.getEtudiantById(projet.getIdChef());	
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Évaluer un projet</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%=path%>/Evaluer projet/evaluer projet.css">
</head>
<body>
<div class="conteneur">
    <h1>Évaluation de Projet</h1>
    <div class="projet-info">
            <div class="projet-titre">Projet : <Strong><%=projet.getNomProjet()%></Strong></div>
            <div class="projet-details">
                <div class="projet-detail">
                    <div class="projet-label">Étudiant(e)</div>
                    <div class="projet-valeur"><%=chef.getNom() + " " + chef.getPrenom()%></div>
                </div>
                <div class="projet-detail">
                    <div class="projet-label">Date limite</div>
                    <div class="projet-valeur"><%=projet.getDateFin().format(formatter)%></div>
                </div>
                <div class="projet-detail">
                    <div class="projet-label">Professeur</div>
                    <div class="projet-valeur">Dr. <%=P.getNom() + " " + P.getPrenom()%></div>
                </div>
            </div>
    </div>

    <div class="total-notes">
        <span class="total-notes-label">Note finale:</span>
        <%if(projetDAO.CalculerMoyen(idProjet) == null) {%>
        	<span class="total-notes-value" id="final-score">--</span>
        <%} else{%>
        	<span class="total-notes-value" id="final-score">
        		<%=String.format("%.2f", projetDAO.CalculerMoyen(idProjet))%>
        	</span>
        <%} %>
        
        <span class="total-notes-label">/ 20</span>
    </div>

    <div class="bareme-section">
    <div class="bareme-titre">Barème des notes</div>
    <table class="bareme-table">
        <thead>
            <tr>
                <th>Note</th>
                <th>Mention</th>
                <th>Appréciation</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>16-20</td>
                <td>Très bien</td>
                <td>Excellent travail</td>
            </tr>
            <tr>
                <td>14-15.99</td>
                <td>Bien</td>
                <td>Bon travail</td>
            </tr>
            <tr>
                <td>12-13.99</td>
                <td>Assez bien</td>
                <td>Travail satisfaisant</td>
            </tr>
            <tr>
                <td>10-11.99</td>
                <td>Passable</td>
                <td>Travail acceptable</td>
            </tr>
            <tr>
                <td>0-9.99</td>
                <td>Insuffisant</td>
                <td>Travail à améliorer</td>
            </tr>
        </tbody>
    </table>
    </div>

    <form action="<%=path%>/EvaluerProjet">
        <div class="formG">
            <label>Donner votre évaluation (sur 20)</label>
            <input type="hidden" name="idProf" value="<%=P.getId()%>">
            <input type="hidden" name="idProjet" value="<%=idProjet%>">
           <input type="number"  name="noteProjet" placeholder="Donner la note du projet" min="0" max="20" step="0.01" required>
        </div>
        <div class="button-group">
            <a href="<%=path %>/Gerer Projet/Gerer projet.jsp?idProjet=<%= idProjet%>" class="Annuler">Annuler</a>
            <button type="submit" class="Envoyer">Évaluer</button>
        </div>
    </form>
</div>
</body>
</html>
