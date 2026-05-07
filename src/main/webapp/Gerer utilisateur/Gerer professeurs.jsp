<%@page import="classes.Professeur"%>
<%@page import="structures_DAO.ProfesseurDao"%>
<%@page import="classes.Etudiant"%>
<%@page import="java.util.List"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    HttpSession ses = request.getSession(); 
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	ProfesseurDao ProfDAO = new ProfesseurDao();
	
	List<Professeur> professeurs = ProfDAO.allProfesseurs();
	String nomRecherche = request.getParameter("nom_membre");
	if (nomRecherche != null && !nomRecherche.trim().isEmpty()) {
		professeurs = ProfDAO.RechercherProfesseurs(nomRecherche);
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
    <link rel="stylesheet" href="<%=path%>/Gerer utilisateur/CSS_JS/Gerer professeurs.css">
</head>
<body>
        <h1>Gérer les professeurs</h1>
        <div class="barre-recherche">
        <form action="" class="form_recherche">
            <input type="text" name="nom_membre" id="nom_membre" placeholder="Donner le nom du professeur">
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
	    		<p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Professeur supprimé avec succès!</p>
	<%		} else{%>
				<p style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Erreur lor du suppression du professeur!</p>
	<%		}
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
                        <th>Spécialité</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                for(Personne p : professeurs) {
                %>
                    <tr>
                        <td><%=p.getId()%></td>
                        <td><%=p.getNom()%></td>
                        <td><%=p.getPrenom()%></td>
                        <td><%=p.getEmail()%></td>
                        <td><%=p.getLogin()%></td>
                        <td><%=p.getDateNaissance()%></td>
                        <td><%=((Professeur) p).getSpécialité()%></td>
                        <td>
                            <a href="<%=path%>/Gerer utilisateur/Consulter user.jsp?typeU=professeur&idUser=<%=p.getId()%>" class="Consulter btn">Consulter</a>
							<a href="<%=path%>/Gerer utilisateur/Modifier user.jsp?typeU=professeur&idUser=<%=p.getId()%>" class="modifier btn">Modifier</a>
                            <form action="<%=path%>/GererUsersByAdmin">
                            	<input type="hidden" name="operateur" value="supprimer">
						        <input type="hidden" name="typeUser" value="professeur">
						        <input type="hidden" name="idPersonne" value="<%=p.getId()%>">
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
<script src="<%=path%>/Gerer utilisateur/CSS_JS/Gerer professeurs.js"></script>    
</body>
</html>