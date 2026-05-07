<%@page import="classes.Projet"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@page import="structures_DAO.ProfesseurDao"%>
<%@page import="java.util.List"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession(); 
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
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
    <%
    	String path = request.getContextPath();
    %>
    <link rel="stylesheet" href="<%=path%>/Gestion des projets/Gerer les projets.css">
</head>
<body>
        <h1>Gestion des projets</h1>
        <div class="barre-recherche">
        <form action="<%=path%>/Gestion des projets/Gerer les projets.jsp" class="form_recherche">
            <input type="text" name="nom_projet" id="nom_projet" placeholder="Donner le nom du projet">
            <button class="Rechercher" type="submit" title="Rechercher">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
            </button>
        </form>
        </div>
		<%
		    Integer projetSupprime = (Integer) session.getAttribute("nb_projets_supprimes");
		    if (projetSupprime != null) {
		        if (projetSupprime != 0) { 
		%>
		    	<p style="color:green;text-align:center;font-weight:500;margin-bottom:15px;">Projet supprimé avec succès.</p>
		<%
		        }else {
		%>
		    	<p style="color:red;text-align:center;font-weight:500;margin-bottom:15px;">Erreur lors de la suppression du projet.</p>
		<%
		        }
		        session.removeAttribute("nb_projets_supprimes");
		    }
		%>
        <div class="listes-utilisateur">
            <table>
                <thead>
                    <tr>
                        <th>id</th>
                        <th>Nom du projet</th>
                        <th>Filière</th>
                        <th>Date limite</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%for(Projet p : projets) {%>
                    <tr>
                        <td><%=p.getIdProjet()%></td>
                        <td class="projet"><%=p.getNomProjet()%></td>
                        <td style="width:15%;"><%=p.getFiliere()%></td>
                        <td style="width:15%;"><%=p.getDateFin()%></td>
                        <td>
                            <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=p.getIdProjet()%>" class="Consulter btn">Consulter</a>
							<a href="<%=path%>/Modifier Projet/modifier projet.jsp?idProjet=<%=p.getIdProjet()%>" class="modifier btn">Modifier</a>
                            <form action="<%=path%>/GererProjetsByAdmin">
						        <input type="hidden" name="idProjet" value="<%=p.getIdProjet()%>">
                                <button class="supprimer btn" onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce projet ?');">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                <%} %>
                </tbody>
            </table>
        </div>  
</body>
</html>