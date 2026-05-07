package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import structures_DAO.PersonneDAO;

import classes.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/RechercherProjet")
public class RechercherProjet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	PersonneDAO PerDAO;
    public RechercherProjet() {
    	
    }

	public void init(ServletConfig config) throws ServletException {
		PerDAO = new PersonneDAO();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String op = request.getParameter("rechercher_projet");
		String nom = request.getParameter("valeur-recherche");
		if(op.equals("rechercher_projet")) {
			List<Projet> cherche = PerDAO.chercherProjet(nom);
			request.setAttribute("Projets_cherchés", cherche);
		}
		request.getRequestDispatcher("/Projets/Chercher Projets.jsp").forward(request, response);
	}

}
