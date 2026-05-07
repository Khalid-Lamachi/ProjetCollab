package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.ProfesseurDao;

import java.io.IOException;

@WebServlet("/EvaluerProjet")
public class EvaluerProjet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	ProfesseurDao profDAO;
    public EvaluerProjet() {
    	super();
    }

	public void init(ServletConfig config) throws ServletException {
		profDAO = new ProfesseurDao();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Float note = Float.parseFloat(request.getParameter("noteProjet"));
		int idProf = Integer.parseInt(request.getParameter("idProf"));
		int idProjet = Integer.parseInt(request.getParameter("idProjet"));
		int nb = 0;
		nb = profDAO.EvaluerProjet(note, idProjet, idProf);
		
		HttpSession ses = request.getSession();
		ses.setAttribute("evaluation_projet", nb);
		response.sendRedirect(request.getContextPath() + "/Gerer Projet/Gerer projet.jsp?idProjet="+idProjet);
	}

}
