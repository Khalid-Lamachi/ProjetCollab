package classes;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class Projet {
	private int idProjet;
	private String nomProjet;
	private LocalDate dateFin;
	private String filiere;
	private String description;
	private int idChef;
	private List<Document> documents;
	private List<Tache> taches;
	
	public Projet() {
		documents = new ArrayList<>();
		taches = new ArrayList<>();
	}
	public Projet(int idProjet, String nomProjet, LocalDate dateFin, String filiere, String description, int idChef) {
		this.idProjet = idProjet;
		this.nomProjet = nomProjet;
		this.dateFin = dateFin;
		this.filiere = filiere;
		this.description = description;
		this.idChef = idChef;
		documents = new ArrayList<>();
		taches = new ArrayList<>();
	}
	public Projet(int idProjet, String nomProjet, LocalDate dateFin, String filiere, String description, int idChef,
			List<Document> documents, List<Tache> taches) {
		this.idProjet = idProjet;
		this.nomProjet = nomProjet;
		this.dateFin = dateFin;
		this.filiere = filiere;
		this.description = description;
		this.idChef = idChef;
		this.documents = new ArrayList<>(documents);
		this.taches = new ArrayList<>();
	}
	
	public int getIdProjet() {
		return idProjet;
	}
	public void setIdProjet(int idProjet) {
		this.idProjet = idProjet;
	}
	public String getNomProjet() {
		return nomProjet;
	}
	public void setNomProjet(String nomProjet) {
		this.nomProjet = nomProjet;
	}
	public LocalDate getDateFin() {
		return dateFin;
	}
	public void setDateFin(LocalDate dateFin) {
		this.dateFin = dateFin;
	}
	public String getFiliere() {
		return filiere;
	}
	public void setFiliere(String filiere) {
		this.filiere = filiere;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public int getIdChef() {
		return idChef;
	}
	public void setIdChef(int idChef) {
		this.idChef = idChef;
	}
	public List<Document> getDocuments() {
		return documents;
	}
	public void setDocuments(List<Document> documents) {
		this.documents = new ArrayList<>(documents);
	}
	public List<Tache> getTaches() {
		return taches;
	}
	public void setTaches(List<Tache> taches) {
		this.taches = new ArrayList<>(taches);
	}
	
	@Override
	public String toString() {
		return "Projet [idProjet=" + idProjet + ", nomProjet=" + nomProjet + ", dateFin=" + dateFin + ", filiere="
				+ filiere + ", description=" + description + ", idChef=" + idChef + ", documents=" + documents
				+ ", taches=" + taches + "]";
	}
	
	
}
