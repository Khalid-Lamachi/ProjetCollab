package classes;

import java.time.LocalDateTime;

public class Document {
	private int id;
	private String nom, chemin;
	private LocalDateTime DateStockage;
	
	public Document() {
		
	}
	public Document(int id, String nom, String chemin, LocalDateTime dateStockage) {
		super();
		this.id = id;
		this.nom = nom;
		this.chemin = chemin;
		DateStockage = dateStockage;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getNom() {
		return nom;
	}
	public void setNom(String nom) {
		this.nom = nom;
	}
	public String getChemin() {
		return chemin;
	}
	public void setChemin(String chemin) {
		this.chemin = chemin;
	}
	public LocalDateTime getDateStockage() {
		return DateStockage;
	}
	public void setDateStockage(LocalDateTime dateStockage) {
		DateStockage = dateStockage;
	}
	@Override
	public String toString() {
		return "Document [id=" + id + ", nom=" + nom + ", chemin=" + chemin + ", DateStockage=" + DateStockage + "]";
	}
	
	
}
