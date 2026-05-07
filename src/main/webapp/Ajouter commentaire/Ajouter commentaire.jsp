<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="structures_DAO.*"%>
<%@page import="java.util.List"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy HH:mm", Locale.FRENCH);
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else {
		typeUser = "professeur";
	}
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	ProfesseurDao ProfDAO = new ProfesseurDao();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
	
	List<Commentaire> allComments = CommentaireDAO.allComments(idProjet);
 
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
    <link rel="stylesheet" href="<%=path%>/Ajouter commentaire/Ajouter commentaire.css">
</head>
<body>
<div class="conteneur">
    <div class="entete">
        <h1>Ajouter un commentaire</h1>
    <%
	Integer nbCom = (Integer) ses.getAttribute("commentaire_ajouté");
    if (nbCom != null) {
			if(nbCom != 0){%>
	    		<p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Commentaire ajouté avec succès.</p>
	<%		}else {%>
				<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'ajout du commentaire!</p>
	<%		}
	  	session.removeAttribute("commentaire_ajouté");
	}
	%>
    </div>
    <div class="contenu">
        <div class="partie-ajouter">
            <form action = "<%=path%>/AjouterCommentaire" id="formulaireCommentaire">
                <div class="groupe-champ">
                	<input type="hidden" name="idPersonne" value="<%=P.getId()%>">
            		<input type="hidden" name="idProjet" value="<%=idProjet%>">
            		<input type="hidden" name="TypeAuteur" value="<%=typeUser%>">
                    <label for="texteCommentaire">Qu'en pensez-vous à propos de ce projet ?</label>
                    <textarea id="texteCommentaire" name="texteCommentaire" rows="4" 
                            required placeholder="Écrivez votre commentaire ici..." oninput="autotext(this)"></textarea>
                    <p id="compteur">0 / 500 caractères</p>
                </div>
                <div class="groupe-bouton">
                    <a href="<%=path %>/Gerer Projet/Gerer projet.jsp?idProjet=<%= idProjet%>" class="annuler">Retour</a>
                    <button type="submit" class="btn-envoyer">Commenter</button>
                </div>
            </form>
        </div>

        <div class="partie-commentaires">
        <h2>Commentaires (<span id="compteurCommentaires"><%=allComments.size()%></span>)</h2>
        <%
        if(allComments.size() != 0) {
	        for(Commentaire c : allComments) {
	        	Personne p;
        %>
            <div id="listeCommentaires">
                <div class="commentaire">
                    <div class="entete-commentaire">
                    <%if(c.getTypeAuteur().equals("etudiant")) {
                    	p = EDAO.getEtudiantById(c.getIdAuteur());
	                    if (p != null) {
						%>
						    <span class="auteur-commentaire"><%=p.getNom() + " " + p.getPrenom()%></span>
						<%
						    } else {
						%>
						    <span class="auteur-commentaire" style="color:red;">[Étudiant introuvable]</span>
                    
                    <%		}
                    } else { 
					    p = ProfDAO.getProfesseurById(c.getIdAuteur());
					    if (p != null) {
					%>
					    <span class="auteur-commentaire">Dr. <%=p.getNom() + " " + p.getPrenom()%></span>
					<% 
					    } else { 
					%>
					    <span class="auteur-commentaire" style="color:red;">[Professeur introuvable]</span>
					<%
					    }
                    }
					%>
                        <span class="date-commentaire"><%=c.getDateC().format(formatter)%></span>
                    </div>
                    <div class="contenu-commentaire">
                        <%=c.getContenu()%>
                    </div>
                </div>
            </div>
        <%
        	}
        }else{%>
        	<div class="pas-de-commentaire">
			    Aucun commentaire pour le moment. Soyez le premier à en ajouter !
			</div>
        	
        <%}%>
        </div>
    </div>
</div>
<script src="<%=path%>/Ajouter commentaire/Ajouter commentaire.js"></script>
</body>
</html>

