<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else {
		typeUser = "professeur";
	}

	String Erreur = (String) ses.getAttribute("pass_erreur");
	ses.removeAttribute("pass_erreur");
	String messageErreur="";
	if(Erreur != null){
		messageErreur = Erreur;
	}
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier mon compte</title>
    <%
		String path = request.getContextPath();
	%>
    <link rel="stylesheet"  href="<%=path%>/Modifier Profile/ModifierPassword.css">
</head>
<body>
    <div class="container">
        <h1>Modifier mon Compte</h1>
        <p style="color:red;margin-top:5px;text-align:center;"><%=messageErreur%></p>
       	<%
	    Integer passChange = (Integer) session.getAttribute("modifier_pass");
	    if (passChange != null) {
	        if (passChange > 0) {
		%>
		        <div style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Mot de passe changé avec succès.</div>
		<%} else {%>
		        <div style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Erreur lors du changement du mot de passe.</div>
		<%}
		     session.removeAttribute("modifier_pass");
		  }
		%>
        <form action="<%=path%>/ModifierPass" method="post" >
	        <input type="hidden" name="typeUser" value="<%=typeUser%>">
	        <input type="hidden" name="idPersonne" value="<%=P.getId()%>">
            <div class="form-group">
                <label >Mot de passe actuel</label>
                <input type="password" id="Passwordactuel" name="Passwordactuel" placeholder="Donner votre mot de passe actuel" required />
            </div>
            
            <div class="form-group">
                <label >Nouveau mot de passe</label>
                <input type="password" name="passNv" id="passNv" placeholder="Donner un nouveau mot de passe" minlength="8" required>
            </div>
            
            <div class="form-group">
                <label >Confirmer nouveau le mot de passe</label>
                <input type="password" name="Conpass" id="Conpass" placeholder="Confirmer votre mot de passe" minlength="8" required>
            </div>
            <div class="Cliquez">
			    <p>Vous souhaitez changer les autres informations? <a href="<%=path%>/Modifier Profile/ModifierP.jsp">Cliquez ici</a>.</p>
			</div>
            <div class="buttons-container">
                <a href="<%=path%>/Page profil/Profil.jsp" class="btn btn-cancel">Annuler</a>
                <button type="submit" onclick="return validerMotDePasse()" class="btn btn-primary">Modifier</button>
            </div>
        </form>
    </div>

    <script src="<%=path%>/Modifier Profile/ModifierPassword.js"></script>
</body>
</html>