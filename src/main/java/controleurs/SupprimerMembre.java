package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.EtudiantDao;

import java.io.IOException;

@WebServlet("/SupprimerMembre")
public class SupprimerMembre extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
    public SupprimerMembre() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int idMembre = Integer.parseInt(request.getParameter("idMembre"));
		int idProjet = Integer.parseInt(request.getParameter("idProjet"));
		int nb = 0;
		
		nb = EDAO.supprimerMembre(idMembre, idProjet);
		
		HttpSession ses = request.getSession();
		ses.setAttribute("supp_membre", nb);
		response.sendRedirect(request.getContextPath() + "/Gerer Projet/Gerer projet.jsp?idProjet="+idProjet);
	}
}
