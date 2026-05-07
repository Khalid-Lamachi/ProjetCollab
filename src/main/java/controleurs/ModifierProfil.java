package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.*;

import java.io.IOException;
import java.time.LocalDate;

import classes.Personne;

@WebServlet("/ModifierProfil")
public class ModifierProfil extends HttpServlet {
	private static final long serialVersionUID = 1L;
	PersonneDAO personneDAO;
	EtudiantDao EDAO;
	ProfesseurDao profDAO;
    
    public ModifierProfil() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		personneDAO = new PersonneDAO();
		EDAO = new EtudiantDao();
		profDAO = new ProfesseurDao();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession ses = request.getSession();
		int id = Integer.parseInt(request.getParameter("idUser"));
        String Nv_nom = request.getParameter("nom");
        String Nv_prenom = request.getParameter("prenom");
        String Nv_email = request.getParameter("email");
        LocalDate Nv_dateN = LocalDate.parse(request.getParameter("dateNaissance"));
        String TypeUser = request.getParameter("type");
        String filiere = "", specialite = "";
        int nb = 0;
        if (TypeUser.equals("etudiant")) {
        	filiere = request.getParameter("filiere");
        	if(personneDAO.verifierDiffernceInfosPersonnels(id, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, filiere, TypeUser)) {
        		nb = personneDAO.ModifierInfosPersonnels(id, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, filiere, TypeUser);
        		if(nb != 0) {
	                Personne P;
	            	P = EDAO.getEtudiantById(id);
	            	ses.removeAttribute("userConnecté");
	        		ses.setAttribute("userConnecté", P);
        		}
        	}
        } else if (TypeUser.equals("professeur")) { 
            specialite = request.getParameter("specialite");
            if(personneDAO.verifierDiffernceInfosPersonnels(id, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, specialite, TypeUser)) {
            	nb = personneDAO.ModifierInfosPersonnels(id, Nv_nom, Nv_prenom, Nv_email, Nv_dateN, specialite, TypeUser);
            	if(nb != 0) {
	                Personne P;
	            	P = profDAO.getProfesseurById(id);
	            	ses.removeAttribute("userConnecté");
	        		ses.setAttribute("userConnecté", P);
            	}
            }
            
        }
        
		ses.setAttribute("infos_changées", nb);
		response.sendRedirect(request.getContextPath() + "/Modifier Profile/ModifierP.jsp");
	}

}
