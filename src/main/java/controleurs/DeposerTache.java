package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import structures_DAO.ProjetDAO;
import structures_DAO.TacheDAO;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import classes.Document;
import classes.Projet;
import classes.Tache;

@WebServlet("/DeposerTache")
@MultipartConfig
public class DeposerTache extends HttpServlet {
	private static final long serialVersionUID = 1L;
	ProjetDAO projetDao;
    public DeposerTache() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		super.init(config);
		projetDao = new ProjetDAO();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession ses = request.getSession();
		Part FichierDepose = request.getPart("fileTache");
		int idP = Integer.parseInt(request.getParameter("idProjet"));
		String nomTache = request.getParameter("nomTache");
	    String descTache = request.getParameter("descTache");
	    int idMembre = Integer.parseInt(request.getParameter("idMembre"));
	    int idTache = Integer.parseInt(request.getParameter("idTache"));
		int nb = 0;
		
		Projet projet = projetDao.getProjetById(idP);
		Tache tache = TacheDAO.getTacheById(idTache);
		List<String> docs = tache.getChemins();
		String nomDossier = null;
		
		if (docs != null && !docs.isEmpty()) {
	        String chemin = docs.get(0);
	        String[] parts = chemin.split("/");
	        if (parts.length >= 2) {
	            nomDossier = parts[1];
	        }
	    }
		
		if (nomDossier == null || !(new File(getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier).exists())) {
	        nomDossier =  projet.getNomProjet().replaceAll("\\s+", "_") + "_" + Long.toString(System.currentTimeMillis(), 36);
		    File nouveauDossier = new File(getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier);
		    nouveauDossier.mkdirs();
		}
		
		String cheminAbsolu = getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier;
		File tachesDir = new File(cheminAbsolu + "/taches");
        if (!tachesDir.exists()) {
            tachesDir.mkdirs();
        }
		
        if (FichierDepose != null && FichierDepose.getSubmittedFileName() != null && FichierDepose.getSize() > 0) {
		    String TacheFileName = Paths.get(FichierDepose.getSubmittedFileName()).getFileName().toString();
		    String uniqueTacheFileName = Long.toString(System.currentTimeMillis(), 36) + "_" + TacheFileName;

		    File cahierFile = new File(tachesDir, uniqueTacheFileName);
		    try (InputStream input = FichierDepose.getInputStream()) {
		        Files.copy(input, cahierFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
		    }
		    
		    String cheminBD = "Documents/" + nomDossier + "/taches/" + uniqueTacheFileName;
		    nb = TacheDAO.DeposerTache(LocalDate.now(), cheminBD ,idP, idMembre, idTache);
		}
		ses.setAttribute("nb_lignes", nb);
        response.sendRedirect(request.getContextPath() + "/Deposer Tache/deposer_tache.jsp?idProjet=" + idP+"&idTache="+idTache);
	}

}
