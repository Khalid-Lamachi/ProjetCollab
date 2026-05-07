package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.PersonneDAO;

import java.io.IOException;
import java.time.LocalDate;

import classes.Personne;

@WebServlet("/GererUsersByAdmin")
public class GererUsersByAdmin extends HttpServlet {
	private static final long serialVersionUID = 1L;
	PersonneDAO personneDAO;
    public GererUsersByAdmin() {
        super();
    }
    
    
	public void init(ServletConfig config) throws ServletException {
		personneDAO = new PersonneDAO();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession ses = request.getSession();
		
		int idPers = Integer.parseInt(request.getParameter("idPersonne"));
		String type = request.getParameter("typeUser");
		String op = request.getParameter("operateur");
		int nb = 0;
		if(op.equals("supprimer")) {
			nb = personneDAO.supprimerCompte(idPers, type);
			ses.setAttribute("supp_user", nb);
			
			if(type.equals("etudiant"))
				response.sendRedirect(request.getContextPath() + "/Gerer utilisateur/Gerer etudiants.jsp");
			else
				response.sendRedirect(request.getContextPath() + "/Gerer utilisateur/Gerer professeurs.jsp");
		
		}else if(op.equals("modifier")) {
	        String Nv_nom = request.getParameter("nom");
	        String Nv_prenom = request.getParameter("prenom");
	        String Nv_email = request.getParameter("email");
	        LocalDate Nv_dateN = LocalDate.parse(request.getParameter("dateNaissance"));
	        String filiere = "", specialite = "";
	        if (type.equals("etudiant")) {
	        	filiere = request.getParameter("filiere");
	        	if(personneDAO.verifierDiffernceInfosPersonnels(idPers, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, filiere, type)) {
	        		nb = personneDAO.ModifierInfosPersonnels(idPers, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, filiere, type);
	        	}
	        } else if (type.equals("professeur")) { 
	            specialite = request.getParameter("specialite");
	            if(personneDAO.verifierDiffernceInfosPersonnels(idPers, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, specialite, type)) {
	            	nb = personneDAO.ModifierInfosPersonnels(idPers, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, specialite, type);
	            }
	            
	        }
	        ses.setAttribute("infos_changées", nb);
			response.sendRedirect(request.getContextPath() + "/Gerer utilisateur/Modifier user.jsp?idUser="+idPers+"&typeU="+type);
		}
	}

}
