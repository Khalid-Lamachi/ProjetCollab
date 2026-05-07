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

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Collection;
import java.util.stream.Collectors;

@WebServlet("/AjouterProjet")
@MultipartConfig
public class AjouterProjet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	EtudiantDao EDAO;
	ProjetDAO ProjetDAO;
	
    public AjouterProjet() {
        super();
    }

	public void init(ServletConfig config) throws ServletException {
		EDAO = new EtudiantDao();
		ProjetDAO = new ProjetDAO();
		super.init(config);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String nomProjet = request.getParameter("nomProjet");
		LocalDate dateFin = LocalDate.parse(request.getParameter("date_fin"));
		String filiere = request.getParameter("filiere");
		String description = request.getParameter("description");
		int idChef = Integer.parseInt(request.getParameter("id_chef"));
		
		int idP = EDAO.ajouterProjet(nomProjet, dateFin, filiere, description, idChef);
		
		if(idP != -1) {
			Collection<Part> doc_principauxParts = request.getParts().stream()
					.filter(part -> "documents-principaux".equals(part.getName()) && part.getSubmittedFileName() != null)
				    .collect(Collectors.toList());
			
			Collection<Part> imagesParts = request.getParts().stream()
				    .filter(part -> "images".equals(part.getName()) && part.getSubmittedFileName() != null)
				    .collect(Collectors.toList());

			Part cahierCharges = request.getPart("cahier-charges");
			Part plann = request.getPart("planning");
			Collection<Part> Autres_docParts = request.getParts().stream()
				    .filter(part -> "autres".equals(part.getName()) && part.getSubmittedFileName() != null)
				    .collect(Collectors.toList());
			
			String uploadPath = getServletContext().getRealPath("/") + "Documents";
			
			File uploadDir = new File(uploadPath);
	        if (!uploadDir.exists()) {
	            uploadDir.mkdirs();
	        }
	        String uniqueNomProjet = nomProjet.replaceAll("\\s+", "_")+ "_" + Long.toString(System.currentTimeMillis(), 36);
		    String projetFolder = uploadPath + File.separator + uniqueNomProjet ;
			new File(projetFolder).mkdirs();
			
			for(Part filePart : doc_principauxParts) {
				if (filePart != null && filePart.getSize() > 0) {
		            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
		            String uniquefileName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;
	
		            File docfile = new File(projetFolder, uniquefileName);
		            try (InputStream input = filePart.getInputStream()) {
		                Files.copy(input, docfile.toPath(), StandardCopyOption.REPLACE_EXISTING);
		            }
		            
		            String cheminfichier = "Documents/" + uniqueNomProjet + "/" + uniquefileName;;
		            
		            ProjetDAO.insererDocument("document principal", cheminfichier, LocalDateTime.now(), idP);
				}
			}
			
			File DossierImages = new File(projetFolder + File.separator + "images");
			DossierImages.mkdirs();
			
			for(Part filePart : imagesParts) {
				if (filePart != null && filePart.getSize() > 0) {
		            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
		            String uniqueImgName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;
	
		            File imageFile = new File(DossierImages, uniqueImgName);
		            try (InputStream input = filePart.getInputStream()) {
		                Files.copy(input, imageFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
		            }
		            
		            String cheminImage = "Documents/" + uniqueNomProjet + "/images/" + uniqueImgName;;
		            
		            ProjetDAO.insererDocument("image", cheminImage, LocalDateTime.now(), idP);
				}
			}
			
			if (cahierCharges != null && cahierCharges.getSubmittedFileName() != null && cahierCharges.getSize() > 0) {
			    String cahierFileName = Paths.get(cahierCharges.getSubmittedFileName()).getFileName().toString();
			    String uniqueCahierFileName = Long.toString(System.currentTimeMillis(), 36) + "_" + cahierFileName;

			    File cahierFile = new File(projetFolder, uniqueCahierFileName);
			    try (InputStream input = cahierCharges.getInputStream()) {
			        Files.copy(input, cahierFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
			    }

			    String cheminCahier = "Documents/" + uniqueNomProjet + "/" + uniqueCahierFileName;
			    ProjetDAO.insererDocument("cahier des charges", cheminCahier, LocalDateTime.now(), idP);
			}
			
			if (plann != null && plann.getSubmittedFileName() != null && plann.getSize() > 0) {
			    String planningFileName = Paths.get(plann.getSubmittedFileName()).getFileName().toString();
			    String uniquePlanningFileName = Long.toString(System.currentTimeMillis(), 36) + "_" + planningFileName;

			    File planningFile = new File(projetFolder, uniquePlanningFileName);
			    try (InputStream input = plann.getInputStream()) {
			        Files.copy(input, planningFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
			    }

			    String cheminPlanning = "Documents/" + uniqueNomProjet + "/" + uniquePlanningFileName;
			    ProjetDAO.insererDocument("planning", cheminPlanning, LocalDateTime.now(), idP);
			}
			
			for(Part filePart : Autres_docParts) {
				if (filePart != null && filePart.getSize() > 0) {
		            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
		            String uniquefileName = Long.toString(System.currentTimeMillis(), 36) + "_" + fileName;
	
		            File autreDocfile = new File(projetFolder, uniquefileName);
		            try (InputStream input = filePart.getInputStream()) {
		                Files.copy(input, autreDocfile.toPath(), StandardCopyOption.REPLACE_EXISTING);
		            }
		            
		            String cheminfichier = "Documents/" + uniqueNomProjet + "/" + uniquefileName;
		            
		            ProjetDAO.insererDocument("autre", cheminfichier, LocalDateTime.now(), idP);
				}
			}
		}
			
		request.setAttribute("nb_lignes", idP);
		request.getRequestDispatcher("Creer projet/ajouter projet.jsp").forward(request, response);
	
	}

}

