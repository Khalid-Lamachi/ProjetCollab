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

@WebServlet("/AssignerTache")
public class AssignerTache extends HttpServlet {
	private static final long serialVersionUID = 1L;
    EtudiantDao EDAO;
    public AssignerTache() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int idTache = Integer.parseInt(request.getParameter("tache_assignée"));
		int idMembre = Integer.parseInt(request.getParameter("membre_assignée"));
		int idProjet = Integer.parseInt(request.getParameter("id_projet"));
		int nb = 0;
		
		nb = EDAO.assignerTache(idTache, idMembre);
		
		HttpSession ses = request.getSession();
		ses.setAttribute("assignation", nb);
		response.sendRedirect(request.getContextPath() + "/Assigner une tache/Assigner tache.jsp?idProjet="+idProjet);
	}

}
