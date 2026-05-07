package classes;

import java.time.LocalDateTime;

public class Commentaire {
	private int idC;
	private String contenu; 
	private LocalDateTime dateC;
	private int idProjet, idAuteur;
	private String typeAuteur;
	
	public Commentaire() {
		
	}
	public Commentaire(int idC, String contenu, LocalDateTime dateC, int idProjet, int idAuteur, String typeAuteur) {
		super();
		this.idC = idC;
		this.contenu = contenu;
		this.dateC = dateC;
		this.idProjet = idProjet;
		this.idAuteur = idAuteur;
		this.typeAuteur = typeAuteur;
	}
	public int getIdC() {
		return idC;
	}
	public void setIdC(int idC) {
		this.idC = idC;
	}
	public String getContenu() {
		return contenu;
	}
	public void setContenu(String contenu) {
		this.contenu = contenu;
	}
	public LocalDateTime getDateC() {
		return dateC;
	}
	public void setDateC(LocalDateTime dateC) {
		this.dateC = dateC;
	}
	public int getIdProjet() {
		return idProjet;
	}
	public void setIdProjet(int idProjet) {
		this.idProjet = idProjet;
	}
	public int getIdAuteur() {
		return idAuteur;
	}
	public void setIdAuteur(int idAuteur) {
		this.idAuteur = idAuteur;
	}
	public String getTypeAuteur() {
		return typeAuteur;
	}
	public void setTypeAuteur(String typeAuteur) {
		this.typeAuteur = typeAuteur;
	}
}
