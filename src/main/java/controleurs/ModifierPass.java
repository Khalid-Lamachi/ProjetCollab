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

import classes.Personne;

@WebServlet("/ModifierPass")
public class ModifierPass extends HttpServlet {
	private static final long serialVersionUID = 1L;
    PersonneDAO personneDAO;
    public ModifierPass() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		personneDAO = new PersonneDAO();
	}

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String AncienPass = request.getParameter("Passwordactuel");
		String NvPass = request.getParameter("passNv");
		String type = request.getParameter("typeUser");
		int idPers = Integer.parseInt(request.getParameter("idPersonne"));
		int nb = 0;
		
		HttpSession ses = request.getSession();
		Personne P = (Personne) ses.getAttribute("userConnecté");
		
		if(P.getPassword().equals(AncienPass)) {
			nb = personneDAO.ModifierPassword(idPers, NvPass, type);
			if (nb > 0) {
			    P.setPassword(NvPass);
			    ses.setAttribute("userConnecté", P);
			}
		}else {
	        ses.setAttribute("pass_erreur", "Mot de passe actuel incorrect.");
	    }
		
		ses.setAttribute("modifier_pass", nb);
		response.sendRedirect(request.getContextPath() + "/Modifier Profile/ModifierPassword.jsp");
		
	}

}
