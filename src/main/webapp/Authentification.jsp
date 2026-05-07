<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	String SessionErreur = (String) ses.getAttribute("SessionE");
	String Erreur = (String) ses.getAttribute("messageE");
	ses.removeAttribute("messageE");
	ses.removeAttribute("SessionE");
	String messageErreur="", ErreurSessionMessage="";
	if(Erreur != null){
		messageErreur = Erreur;
	}
	if(SessionErreur != null){
		ErreurSessionMessage = SessionErreur;
	}
	String message = "";
	String attribut = "";
	String tent = request.getParameter("tentative");
	int nb = 0;
	if(tent != null)
	{
		message = "Login ou mot de passe incorrect!";
		nb = Integer.parseInt(tent);
		if(nb > 3)
		{
			message = "Vous n'arrivez pas à se connecter, veuillez réssayer plus tard!";
			attribut = "hidden disabled";
		}
	}
%>    
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Projet collaboration</title>
  <link rel="stylesheet" href="Authentification.css">
</head>
<body>

<section class="conteneur">
														<!-- Partie bienvenue -->
<div class="bienvenue">
		<div class="Contenu-bienvenue">
			<h1 class="titre-bienvenue">Bienvenue sur Projet<span>Collab</span></h1>
			<h3>Étudier ensemble, <span>réussir</span> ensemble</h3>
			<p class="paragraphe-bienvenue">
			  Notre plateforme vous accompagne dans la gestion et la collaboration de vos projets académiques 
			  ou personnels. Disposez d'outils performants pour réussir vos projets universitaires.
			</p>
			<div class="Fonctionnalités">
			  <div class="fonction">
				<h3>création et gestion des projets</h3>
				<p>Créez des espaces de travail pour chaque projet avec tous les outils nécessaires.</p>
			  </div>
			  
			  <div class="fonction">
				<h3>Documents partagés</h3>
				<p>Un espace structuré pour échanger des documents et des commentaires concernant l’évolution du projet.</p>
			  </div>
			  
			  <div class="fonction">
				<h3>Planification intelligente</h3>
				<p>Organisez vos échéances, répartissez les tâches et restez à jour.</p>
			  </div>
			  
			  <div class="fonction">
				<h3>Réception des avis</h3>
				<p>Recevoir le retour d’enseignants et d’autres étudiants sur le projet. </p>
			  </div>
			</div>
		  </div>
</div>
													<!-- Partie form authentification -->
<div class="formulaires">
<%
	Integer suppComp = (Integer) ses.getAttribute("supp_compte");
    if (suppComp != null) {
			if(suppComp != 0){%>
	    		<p style="color:red;text-align:center;font-weight:400;margin-bottom:10px;">Vous avez supprimer votre compte!</p>
<%	}
	  	session.removeAttribute("supp_compte");
	}
%>
													<!-- <div id="formulaire_conn"> -->
	<form action="AddUser" id="connexion">
		<h2 class="titre-form">Connexion</h2>
		<p style="color:red;margin-top:5px;text-align: center;"><%=ErreurSessionMessage%></p>
		<div class="groupe">
			<label>Login</label><input type="text"  name="log" id="log" placeholder="Login ou email" required>
		</div>
		<div class="groupe">
			<label>Password</label><input type="password"  name="pass" id="pass" placeholder="Password" minlength="8" required>
		</div>
		<div class="radio" required>
				<input type="radio" name="role" value="etudiant" checked /><label>Étudiant</label>
				<input type="radio" name="role" value="professeur"/><label>Professeur </label>
		</div>
		<button type="submit" value="connecter" name="boutton" <%=attribut%>>S'authentifier</button>
		<div class="changer">
			<p style="color:red;margin-top:10px;"><%=message%></p>
    		<p>Vous avez pas de compte?<a onclick="fonctionform()">S'inscrire</a></p>
    	</div>
	</form>
	

													<!-- Partie form d'inscription -->

	<form action="AddUser" id="inscription" class="hidden">
	<h2 class="titre-form">Inscription</h2>
		<p style="color:red;margin-top:5px;margin-left:20%;"><%=messageErreur%></p>
		<div class="groupe">
			<label>Nom</label><input type="text"  name="Nom" id="Nom" placeholder="Nom" required>
		</div>
		<div class="groupe">
			<label>Prénom</label><input type="text"  name="Prénom" id="Prénom" placeholder="Prénom" required>
		</div>
		<div class="groupe">
			<label>Rôle</label>
			<div class="radio" required>
				<input type="radio" name="role" value="etudiant" checked /><label>Étudiant</label>
				<input type="radio" name="role" value="professeur"/><label>Professeur </label>
			</div>
		</div>
		<div class="groupe">
			<label>Adresse email</label><input type="email" name="email" id="email" placeholder="exemple@gamil.com" required>
		</div>
		
		<div class="groupe">
		<label id="label_filiere">Filière</label>
		<div class="filiereGroupe">
			<select id="filieres" name="filieres" required>
				<option>Sciences de la Matière Physique (SMP)</option>
				<option>Sciences de la Matière Chimie (SMC)</option>
				<option>Sciences Mathématiques et Informatique (SMI)</option>
				<option>Sciences de la Vie (SV)</option>
				<option>Sciences de la Terre et de l'Univers (STU)</option>
				<option>Électronique, Électrotechnique, Automatique et Informatique Industrielle</option>
				<option>Chimie Analytique, Contrôle de Qualité et Environnement</option>
				<option>Pharmacologie et Développement des Molécules Bioactives</option>
				<option>Sciences Biomédicales et Qualité (SBQ)</option>
				<option>Applications Matériaux Avancés (MAA)</option>
				<option>Sciences Mathématiques et Applications (SMA)</option>
				<option>Sciences Mathématiques et Informatique (SMI)</option>
				<option>Sciences de la Matière Physique (SMP)</option>
				<option>Sciences de la Matière Chimie (SMC)</option>
				<option>Sciences de la Vie (SVI)</option>
				<option>Sciences de la Terre et de l'Univers (STU)</option>
				<option>Méthodes et Procédés d'Analyse (MPA)</option>
				<option>Sciences et Technologies de Laboratoire, Biotechnologies</option>
				<option>Gestion de l'Environnement et Développement Durable (GEDD)</option>
				<option>Master géomatique Appliquée aux Géosciences et à l'Environnement (GAGE)</option>
				<option>Autre</option>
			</select>
		</div>
		</div>
		<div class="groupe">
			<label>Date de naissance</label><input type="date" id="dateNaissance" name="dateNaissance" max="2007-12-31" required>
		</div>
		<div class="groupe">
			<label>Mot de passe</label><input type="password"  name="insc_pass" id="insc_pass" placeholder="Minimum 8 caractères" minlength="8" required>
		</div>
		<div class="groupe">
			<label>Confirmer le mot de passe</label><input type="password"  name="Cpass" id="Cpass" placeholder="Confirmer votre mot de passe:" minlength="8" required>
		</div>

		<button type="submit" onclick="return validerMotDePasse()" value="S'inscrire" name="boutton">S'inscrire</button>

		<div class="changer">
           <p>Vous avez déjà un compte?<a onclick="fonctionform()">Se connecter</a></p>
    	</div>
	</form>

</div>

</section>

<script src="Authentification.js"></script>
</body>
</html>