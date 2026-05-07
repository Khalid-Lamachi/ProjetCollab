<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.util.List"%>
<%@page import="structures_DAO.*"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM. yyyy");
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	
	List<Invitation> invitations = EDAO.allInvitations(P.getId(), "invitation");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%=path%>/Invitations/invitationsC.css">
    <title>Projet collaboration</title>
</head>
<body>
    <header>
        <h1>Mes invitations</h1>
        <div class="badge-notifications"><%=EDAO.allInvitations(P.getId(), "invitation").size()%></div>
    </header>
    
    <div class="conteneur-invitations">
    <%if(!invitations.isEmpty()){
    	for(Invitation v : invitations){
    		Projet p = projetDAO.getProjetById(v.getIdProjet());
    		Personne chef = EDAO.getEtudiantById(p.getIdChef());
    %>
        <div class="carte-invitation">
            <div class="entete-invitation">
                <span class="type-invitation"><%=p.getNomProjet()%></span>
                <span class="date-invitation"><%=v.getDateInv().format(formatter)%></span>
            </div>
            <div class="contenu-invitation">
                <div class="de-invitation">
                    <div>
                        <div class="nom-expediteur"><%=chef.getNom() + " " + chef.getPrenom()%></div>
                        <div class="info-expediteur">Chef du projet</div>
                    </div>
                </div>
                <p class="message-invitation">
                    <%=p.getDescription()%>
                </p>
                <div class="actions-invitation">
                <form action="<%=path%>/InviterMembre">
                	<input type="hidden" name="id_projet" value="<%=p.getIdProjet()%>">
	                <input type="hidden" name="id_etud" value="<%=P.getId()%>">
	                <input type="hidden" name="typeInv" value="invitation">
                    <button class="btn accepter" name="operateur" value="accepter">Accepter</button>
                </form>
                <form action="<%=path%>/InviterMembre">
                	<input type="hidden" name="id_projet" value="<%=p.getIdProjet()%>">
	                <input type="hidden" name="id_etud" value="<%=P.getId()%>">
	                <input type="hidden" name="typeInv" value="invitation">
                    <button class="btn refuser" name="operateur" value="refuser">Décliner</button>
                </form>
                </div>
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
</body>
</html>