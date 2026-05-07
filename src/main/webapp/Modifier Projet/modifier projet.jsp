<%@page import="classes.*"%>
<%@page import="structures_DAO.ProjetDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	String typeUser="";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else if(P instanceof Administrateur) {
		typeUser = "admin";
	}
	boolean estAdmin = typeUser.equals("admin");
	boolean estEtudiant = typeUser.equals("etudiant");
	
	ProjetDAO projetDAO = new ProjetDAO();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Projet</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%= path %>/Modifier Projet/modifierProjet.css">
</head>
<body>
<div class="conteneur">
    <h1>Modifier le projet: <%=projet.getNomProjet()%></h1>
    <%
	    Integer lignesAjoutees = (Integer) request.getAttribute("nb_lignes");
    	Integer docsAjoutees = (Integer) request.getAttribute("nb_docs");
	    if (lignesAjoutees != null && docsAjoutees != null) {
	    	if(lignesAjoutees != 0 || docsAjoutees != 0) {
		%>
	       <p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Informations valides, modification réussie!.</p>
		<%}else {%>
	    	<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur de validation des informations<br> Échec de la modification!</p>
	    <%
			}
	    }
	 %>
     <form action="<%=path%>/modifierProjet" method="post" enctype="multipart/form-data">
        <div class="infos">
            <div class="groupe">
                <label for="nomProjet">Nom du projet</label>
                <input type="text" id="nomProjet" name="nomProjet" value="<%=projet.getNomProjet()%>" placeholder="Donner le nouveau nom du projet" required>
            </div>
            <div class="groupe">
                <label for="date_fin">Date de fin</label>
                <input type="date" id="date_fin" name="date_fin" value="<%=projet.getDateFin()%>" required>
            </div>
            <input type="hidden" name="id_projet" value="<%=idProjet%>">
            <div class="groupe">
                <label for="filiere">Filière</label>
                <select id="filiere" name="filiere" required>
                    <option value="informatique" <%=projet.getFiliere().equals("informatique") ? "selected" : ""%>>Informatique</option>
                    <option value="mathematiques" <%=projet.getFiliere().equals("mathematiques") ? "selected" : ""%>>Mathématiques</option>
                    <option value="physique" <%=projet.getFiliere().equals("physique") ? "selected" : ""%>>Physique</option>
                    <option value="chimie" <%=projet.getFiliere().equals("chimie") ? "selected" : ""%>>Chimie</option>
                    <option value="biologie" <%=projet.getFiliere().equals("biologie") ? "selected" : ""%>>Biologie</option>
                    <option value="geologie" <%=projet.getFiliere().equals("geologie") ? "selected" : ""%>>Géologie</option>
                </select>
            </div>
            <div class="groupe">
            <label>Description <span class="facultatif">(facultatif, ne dépassez pas 500 caractères)</span></label>
            <%if(projet.getDescription() != null) {%>
            <textarea id="description" name="description" oninput="autotext(this)" placeholder="Donner la nouvelle description de votre projet" 
            	 rows="4" maxlength="500"><%=projet.getDescription()%></textarea>
           	<%} else {%>
           	<textarea id="description" name="description" oninput="autotext(this)" placeholder="Donner la nouvelle description de votre projet" 
            	 rows="4" maxlength="500"></textarea>
           	<%} %>
            <p id="compteur">0 caractères</p>
			</div>
        </div>
        <div class="partie_documents">
            <h2>Documents associés</h2>
            <div class="documents-existants">
                <p><strong>Documents existants :</strong></p>
                <%
				    Integer Docs_supprimes = (Integer) ses.getAttribute("nb_docs_supprimes");
				    if (Docs_supprimes != null) {
				    	if(Docs_supprimes != 0) {
					%>
				       <p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Document supprimé.</p>
					<%}else {%>
				    	<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de la suppression du document!</p>
				    <%
						}
				    }
				%>
                <ul id="liste-documents">
                <%if(projet.getDocuments() != null && projet.getDocuments().size() > 0) {
	            	for(Document d : projet.getDocuments()){
	            %>
                    <li>
                        <span><a href="<%=path%>/<%=d.getChemin()%>" target="_blank" style="text-decoration:none;"><%=d.getNom() %></a></span>
   						<a href="<%= path %>/SupprimerDoc?idDoc=<%= d.getId() %>&idProjet=<%= idProjet %>&chemindoc=<%= d.getChemin() %>"
						    onclick="return confirm('Voulez-vous vraiment supprimer ce document ?');"
						    class="supprimer-doc">Supprimer</a>
                    </li>
                <%
	            	}
                }else{ 
                %>
                	<p style="margin-left:20px;font-weight:600;">Ce projet n'a pas de documents pour le moment!</p>
            	<%} %>
                </ul>
            </div>
           <%if(!estAdmin) {%>
            <div class="ajouter-documents">
                <p><strong>Ajouter de nouveaux documents :</strong></p>
                <div class="formats">
					<strong>Formats acceptés :</strong> PDF (.pdf), Images (.jpg, .jpeg, .png) - Taille max: 10MB par fichier
				</div>
            
				<div class="documents">
					<p><strong>Documents principaux du projet</strong></p>
					<input type="file" id="documents-principaux" name="documents-principaux" multiple accept=".pdf,.jpg,.jpeg,.png,.gif">
				</div>
				<div class="autre-conteneur">
					<div class="autre-doc">
						<h3>Cahier des charges</h3>
						<label for="cahier-charges" class="charger">Choisir un fichier</label>
						<input type="file" id="cahier-charges" name="cahier-charges" accept=".pdf" class="masquer">
						<p class="facultatif">Format PDF</p>
					</div>
					<div class="autre-doc">
						<h3>Planning</h3>
						<label for="planning" class="charger">Choisir un fichier</label>
						<input type="file" id="planning" name="planning" accept=".pdf,.jpg,.jpeg,.png" class="masquer">
						<p class="facultatif">Format PDF ou image</p>
					</div>
					<div class="autre-doc">
						<h3>Images du projet</h3>
						<label for="images" class="charger">Choisir des images</label>
						<input type="file" id="images" name="images" multiple accept=".jpg,.jpeg,.png" class="masquer">
						<p class="facultatif">Formats: JPG, JPEG, PNG</p>
					</div>
					<div class="autre-doc">
						<h3>Autres documents</h3>
						<label for="autres" class="charger">Choisir un fichier</label>
						<input type="file" id="autres" name="autres" accept=".pdf,.jpg,.jpeg,.png" class="masquer">
						<p class="facultatif">Format PDF recommandé</p>
					</div>
                
				</div>
            </div>
           <%} %>
        </div>
        <div class="buttons">
        <%if(estEtudiant) {%>
            <a href="<%=path %>/Gerer Projet/Gerer projet.jsp?idProjet=<%= idProjet%>" class="annuler">Retour</a>
        <%}else if (estAdmin) {%>
        	<a href="<%=path%>/Gestion des projets/Gerer les projets.jsp" class="annuler">Retour</a>
        <%} %>
            <button type="submit" class="envoyer">Modifier projet</button>
        </div>
    </form>
</div>
<script src="<%= path %>/Modifier Projet/modifier projet.js"></script>
</body>
</html>
