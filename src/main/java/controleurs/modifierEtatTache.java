package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import structures_DAO.ProjetDAO;

import java.io.IOException;

@WebServlet("/modifierEtatTache")
public class modifierEtatTache extends HttpServlet {
	private static final long serialVersionUID = 1L;
	ProjetDAO projetDAO;
    public modifierEtatTache() {
        super();
    }
    
    public void init(ServletConfig config) throws ServletException {
		projetDAO = new ProjetDAO();
	}
    
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String NvEtat = request.getParameter("NouvelleEtat");
		int idP = Integer.parseInt(request.getParameter("id_projet"));
		int idT = Integer.parseInt(request.getParameter("id_tache"));
		
		int nb = projetDAO.ModifierEtatTache(idT, idP, NvEtat);
		request.setAttribute("nb_lignes", nb);
		request.getRequestDispatcher("/Modifier l'état d'une tâche/modifier etat tache.jsp?idProjet="+idP+"&idTache="+idT).forward(request, response);
	}

}
