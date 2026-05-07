<%@page import="classes.Etudiant"%>
<%@page import="classes.Projet"%>
<%@page import="classes.Invitation"%>
<%@page import="java.util.List"%>
<%@page import="structures_DAO.EtudiantDao"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="classes.Personne"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM. yyyy");
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();

	List<Invitation> invitations = EDAO.allIParticipatins(idProjet, "participation");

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
    <link rel="stylesheet" href="<%=path%>/Demander Participer/Reception des demandes.css">
</head>
<body>
<div class="conteneur">
    <a href="<%=path%>/Gerer Projet/Gerer projet.jsp?idProjet=<%=idProjet%>" class="lien-retour">Retour</a>
    <div class="en-tete">
        <div class="contenu-en-tete">
            <h1>Demandes de participation reçues</h1>
            <div class="resume-stats">
                <div class="stat">
                    <span class="chiffre"><%=projetDAO.nombreDemandesParticipations(idProjet)%></span>
                    <span>demandes</span>
                </div>
            </div>
        </div>
    </div>

    <div class="contenu">
        <div class="grille-demandes">
		<%if(!invitations.isEmpty()){
	    	for(Invitation v : invitations){
	    		Projet p = projetDAO.getProjetById(v.getIdProjet());
	    		Etudiant e = EDAO.getEtudiantById(v.getIdEtud());
	    %>
            <div class="demande">
                <div class="date"><%=v.getDateInv().format(formatter)%></div>
                <div class="en-tete-demande">
                    <div class="infos-candidat">
                        <h3><%=e.getPrenom() + " " + e.getNom()%></h3>
                        <div class="email"><%=e.getEmail()%></div>
                        <div class="filiere"><%=e.getFiliere()%></div>
                    </div>
                    <div class="etat en-cours">En cours</div>
                </div>

                <div class="infos">
                    <h4>Informations du candidat</h4>
                    <div class="ligne">
                        <span class="label">Nom complet :</span>
                        <span class="valeur"><%=e.getPrenom() + " " + e.getNom()%></span>
                    </div>
                    <div class="ligne">
                        <span class="label">Nombre de Participations :</span>
                        <span class="valeur"><%=EDAO.nombreParticipations(v.getIdEtud())%></span>
                    </div>
                    <div class="ligne">
                        <span class="label">Filière :</span>
                        <span class="valeur"><%=e.getFiliere()%></span>
                    </div>
                    <div class="ligne">
                        <span class="label">Email :</span>
                        <span class="valeur"><%=e.getEmail()%></span>
                    </div>
                </div>

                <div class="actions">
                    <a href="<%=path%>/Consulter user/Consulter user.jsp?typeU=etudiant&idUser=<%=e.getId()%>&idProjet=<%=idProjet%>" 
                    	class="btn consulter">Consulter</a>
                    <a href="<%=path%>/EnvoyerDemande?operateur=accepter&id_etud=<%=e.getId()%>&id_projet=<%=idProjet%>&typeInv=participation"
                    	 class="btn accepter">Accepter</a>
					<a href="<%=path%>/EnvoyerDemande?operateur=refuser&id_etud=<%=e.getId()%>&id_projet=<%=idProjet%>&typeInv=participation" 
						class="btn refuser">Refuser</a>
                </div>
            </div>
            <%
		    	}
		     } else{ %>
		        <div class="aucune-invitation">
		            <p>Vous n'avez pas d'invitations pour le moment</p>
		        </div>
		     <%} %>
        </div>
    </div>
</div>
</body>
</html>
