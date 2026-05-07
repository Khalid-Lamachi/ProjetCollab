package controleurs;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import structures_DAO.EtudiantDao;
import structures_DAO.ProjetDAO;

import classes.*;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;
import java.util.Collection;

@WebServlet("/modifierProjet")
@MultipartConfig
public class modifierProjet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	ProjetDAO projetDao;
	EtudiantDao EDAO;
    
    public modifierProjet() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		projetDao = new ProjetDAO();
		EDAO = new EtudiantDao();
		super.init(config);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String Nv_nomProjet = request.getParameter("nomProjet");
		LocalDate Nv_dateFin = LocalDate.parse(request.getParameter("date_fin"));
		
		System.out.println("Date reçue : " + request.getParameter("dateProjet"));
		
		String Nv_filiere = request.getParameter("filiere");
		String Nv_description = request.getParameter("description");
		int idP = Integer.parseInt(request.getParameter("id_projet"));
		int nb = 0;
		int nb_docs_inserees = 0;
		if(projetDao.verifierDiffernceInfos(Nv_nomProjet, Nv_dateFin, Nv_filiere, Nv_description, idP)) {
			nb = EDAO.ModifierInfosProjet(Nv_nomProjet, Nv_dateFin, Nv_filiere, Nv_description, idP);
		}
		
		Projet projet = projetDao.getProjetById(idP);
		List<Document> docs = projet.getDocuments();
		String nomDossier = null;
		
		if (docs != null && !docs.isEmpty()) {
	        String chemin = docs.get(0).getChemin();
	        String[] parts = chemin.split("/");
	        if (parts.length >= 2) {
	            nomDossier = parts[1];
	        }
	    }
		
		if (nomDossier == null || !(new File(getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier).exists())) {
		    nomDossier = Nv_nomProjet.replaceAll("\\s+", "_") + "_" + Long.toString(System.currentTimeMillis(), 36);
		    File nouveauDossier = new File(getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier);
		    nouveauDossier.mkdirs();
		}
		
		String projetFolder = getServletContext().getRealPath("/") + "Documents" + File.separator + nomDossier;

	    Collection<Part> doc_principauxParts = request.getParts().stream()
	        .filter(part -> "documents-principaux".equals(part.getName()) && part.getSubmittedFileName() != null)
	        .collect(Collectors.toList());

	    Collection<Part> imagesParts = request.getParts().stream()
	        .filter(part -> "images".equals(part.getName()) && part.getSubmittedFileName() != null)
	        .collect(Collectors.toList());

	    Part cahierCharges = request.getPart("cahier-charges");
	    Part plann = request.getPart("planning");

	    Collection<Part> autresParts = request.getParts().stream()
	        .filter(part -> "autres".equals(part.getName()) && part.getSubmittedFileName() != null)
	        .collect(Collectors.toList());
		
	    for (Part filePart : doc_principauxParts) {
	        if (filePart.getSize() > 0) {
	            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
	            String uniqueName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;

	            File file = new File(projetFolder, uniqueName);
	            try (InputStream input = filePart.getInputStream()) {
	                Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
	            }

	            String chemin = "Documents/" + nomDossier + "/" + uniqueName;
	            ProjetDAO.insererDocument("document principal", chemin, LocalDateTime.now(), idP);
	            nb_docs_inserees++;
	        }
	    }
	    
	    if (!imagesParts.isEmpty()) {
	        File dossierImages = new File(projetFolder + File.separator + "images");
	        if (!dossierImages.exists()) dossierImages.mkdirs();

	        for (Part filePart : imagesParts) {
	            if (filePart.getSize() > 0) {
	                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
	                String uniqueName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;

	                File file = new File(dossierImages, uniqueName);
	                try (InputStream input = filePart.getInputStream()) {
	                    Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
	                }

	                String chemin = "Documents/" + nomDossier + "/images/" + uniqueName;
	                ProjetDAO.insererDocument("image", chemin, LocalDateTime.now(), idP);
	                nb_docs_inserees++;
	            }
	        }
	    }
		
	    if (cahierCharges != null && cahierCharges.getSubmittedFileName() != null && cahierCharges.getSize() > 0) {
	        String fileName = Paths.get(cahierCharges.getSubmittedFileName()).getFileName().toString();
	        String uniqueName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;

	        File file = new File(projetFolder, uniqueName);
	        try (InputStream input = cahierCharges.getInputStream()) {
	            Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
	        }

	        String chemin = "Documents/" + nomDossier + "/" + uniqueName;
	        ProjetDAO.insererDocument("cahier des charges", chemin, LocalDateTime.now(), idP);
	        nb_docs_inserees++;
	    }

	    if (plann != null && plann.getSubmittedFileName() != null && plann.getSize() > 0) {
	        String fileName = Paths.get(plann.getSubmittedFileName()).getFileName().toString();
	        String uniqueName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;

	        File file = new File(projetFolder, uniqueName);
	        try (InputStream input = plann.getInputStream()) {
	            Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
	        }

	        String chemin = "Documents/" + nomDossier + "/" + uniqueName;
	        ProjetDAO.insererDocument("planning", chemin, LocalDateTime.now(), idP);
	        nb_docs_inserees++;
	    }
	    
	    for (Part filePart : autresParts) {
	        if (filePart.getSize() > 0) {
	            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
	            String uniqueName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;

	            File file = new File(projetFolder, uniqueName);
	            try (InputStream input = filePart.getInputStream()) {
	                Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
	            }

	            String chemin = "Documents/" + nomDossier + "/" + uniqueName;
	            ProjetDAO.insererDocument("autre", chemin, LocalDateTime.now(), idP);
	            nb_docs_inserees++;
	        }
	    }
		
		request.setAttribute("nb_lignes", nb);
		request.setAttribute("nb_docs", nb_docs_inserees);
		request.getRequestDispatcher("Modifier Projet/modifier projet.jsp?idProjet="+idP).forward(request, response);
	}

}
