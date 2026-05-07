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

@WebServlet("/AjouterCommentaire")
public class AjouterCommentaire extends HttpServlet {
	private static final long serialVersionUID = 1L;
	PersonneDAO PersDAO;
	
    public AjouterCommentaire() {
        super();
    }
    
	public void init(ServletConfig config) throws ServletException {
		PersDAO = new PersonneDAO();
	}
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int idPersonne = Integer.parseInt(request.getParameter("idPersonne"));
		int idProjet = Integer.parseInt(request.getParameter("idProjet"));
		String TypeU = request.getParameter("TypeAuteur");
		String contenu = request.getParameter("texteCommentaire");
		int nb = 0;
		nb = PersDAO.AjouterCommentaire(contenu, idProjet, idPersonne, TypeU);
				
		HttpSession ses = request.getSession();
		ses.setAttribute("commentaire_ajouté", nb);
		response.sendRedirect(request.getContextPath() + "/Ajouter commentaire/Ajouter commentaire.jsp?idProjet="+idProjet);
	}

}
