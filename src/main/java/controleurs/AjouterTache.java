package controleurs;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import structures_DAO.ProjetDAO;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/AjouterTache")
@MultipartConfig
public class AjouterTache extends HttpServlet {
	private static final long serialVersionUID = 1L;
	ProjetDAO ProjetDAO;
	
    public AjouterTache() {
    	super();
    }
    
    public void init() throws ServletException {
		ProjetDAO = new ProjetDAO();
	}
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String nomT = request.getParameter("nomTache");
		LocalDate dateFin = LocalDate.parse(request.getParameter("dateFin"));
		String description = request.getParameter("description");
		String etat = request.getParameter("etatTache");
		int idP = Integer.parseInt(request.getParameter("id_projet"));
		int nb = ProjetDAO.ajouterTache(nomT, dateFin, description, etat, idP);
		
		request.setAttribute("nb_lignes", nb);
		request.getRequestDispatcher("Ajouter tâche/ajouter tache.jsp?idProjet="+idP).forward(request, response);
	}

}
