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

@WebServlet("/SupprimerCompte")
public class SupprimerCompte extends HttpServlet {
	private static final long serialVersionUID = 1L;
	PersonneDAO personneDAO;
    public SupprimerCompte() {
        super();
    }
    
	public void init(ServletConfig config) throws ServletException {
		personneDAO = new PersonneDAO();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int idPers = Integer.parseInt(request.getParameter("idPersonne"));
		String type = request.getParameter("typeUser");
		int nb = 0;
		
		nb = personneDAO.supprimerCompte(idPers, type);
		
		HttpSession ses = request.getSession();
		ses.setAttribute("supp_compte", nb);
		
		if(nb != 0) {
			response.setContentType("text/html;charset=UTF-8");
		    response.getWriter().println("<script>window.top.location.href='" + request.getContextPath() + "/Authentification.jsp';</script>");
		} else {
			response.sendRedirect(request.getContextPath() + "/Page profil/Profil.jsp");
		}
		
	}

}
