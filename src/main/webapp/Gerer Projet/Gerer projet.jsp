<%@page import="java.util.Locale"%>
<%@page import="java.util.List"%>
<%@page import="java.lang.classfile.attribute.ModuleTargetAttribute"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="classes.*"%>
<%@page import="structures_DAO.*"%>
<%@page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	Personne P = (Personne) ses.getAttribute("userConnecté");
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else if(P instanceof Professeur) {
		typeUser = "professeur";
	}else {
		typeUser = "admin";
	}
	
	DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'à' HH:mm");
	DateTimeFormatter formatterDP = DateTimeFormatter.ofPattern("dd MMMM yyyy", Locale.FRENCH);
	
	ProjetDAO projetDAO = new ProjetDAO();
	EtudiantDao EDAO = new EtudiantDao();
	
	int idProjet = Integer.parseInt(request.getParameter("idProjet"));
	Projet projet = projetDAO.getProjetById(idProjet);
	List<Personne> listeMembres = projetDAO.getAllMembres(idProjet);
	
	Etudiant chef = EDAO.getEtudiantById(projet.getIdChef());
	
	boolean estAdmin = typeUser.equals("admin");
	boolean estEtudiant = typeUser.equals("etudiant");
    boolean estChef = chef.getId() == P.getId();
    boolean estProf = typeUser.equals("professeur");
    boolean projetTermine = projet.getDateFin().isBefore(LocalDate.now());
    
	String bgcol = "", textcol="";
