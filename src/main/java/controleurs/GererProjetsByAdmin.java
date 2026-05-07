package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import structures_DAO.EtudiantDao;
import structures_DAO.ProjetDAO;

import java.io.File;
import java.io.IOException;
import java.util.List;

import classes.Document;
import classes.Projet;

@WebServlet("/GererProjetsByAdmin")
public class GererProjetsByAdmin extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
	ProjetDAO projetDAO;
    public GererProjetsByAdmin() {
        super();
    }
    
    public void init(ServletConfig config) throws ServletException {
    	EDAO = new EtudiantDao();
        projetDAO = new ProjetDAO();
	}
    
    private void supprimerDossierRecursivement(File dossier) {
        if (dossier.isDirectory()) {
            for (File f : dossier.listFiles()) {
                supprimerDossierRecursivement(f);
            }
        }
        dossier.delete();
    }

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int idP = Integer.parseInt(request.getParameter("idProjet"));
		Projet p = projetDAO.getProjetById(idP);
		List<Document> documents = p.getDocuments();
		int nb = 0;
		
		if (documents != null && !documents.isEmpty()) {
			String chemin_relatif = p.getDocuments().get(0).getChemin();
			
			int firstSlash = chemin_relatif.indexOf("/");
		    int secondSlash = chemin_relatif.indexOf("/", firstSlash + 1);
	
		    String dossierProjetRelatif;
		    dossierProjetRelatif = chemin_relatif.substring(0, secondSlash);
		    
		    String dossierProjetAbsolu = getServletContext().getRealPath("/") + dossierProjetRelatif;
	
			for(Document d : p.getDocuments()) {
				chemin_relatif = d.getChemin();
				String cheminAbsolu = getServletContext().getRealPath("/") + chemin_relatif;
	
				File fichier = new File(cheminAbsolu);
				if (fichier.exists()) {
				    boolean supprimé = fichier.delete();
				    if(supprimé) {
				    	EDAO.SupprimerDocument(d.getId(), idP);
				    }
				}
			}
			
			File dossierImages = new File(dossierProjetAbsolu + File.separator + "images");
		    if (dossierImages.exists() && dossierImages.isDirectory()) {
		        supprimerDossierRecursivement(dossierImages);
		    }
			
		    File dossierProjet = new File(dossierProjetAbsolu);
		    if (dossierProjet.exists() && dossierProjet.isDirectory()) {
		        dossierProjet.delete();
		    }
		}
	
			nb = EDAO.SupprimerProjet(idP);
			HttpSession ses = request.getSession();
			ses.setAttribute("nb_projets_supprimes", nb);
			response.sendRedirect(request.getContextPath() + "/Gestion des projets/Gerer les projets.jsp");
		
	}
}
