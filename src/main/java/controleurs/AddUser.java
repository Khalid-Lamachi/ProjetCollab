package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.EtudiantDao;
import structures_DAO.ProfesseurDao;

import java.io.IOException;
import java.time.LocalDate;
import classes.*;

@WebServlet("/AddUser")
public class AddUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
	ProfesseurDao PDAO;
	int cpt;
    public AddUser() {
    	
    }

	public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
		PDAO = new ProfesseurDao();
		cpt = 1;
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String op = request.getParameter("boutton");
		String login = request.getParameter("log");
		String password = request.getParameter("pass");
		String TypeUser = request.getParameter("role");
		if(TypeUser.equals("etudiant")) {
			if(op.equals("connecter")) {
				if((login.equals("adminpfe") || login.equals("adminProjetCollab@gmail.com")) && password.equals("adminpfe2025")) {
					Administrateur A = new Administrateur(
							0,"projetCollab", "administrateur", "adminProjetCollab@gmail.com", 
							"adminpfe", "adminpfe2025", LocalDate.of(2000, 01, 23));
					HttpSession ses = request.getSession();
					ses.setAttribute("userConnecté", A);
					response.sendRedirect("Accueil/Accueil.jsp");
				}else {
					Etudiant E = EDAO.authentification(login, password);
					if(E != null) {
						cpt = 1;
						HttpSession ses = request.getSession();
						ses.setAttribute("userConnecté", E);
						response.sendRedirect("Accueil/Accueil.jsp");
					}
					else {
						cpt++;
						response.sendRedirect("Authentification.jsp?tentative=" + cpt);
					}
				}
			}
			else {
				String nom = request.getParameter("Nom");
				String prenom = request.getParameter("Prénom");
				String email = request.getParameter("email");
				login = nom.substring(0,3) + prenom.substring(0,3) + Long.toString(System.currentTimeMillis(), 36) + (int)(Math.random() * 100);
				String inscriptionPass = request.getParameter("insc_pass");
				LocalDate DateN = LocalDate.parse(request.getParameter("dateNaissance"));
				String filiere = request.getParameter("filieres");
				if(EDAO.inscription(nom, prenom, email, login, inscriptionPass, DateN, filiere) == 1) {
					response.sendRedirect("Authentification.jsp#connexion");
				} else {
					HttpSession ses = request.getSession();
					ses.setAttribute("messageE","Une erreur à été rencontrée lors de l'inscription");
					response.sendRedirect("Authentification.jsp#inscription");
				}
			}
		}
		else {
			if(op.equals("connecter")) {
				Professeur P = PDAO.authentification(login, password);
				if(P != null) {
					cpt = 1;
					HttpSession ses = request.getSession();
					ses.setAttribute("userConnecté", P);
					response.sendRedirect("Accueil/Accueil.jsp");
				}
				else {
					cpt++;
					response.sendRedirect("Authentification.jsp?tentative=" + cpt);
				}
			}else {
				String nom = request.getParameter("Nom");
				String prenom = request.getParameter("Prénom");
				String email = request.getParameter("email");
				login = nom.substring(0,3) + prenom.substring(0,3) + Long.toString(System.currentTimeMillis(), 36) + (int)(Math.random() * 100);
				String inscriptionPass = request.getParameter("insc_pass");
				LocalDate DateN = LocalDate.parse(request.getParameter("dateNaissance"));
				String specialite = request.getParameter("specialite");
				if(PDAO.inscription(nom, prenom, email, login, inscriptionPass, DateN, specialite) == 1) {
					response.sendRedirect("Authentification.jsp#connexion");
				} else {
					HttpSession ses = request.getSession();
					ses.setAttribute("messageE","Une erreur à été rencontrée lors de l'inscription");
					response.sendRedirect("Authentification.jsp#inscription");
				}
			}
		}
		

	}
}
