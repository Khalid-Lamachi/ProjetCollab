<%@page import="java.util.List"%>
<%@page import="structures_DAO.*"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
	
	Etudiant chef = EDAO.getEtudiantById(projet.getIdChef());
	
	List<Etudiant> etudiants = EDAO.allEtudiants();
	String nomRecherche = request.getParameter("nom_membre");
	if (nomRecherche != null && !nomRecherche.trim().isEmpty()) {
		etudiants = EDAO.RechercherEtudiants(nomRecherche);
	}
	

%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%=path%>/Inviter membres/Inviter membre.css">
</head>
<body>
    <div class="conteneur">
        <h1>Inviter des membres à votre projet</h1>
        <div class="barre-recherche">
        <form action="<%=path%>/Inviter membres/Inviter membre.jsp" class="form_recherche">
        	<input type="hidden" name="idProjet" value="<%=idProjet%>">
            <input type="text" name="nom_membre" id="nom_membre" placeholder="Le nom d'étudiant">
            <button class="Rechercher" type="submit" title="Rechercher">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
            </button>
        </form>
        </div>
        <div class="listes-etudiants">
        <%
		    Integer lignesAjoutees = (Integer) ses.getAttribute("nb_lignes");
		    if (lignesAjoutees != null) {
		    	if(lignesAjoutees != 0) {
		%>
	       		<p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Invitation envoyée.</p>
		<%		}else {%>
	    		<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'envoie de l'invitation!</p>
	    <%
				}
		    	ses.removeAttribute("nb_lignes");
	    	}
	 	%>
            <table>
                <thead>
                    <tr>
                        <th>Identifiant</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Filière</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                <%
                for(Personne e : etudiants) {
                	if(e.getId() != chef.getId()){
                		Invitation v = EDAO.isInvite(projet.getIdProjet(), e.getId(),"invitation");
                        Invitation part = EDAO.isInvite(projet.getIdProjet(), e.getId(), "participation");
                        
			            boolean invitationEnCours = v != null && !v.getEtatInv();
			            boolean participationEnCours = part != null && !part.getEtatInv();
			            boolean invitationAcceptee = v != null && v.getEtatInv();
			            boolean participationAcceptee = part != null && part.getEtatInv();
                %>
                    <tr>
                        <td><%=e.getId()%></td>
                        <td><%=e.getPrenom()%></td>
                        <td><%=e.getNom()%></td>
                        <td><%=((Etudiant )e).getFiliere()%></td>
                        <td>
                        <%if(v == null && part == null) { %>
                            <form action="<%=path%>/InviterMembre">
	                            <input type="hidden" name="id_projet" value="<%=projet.getIdProjet()%>">
	                            <input type="hidden" name="id_etud" value="<%=e.getId()%>">
	                            <input type="hidden" name="typeInv" value="invitation">
                                <button type="submit" class="inviter" name="operateur" value="inviter">Inviter au projet</button>
                            </form>
                        <% } else {
				            if(invitationAcceptee || participationAcceptee) { %>
				                <span class="membre">Membre</span>
				            <% } else if(invitationEnCours) { %>
				                <span class="en-cours">En attente</span>
				            <% } else if(participationEnCours) { %>
				                <a href="<%=path%>/Demander Participer/Reception des demandes.jsp?idProjet=<%=idProjet%>" 
				                	class="voir-part">Voir demandes</a>
				        	<% }
				          	} %>
                        </td>
                    </tr>
                <%
                  }
                }
                %>
                </tbody>
            </table>
        </div>
        <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=idProjet%>" class="retour">
        	<img src="<%=path%>/Inviter membres/images/fleche.png" width="40px" height="40px">
        </a>
    </div>
</body>
</html>