<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	HttpSession ses = request.getSession();
	Etudiant E = (Etudiant) ses.getAttribute("userConnecté");
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
	<link rel="stylesheet" href="<%= path %>/Creer projet/ajouter projet.css">

</head>
<body>
<div class="conteneur">
    <h1>Ajouter projet</h1>
    <%
	    Integer lignesAjoutees = (Integer) request.getAttribute("nb_lignes");
	    if (lignesAjoutees != null) {
	    	if(lignesAjoutees != 0) {
		%>
	       <p style="color:green;text-align:center;font-weight:400;margin-bottom:15px;">Le projet est ajouté avec succès.</p>
		<%}else {%>
	    	<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de l'ajout du projet!</p>
	    <%
			}
	    }
	    %>
    <form action="<%= path %>/AjouterProjet" method="post" enctype="multipart/form-data">
        <div class="infos">
        <div class="groupe">
            <label>Nom du projet</label><input type="text" name="nomProjet" id="nomProjet" placeholder="Nom" required>
        </div>
        <div class="groupe">
            <label>Date de fin</label><input type="date" id="date_fin" name="date_fin" min="" required>
        </div>
        <div class="groupe">
        <label>Filière</label>
            <select id="filiere" name="filiere" required>
                <option value="informatique" selected>Informatique</option>
                <option value="mathematiques">Mathématiques</option>
                <option value="physique">Physique</option>
                <option value="chimie">Chimie</option>
                <option value="biologie">Biologie</option>
                <option value="geologie">Géologie</option>
            </select>
        </div>
        <input type="hidden" name="id_chef" value="<%=E.getId()%>">
        <div class="groupe">
            <label>Description <span class="facultatif">(facultatif, ne dépassez pas 500 caractères)</span></label>
            <textarea id="description" name="description" oninput="autotext(this)" placeholder="Décrivez votre projet..." rows="3" maxlength="500"></textarea>
            <p id="compteur">0 caractères</p>
        </div>
        </div>
        <div class="partie_documents">
            <h2>Documents à déposer</h2>
            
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
                    <input type="file" id="autres" name="autres" accept=".pdf,.jpg,.jpeg,.png" class="masquer" multiple>
                    <p class="facultatif">Format PDF recommandé</p>
                </div>
                
            </div>
        </div>
        <div class="buttons">
            <!-- <a href="../Accueil/contenu.jsp" target="centre" class="annuler">Annuler</a> -->
            <button type="reset" class="annuler">Annuler</button>
            <button type="submit" class="envoyer">Créer projet</button>
        </div>
    </form>
</div>       
    <script src="<%= path %>/Creer projet/ajouter projet.js"></script>
</body>
</html>