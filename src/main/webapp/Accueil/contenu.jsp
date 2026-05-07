<%@page import="java.io.PrintWriter"%>
<%@page import="classes.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession();
	if(ses.getAttribute("userConnecté") == null){
		ses.setAttribute("SessionE", "Votre session a expiré. Veuillez vous reconnecter.");
	    response.setContentType("text/html");
	    out.println("<script type='text/javascript'>");
	    out.println("top.location.href = '" + request.getContextPath() + "/Authentification.jsp';");
	    out.println("</script>");
	    return;
	}
	Personne P = (Personne) ses.getAttribute("userConnecté");
	
	String typeUser = "";
	if(P instanceof Etudiant) {
		typeUser = "etudiant";
	}else {
		typeUser = "professeur";
	}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <%
    	String path = request.getContextPath();
	%>
    <link rel="stylesheet" href="contenu.css">
</head>
<body>
    <main>
        <section class="bienvenue">
            <h2>Bienvenue sur ProjetCollab</h2>
            <p>La plateforme de collaboration conçue spécialement pour les étudiants. Gérez vos projets, 
                assignez des tâches et suivez l'évolution de votre travail de façon simple et efficace.</p>
            <%if(typeUser.equals("etudiant")) {%>
            	<a href="<%= path %>/Creer projet/ajouter projet.jsp" class="boutton">Commencer un projet</a>
            <%} else { %>
            	<a href="<%= path %>/Projets/Projets.jsp" class="boutton">Consulter un projet</a>
            <%} %>
        </section>

        <div class="fonctionalités">
            <div class="fonction">
                <h3>Créer & Gérer des Projets</h3>
                <p>Organisez facilement vos projets d'études avec notre interface intuitive. Créez des étapes, définissez des objectifs et gardez tout à portée de main.</p>
            </div>
            <div class="fonction">
                <h3>Assigner des Tâches</h3>
                <p>Distribuez le travail entre les membres de votre équipe. Communiquez clairement les responsabilités et les attentes pour chaque partie du projet.</p>
            </div>
            <div class="fonction">
                <h3>Suivi d'Évolution</h3>
                <p>Visualisez la progression de votre projet avec des dates de début et de fin. Restez dans les délais et identifiez rapidement les retards potentiels.</p>
            </div>
        </div>
    </main>
    

    <section id="a-propos">
        <div class="header">
            <h2>À propos de ProjetCollab</h2>
            <p>Découvrez notre histoire et notre mission</p>
        </div>
        <div class="contenu-propos">
            <div class="text-propos">
                <p>ProjetCollab est une plateforme de gestion de projets collaborative conçue pour simplifier la coordination d'équipe 
                    et optimiser la réalisation de vos projets. Notre solution offre une interface intuitive et des outils puissants pour
                    gérer efficacement vos tâches, ressources et communications.</p>
                <h3>Notre but:</h3>
                <p>Faciliter la collaboration entre les équipes, quelle que soit leur taille ou leur localisation, en fournissant une solution 
                    complète, accessible et performante pour la gestion de projets.</p>
                <h3>Notre vision:</h3>
                <p>Devenir la référence en matière de gestion de projets collaboratifs en offrant des outils innovants qui s'adaptent aux besoins 
                    spécifiques de chaque organisation, tout en maintenant une grande simplicité d'utilisation.</p>
                <ul class="liste-propos">
                    <li>Interface intuitive adaptée à tous les niveaux d'expertise</li>
                    <li>Outils puissants pour une gestion de projet efficace</li>
                    <li>Support réactif et documentation complète</li>
                    <li>Mises à jour régulières basées sur vos retours</li>
                </ul>
            </div>
            <img src="images/team.png" class="image-propos ">
        </div>
        <div class="partie-groupe">
            <h3 style="text-align: center; margin: 40px 0 20px;">Notre équipe</h3>
            <div class="groupe-grid">
                <div class="membre-groupe">
                    <img src="images/membre.png">
                    <h3>Khalid Lamachi</h3>
                    <p>étudiant 3ème année SMI</p>
                </div>
                <div class="membre-groupe">
                    <img src="images/membre.png">
                    <h3>Jad Moulim</h3>
                    <p>étudiant 3ème année SMI</p>
                </div>
                <div class="membre-groupe">
                    <img src="images/membre.png">
                    <h3>Youssef Sabri</h3>
                    <p>étudiant 3ème année SMI</p>
                </div>
            </div>
        </div>
    </section>

    <section id="aide">
        <div class="header">
            <h2>Centre d'aide</h2>
            <p>Trouvez les réponses à vos questions et apprenez à utiliser ProjetCollab</p>
            <img src="images/question.png" width="400px" height="400px">
        </div>
        
        <div class="Questions-conteneur">
            <div class="Question-carte">
                <div class="question">Comment créer un nouveau projet ?</div>
                <div class="réponse">
                    <p>Pour créer un nouveau projet, suivez ces étapes :</p>
                    <ol>
                        <li>Cliquez sur "Ajouter projet" dans le menu latéral</li>
                        <li>Remplissez les informations requises (nom, description, date de début, etc.)</li>
                        <li>Ajoutez des documents à votre projet si nécessaire</li>
                        <li>Cliquez sur "Créer le projet"</li>
                    </ol>
                    <p>Votre projet est maintenant créé et vous pouvez commencer à ajouter des tâches !</p>
                </div>
            </div>
            
            <div class="Question-carte">
			    <div class="question">Comment gérer les tâches dans un projet ?</div>
			    <div class="réponse">
			        <p>Pour gérer les tâches d’un projet :</p>
			        <ol>
			            <li>Accédez à votre projet via le menu "Liste des projets > Gérer mon projet"</li>
			            <li>Cliquez sur l’onglet "Ajouter tâches"</li>
			            <li>Ajoutez une nouvelle tâche en précisant le nom, la description, la date limite et l'état courante de la tâche.</li>
			            <li>Utilisez les options "Modifier l'état de la tâche" ou "Supprimer" pour mettre à jour les tâches</li>
			        </ol>
			        <p>Vous pouvez suivre l’avancement de chaque tâche avec un indicateur de progression.</p>
			    </div>
			</div>

            <div class="Question-carte">
                <div class="question">Comment ajouter des membres à mon équipe ?</div>
                <div class="réponse">
                    <p>Pour ajouter des membres à votre équipe de projet :</p>
                    <ol>
                        <li>Accédez au projet concerné à travers Gérer projet</li>
                        <li>Cliquez sur "Ajouter un membre"</li>
                        <li>Chercher le nom du nouveau membre</li>
                        <li>Cliquez sur "Inviter"</li>
                    </ol>
                    <p>Votre projet est maintenant créé et vous pouvez commencer à ajouter des tâches !</p>
                </div>
            </div>
            
            <div class="Question-carte">
			    <div class="question">Comment modifier ou supprimer un projet ?</div>
			    <div class="réponse">
			        <p>Pour modifier ou supprimer un projet :</p>
			        <ol>
			            <li>Accédez à votre projet</li>
			            <li>Sélectionnez "Modifier" pour changer les informations</li>
			            <li>Sélectionnez "Supprimer" pour retirer définitivement le projet</li>
			        </ol>
			        <p>Attention : La suppression est irréversible.</p>
			    </div>
			</div>
			
            <div class="Question-carte">
			    <div class="question">Comment mettre à jour les informations de mon profil ?</div>
			    <div class="réponse">
			        <p>Pour modifier votre profil :</p>
			        <ol>
			            <li>Cliquez sur votre nom en haut à droite</li>
			            <li>Sélectionnez "Modifier mon profil"</li>
			            <li>Modifiez les champs souhaités (nom, mot de passe, etc.)</li>
			            <li>Cliquez sur "Enregistrer"</li>
			        </ol>
			        <p>Vos nouvelles informations seront prises en compte immédiatement.</p>
			    </div>
			</div>

        </div>
    </section>


    <footer id="contact">
        <div class="contact-header">
            <h2>Contactez-nous</h2>
            <p>Une question ou un commentaire ? Nous sommes là pour vous aider !</p>
        </div>
        
        <div class="contact-conteneur">
            <div class="contact-info">
                <h3>Nos coordonnées</h3>
                <div class="contact-methode">
                    <div class="contact-icon"><img src="images/adresse.png"></div>
                    <div class="details-contact">
                        <h4>Adresse</h4>
                        <p>Bd Commandant Driss Al Harti,</p>
                        <p>Casablanca 20670, Maroc</p>
                    </div>
                </div>
                
                <div class="contact-methode">
                    <div class="contact-icon"><img src="images/email.png"></div>
                    <div class="details-contact">
                        <h4>Email</h4>
                        <p>projetcollab@gmail.com</p>
                        <p>support@gmail.com</p>
                    </div>
                </div>
                
                <div class="contact-methode">
                    <div class="contact-icon"><img src="images/phone.png"></div>
                    <div class="details-contact">
                        <h4>Téléphone</h4>
                        <p>+212 7 05 44 91 36</p>
                        <p>Du lundi au vendredi, 9h-18h</p>
                    </div>
                </div>
                
                <div class="contact-methode">
                    <div class="contact-icon"><img src="images/chat.png"></div>
                    <div class="details-contact">
                        <h4>Chat en direct</h4>
                        <p>Disponible 24/7 sur notre plateforme</p>
                    </div>
                </div>
            </div>
            
            <div class="contact-formulaire">
                <h3>Envoyez-nous un message</h3>
                <form action="#" method="POST">
                    <div class="groupe">
                        <label for="name">Nom complet</label>
                        <input type="text" id="name" name="name" class="form-valeur" required>
                    </div>
                    
                    <div class="groupe">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" class="form-valeur" required>
                    </div>
                    
                    <div class="groupe">
                        <label for="subject">Sujet</label>
                        <input type="text" id="subject" name="subject" class="form-valeur" required>
                    </div>
                    
                    <div class="groupe">
                        <label for="message">Message</label>
                        <textarea id="message" name="message" class="form-valeur" oninput="autotext(this)" required></textarea>
                    </div>
                    
                    <button type="submit" class="submit-btn">Envoyer le message</button>
                </form>
            </div>
        </div>
    </footer>
   
<script src="contenu.js"></script>
</body>
</html>