<%@page import="classes.Etudiant"%>
<%@page import="java.util.List"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession(); 
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	EtudiantDao EDAO = new EtudiantDao();
	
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
    <link rel="stylesheet" href="<%=path%>/Gerer utilisateur/CSS_JS/Gerer etudiants.css">
</head>
<body>
        <h1>Gérer les étudiants</h1>
        <div class="barre-recherche">
        <form action="" class="form_recherche">
            <input type="text" name="nom_membre" id="nom_membre" placeholder="Donner le nom d'étudiant">
            <button class="Rechercher" type="submit" title="Rechercher">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
            </button>
        </form>
        </div>
	<%
		Integer suppUs = (Integer) ses.getAttribute("supp_user");
	    if (suppUs != null) {
			if(suppUs != 0){%>
	    		<p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Étudiant supprimé avec succès!</p>
	<%		} else{%>
				<p style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Erreur lor du suppression de l'étuidant!</p>
	<%}
		  	session.removeAttribute("supp_user");
		}
	%>
        <div class="listes-utilisateur">
            <table>
                <thead>
                    <tr>
                        <th>id</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Email</th>
                        <th>Login</th>
                        <th>Date naissance</th>
                        <th>Filière</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                for(Personne e : etudiants) {
                %>
                    <tr>
                        <td><%=e.getId()%></td>
                        <td><%=e.getNom()%></td>
                        <td><%=e.getPrenom()%></td>
                        <td><%=e.getEmail()%></td>
                        <td><%=e.getLogin()%></td>
                        <td><%=e.getDateNaissance()%></td>
                        <td><%=((Etudiant) e).getFiliere()%></td>
                        <td>
                            <a href="<%=path%>/Gerer utilisateur/Consulter user.jsp?typeU=etudiant&idUser=<%=e.getId()%>" class="Consulter btn">Consulter</a>
                            <a href="<%=path%>/Gerer utilisateur/Modifier user.jsp?typeU=etudiant&idUser=<%=e.getId()%>" class="modifier btn">Modifier</a>
                            <form action="<%=path%>/GererUsersByAdmin">
                            	<input type="hidden" name="operateur" value="supprimer">
						        <input type="hidden" name="typeUser" value="etudiant">
						        <input type="hidden" name="idPersonne" value="<%=e.getId()%>">
                                <button class="supprimer btn" onclick="return confirmer()">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                <%
                }
                %>
                </tbody>
            </table>
        </div>
<script src="<%=path%>/Gerer utilisateur/CSS_JS/Gerer etudiants.js"></script>    
</body>
</html>