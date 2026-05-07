package classes;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class Tache {
	private int idTache;
	private String nomTache;
	private LocalDate dateFin;
	private String descriptionTache, etat;
	private int idMembre;
	private List<String> chemins;
	
	public Tache() {
		
	}
	public Tache(int idTache, String nomTache, LocalDate dateFin, String descriptionTache, String etat, int idMembre) {
		this.idTache = idTache;
		this.nomTache = nomTache;
		this.dateFin = dateFin;
		this.descriptionTache = descriptionTache;
		this.etat = etat;
		this.idMembre = idMembre;
		chemins = new ArrayList<>();
	}
	
	public int getIdTache() {
		return idTache;
	}
	public void setIdTache(int idTache) {
		this.idTache = idTache;
	}
	public String getNomTache() {
		return nomTache;
	}
	public void setNomTache(String nomTache) {
		this.nomTache = nomTache;
	}
	public LocalDate getDateFin() {
		return dateFin;
	}
	public void setDateFin(LocalDate dateFin) {
		this.dateFin = dateFin;
	}
	public String getDescriptionTache() {
		return descriptionTache;
	}
	public void setDescriptionTache(String tache) {
		descriptionTache = tache;
	}
	public String getEtat() {
		return etat;
	}
	public void setEtat(String etat) {
		this.etat = etat;
	}
	public int getIdMembre() {
		return idMembre;
	}
	public void setIdMembre(int idMembre) {
		this.idMembre = idMembre;
	}
	public List<String> getChemins() {
		return chemins;
	}
	public void setChemins(List<String> chemins) {
		this.chemins = new ArrayList<>(chemins);
	}
	@Override
	public String toString() {
		return "Tache [idTache=" + idTache + ", nomTache=" + nomTache + ", dateFin=" + dateFin + ", descriptionTache="
				+ descriptionTache + ", etat=" + etat + "]";
	}

}
