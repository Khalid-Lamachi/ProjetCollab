<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.Invitation"%>
<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@page import="classes.Projet"%>
<%@page import="java.util.List"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession(); 
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM. yyyy", Locale.FRENCH);
	
	EtudiantDao EDAO = new EtudiantDao();
	ProjetDAO projetDAO = new ProjetDAO();
	List<Projet> projets = projetDAO.allProjets();
	String nomRecherche = request.getParameter("nom_projet");
	if (nomRecherche != null && !nomRecherche.trim().isEmpty()) {
		projets = projetDAO.RechercherProjets(nomRecherche);
	}

	
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Projet collaboration</title>
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
    %>
    <link rel="stylesheet" href="Demander participer.css">
</head>
<body>
    <div class="conteneur">
        <h1>Demander de participer à un projet</h1>
        <div class="barre-recherche">
        <form action="<%=path%>/Demander Participer/Demander Participer.jsp" class="form_recherche">
            <input type="text" name="nom_projet" id="nom_projet" placeholder="Donner le nom du projet" required>
            <button class="Rechercher" type="submit" title="Rechercher">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
            </button>
        </form>
        </div>

        <div class="listes-projets">
        <%
		    Integer lignesAjoutees = (Integer) ses.getAttribute("nb_lignes");
		    if (lignesAjoutees != null) {
		    	if(lignesAjoutees != 0) {
		%>
	       		<p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Demande envoyée.</p>
		<%}else {%>
	    		<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'envoie de la demande!</p>
	    <%
				}
		    	ses.removeAttribute("nb_lignes");
	    	}
	 	%>
            <table>
                <thead>
                    <tr>
                        <th>id</th>
                        <th>Nom du projet</th>
                        <th>description</th>
                        <th>Date limite</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                <%for(Projet p : projets) {
            		Invitation part = EDAO.isInvite(p.getIdProjet(), P.getId(),"participation");
            		Invitation inv = EDAO.isInvite(p.getIdProjet(), P.getId(),"invitation");
            	    boolean estChef = p.getIdChef() == P.getId();
            	    
            	    boolean invitationEnCours = inv != null && !inv.getEtatInv();
		            boolean participationEnCours = part != null && !part.getEtatInv();
		            boolean invitationAcceptee = inv != null && inv.getEtatInv();
		            boolean participationAcceptee = part != null && part.getEtatInv();
		            
            	if(!estChef){
                %>
                    <tr>
                        <td><%=p.getIdProjet()%></td>
                        <td><%=p.getNomProjet()%></td>
                        <td style="width:40%;"><%=p.getDescription()%></td>
                        <td><%=p.getDateFin().format(formatter)%></td>
                        <td>
                        <%if(part == null && inv == null) { %>
                            <form action="<%=path%>/EnvoyerDemande">
                            	<input type="hidden" name="id_projet" value="<%=p.getIdProjet()%>">
				                <input type="hidden" name="id_etud" value="<%=P.getId()%>">
				                <input type="hidden" name="typeInv" value="participation">
                                <button type="submit" class="participer" name="operateur" value="participer">Envoyer une demande</button>
                            </form>
                        <% } else {
				            if(invitationAcceptee || participationAcceptee) { %>
				                <span class="membre">Vous êtes membre</span>
				            <% } else if(invitationEnCours) { %>
				                <a href="<%=path%>/Invitations/invitations.jsp" class="voir-inv">Voir invitations</a>
				            <% } else if(participationEnCours) { %>
				                <span class="en-cours">en attente</span>
				        	<% }
				          	} 
            	}%>
                        </td>
                    </tr>
                <%} %>
                </tbody>
            </table>
        </div>
        <a href="<%=path%>/Accueil/contenu.jsp" class="retour" target="centre"><img src="images/flèche.png" width="40px" height="40px"></a>
    </div>
<script src="Supprimer projet.js"></script>    
</body>
</html>