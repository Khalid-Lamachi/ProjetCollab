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


@WebServlet("/EnvoyerDemande")
public class EnvoyerDemande extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
    public EnvoyerDemande() {
        super();
        
    }
    public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession ses = request.getSession();
		String op = request.getParameter("operateur");
		int idP = Integer.parseInt(request.getParameter("id_projet"));
		int idE = Integer.parseInt(request.getParameter("id_etud"));
		String type = request.getParameter("typeInv");
		int n = 0;
		if( op != null) {
			if(op.equals("participer")) {
				n = EDAO.inviter(idE, idP, type);
				ses.setAttribute("nb_lignes", n);
				response.sendRedirect(request.getContextPath() + "/Demander Participer/Demander Participer.jsp");
			}else if(op.equals("accepter")) {
				n = EDAO.accepter(idE, idP,type);
				response.sendRedirect(request.getContextPath() + "/Demander Participer/Reception des demandes.jsp?idProjet="+idP);
			}else if(op.equals("refuser")) {
				n = EDAO.refuser(idE, idP, type);
				response.sendRedirect(request.getContextPath() + "/Demander Participer/Reception des demandes.jsp?idProjet="+idP);
			}
		}
	}
}