%>
<!Doctype html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Projet collaboration</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="<%= path %>/Gerer Projet/gererProjet.css">
</head>
<body>
    <div class="conteneur">
        <header>
            <div class="titre-projet"><%= projet.getNomProjet() %></div>
            <div>
            <% if(!estAdmin) {%>
            	<a class="boutton" href="<%=path%>/Ajouter commentaire/Ajouter commentaire.jsp?idProjet=<%=idProjet%>" 
            		style = "margin-right: 10px;">
            			<img src="images/commenter.png"> Commenter
            	</a>
            <%} %>
            <%if(projetTermine && estEtudiant) {
            	Float moy = projetDAO.CalculerMoyen(idProjet);
            	if(moy == null){%>
            		<span class="boutton">--/20</span>
            <%	}else {%>
            		<span class="boutton"><%=String.format("%.2f", moy)%>/20</span>
            <%	}
            }else if(estProf && projetTermine) {
            	if(projetDAO.estEvalue(idProjet, P.getId())){
            %>
            	<span class="boutton"><%=String.format("%.2f", projetDAO.CalculerMoyen(idProjet))%>/20</span>
            <%
            	}else{
            %>
            	<a class="boutton" href="<%=path%>/Evaluer projet/evaluer projet.jsp?idProjet=<%=idProjet%>"><img src="images/etoile.png"> Évaluer</a>
            <%
            	}
            }
            %>
            <% if((estEtudiant && estChef) || estAdmin) {%>
            	<form action="<%=path%>/SupprimerProjet" onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer ce projet ?');" style="display:inline;">
			        <input type="hidden" name="idProjet" value="<%=idProjet%>" />
			        <button type="submit" class="boutton supprimer">
			            <img src="images/supprimer.png" alt="Supprimer">
			        </button>
			    </form>	
            <%} %>
            </div>
        </header>
         <%
		    Integer nbEval = (Integer) ses.getAttribute("evaluation_projet");
			if (nbEval != null && nbEval != 0) {
		%>
		    <p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Évaluation enregistrée avec succès.</p>
		<%
		        session.removeAttribute("evaluation_projet");
			}
		%>
        <section>
            <div class="titre">Informations du projet
            <% if((estEtudiant && estChef) || estAdmin) {%>
            	<a class="boutton" href="../Modifier Projet/modifier projet.jsp?idProjet=<%=idProjet%>">
            		<img src="images/modifier.png"> Modifier les informations du projet
            	</a>
            <%} %>
            </div>
            <div class="element">
                <span class="nom-element">Titre du projet</span>
                <span class="valeur-element"><%= projet.getNomProjet() %></span>
            </div>
            <div class="element">
                <span class="nom-element">Nombre de Membres</span>
                <span class="valeur-element"><%=projetDAO.nombreMembres(idProjet)%></span>
            </div>
            <div class="element">
                <span class="nom-element">Date Limite</span>
                <span class="valeur-element"><%= projet.getDateFin().format(formatterDP) %></span>
            </div>
            <div class="element">
                <span class="nom-element">Filière</span>
                <span class="valeur-element"><%= projet.getFiliere() %></span>
            </div>
            <div class="element">
                <span class="nom-element">Description</span>
                <span class="valeur-element" style="text-align:right;"><%= projet.getDescription() %></span>
            </div>
        </section>
        
        <section>
            <div class="titre">
                La liste des tâches
                <% if(estEtudiant && estChef) {%>
                <div>
                	<a class="boutton" style="margin-right:10px;" href="../Assigner une tache/Assigner tache.jsp?idProjet=<%= idProjet%>">
                			<img src="images/assigner tache.png"> Assigner une tâche
                	</a>
                	<a class="boutton" href="../Ajouter tâche/ajouter tache.jsp?idProjet=<%= idProjet%>">
                			<img src="images/plus.png"> Ajouter une tâche
                	</a>
                </div>
                <%} %>
            </div>
            <%if(projet.getTaches() != null && projet.getTaches().size() > 0) {
            	for(Tache t : projet.getTaches()){
            		if((t.getDateFin().isBefore(LocalDate.now()) || t.getDateFin().isEqual(LocalDate.now()))&& t.getEtat().equals("en cours")){
            			projetDAO.ModifierEtatTache(t.getIdTache(), idProjet, "terminée");
            			t.setEtat("terminée");
            		}
            %>
            <div class="liste-tache">
            <div class="element-header">
                <span class="nom-element"><%= t.getNomTache()%>
                <%if(t.getDateFin().isAfter(LocalDate.now()) && t.getEtat().equals("en cours")){ %>
                	<p style="font-size:0.75rem;color:grey;font-style:italic;display:inline;">(Avant le <%=t.getDateFin()%>)</p>
                <%} %>
                </span>
                <div class="actions">
                <% if((estEtudiant && estChef || estAdmin)) {%>
                    <a class="boutton deposer" 
                    href="../Modifier l'état d'une tâche/modifier etat tache.jsp?idProjet=<%= idProjet%>&idTache=<%=t.getIdTache()%>">
                    Modifier l'etat de la tache</a>
                <%} %>
                <%
                	if(t.getEtat().equals("non commencé")){
                		bgcol = "#ffebee";textcol="red";
                	} else if(t.getEtat().equals("en cours")) {
                		bgcol = "#fff3e0";textcol="#f57c00";
                	} else {
                		bgcol = "#e8f5e9";textcol="#2e7d32";
                	}
                %>
                <%if((listeMembres.contains(P) && t.getIdMembre() == P.getId() ||
                		estEtudiant && estChef) && t.getDateFin().isAfter(LocalDate.now())
                		&& t.getEtat().equals("en cours")) { %>
                    <a class="boutton deposer" href="<%=path%>/Deposer Tache/deposer_tache.jsp?idProjet=<%=idProjet%>&idTache=<%=t.getIdTache()%>">
                    	<img src="images/deposer.png"> <!-- Déposer -->
                    </a>
                <%} %>
                    <span class="statut" style="background-color:<%= bgcol%>;color:<%= textcol%>;"><%= t.getEtat() %></span>
                </div>
             </div>
                <div class="description-tache">
				    <%= t.getDescriptionTache() != null && !t.getDescriptionTache().isEmpty()
				        ? t.getDescriptionTache() : "Aucune description n’a été fournie pour cette tâche." %>
				</div>
            </div>
            <%
            	}
            }else {
            %>
            	<p style="margin-left:20px;font-weight:600;">Ce projet n'a pas des tâches pour le moment!</p>
            <%} %>
        </section>

        <section>
            <div class="titre">La liste des participants
            <% if(estEtudiant && estChef) {%>
            <div>
            	<a class="boutton" href="<%=path%>/Demander Participer/Reception des demandes.jsp?idProjet=<%= idProjet%>" style="margin-right:10px;">
                	<img src="images/demande.png"> Demandes reçues(<%=projetDAO.nombreDemandesParticipations(idProjet)%>)
                </a>
                <a class="boutton" href="<%=path%>/Inviter membres/Inviter membre.jsp?idProjet=<%= idProjet%>">
                	<img src="images/inviter.png"> Inviter des membres
                </a>
            </div>
            <%} %>
            </div>
            <%
			Integer nbMembsupp = (Integer) ses.getAttribute("supp_membre");
		    if (nbMembsupp != null) {
					if(nbMembsupp != 0){%>
			    		<p style="color:green;text-align:center;font-weight:400;margin-bottom:10px;">Membre supprimé avec succès.</p>
			<%		}else {%>
						<p style="color:red;text-align:center;font-weight:400;margin-bottom:15px;">Erreur lors de la suppression du membre!</p>
			<%		}
			  	session.removeAttribute("supp_membre");
			}
			%>
            <div class="element">
            <% if(chef != null) {%>
                <span class="nom-element"><%= chef.getNom() + " " + chef.getPrenom() %></span>
                <span class="valeur">Chef du projet</span>
            <%}else{ %>
                	<span class="valeur-detail">Le chef de ce projet n'est plus dans notre plateforme!</span>
            <%} %>
                
            </div>
            <%for(Personne membre : listeMembres){%>
            <div class="element">
                <span class="nom-element"><%=membre.getNom() + " " + membre.getPrenom()%></span>
                <span class="valeur">Membre
                <%if((estEtudiant && estChef) || estAdmin) {%>
	                <form action="<%=path%>/SupprimerMembre" onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer cet membre?');" style="display:inline;">
				        <input type="hidden" name="idProjet" value="<%=idProjet%>">
				        <input type="hidden" name="idMembre" value="<%=membre.getId()%>">
				        <button type="submit" class="boutton supprimer">
				            <img src="images/sortir.png" alt="Supprimer">
				        </button>
				    </form>	
				<%} %>
			    </span>
            </div>
            <%} %>
        </section>
        
        <section>
            <div class="titre">La liste des documents
            <a href="../Taches deposees/taches deposees.jsp?idProjet=<%= idProjet %>" 
				style="font-size:1rem;text-decoration:none;color: #3498db;"><img src="images/transf.png">
	                 Tâches déposées
	        </a>
            </div>
            <%if(projet.getDocuments() != null && projet.getDocuments().size() > 0) {
            	for(Document d : projet.getDocuments()){
            %>
	            <div class="element">
	                <a href="<%=path %>/<%=d.getChemin()%>" target="_blank" style="text-decoration:none;"><%=d.getNom() %></a>
	                <span><strong>Déposé le: </strong><%=d.getDateStockage().format(formatter)%></span>
	            </div>
	            
            <%
            	}
            }else {
            %>
            	<p style="margin-left:20px;font-weight:600;">Ce projet n'a pas de documents pour le moment!</p>
            <%} %>
        </section>
        <div style="text-align: left; margin: 20px;">
        <%if (!estAdmin) { %>
		    <a href="<%=path%>/Projets/Projets.jsp" class="btn-retour">Retour</a>
		<%}else {%>
        	<a href="<%=path%>/Gestion des projets/Gerer les projets.jsp" class="btn-retour">Retour</a>
        <%} %>
		</div>

    </div>
</body>
</html>