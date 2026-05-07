package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.EtudiantDao;

import java.io.File;
import java.io.IOException;

@WebServlet("/SupprimerDoc")
public class SupprimerDoc extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
    public SupprimerDoc() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
		super.init(config);
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String chemin_relatif = request.getParameter("chemindoc"); 
		int idP = Integer.parseInt(request.getParameter("idProjet"));
		int idD = Integer.parseInt(request.getParameter("idDoc"));
		
		String cheminAbsolu = getServletContext().getRealPath("/") + chemin_relatif;

		File fichier = new File(cheminAbsolu);
		int nb = 0;
		if (fichier.exists()) {
		    boolean supprimé = fichier.delete();
		    if(supprimé) {
		    	nb = EDAO.SupprimerDocument(idD, idP);
		    }
		}
		HttpSession ses = request.getSession();
		ses.setAttribute("nb_docs_supprimes", nb);
		response.sendRedirect(request.getContextPath() + "/Modifier Projet/modifier projet.jsp?idProjet=" + idP);
	}

}
