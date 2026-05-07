package classes;

import java.time.LocalDate;


public class Invitation {
	private int idInv;
	private LocalDate dateInv;
	private String typeInv;
	private boolean etatInv;
	private int IdEtud, IdProjet;
	
	public Invitation() {
		
	}
	public Invitation(int idInv, LocalDate dateInv, String typeInv, boolean etatInv, int idEtud, int idProjet) {
		this.idInv = idInv;
		this.dateInv = dateInv;
		this.typeInv = typeInv;
		this.etatInv = etatInv;
		IdEtud = idEtud;
		IdProjet = idProjet;
	}
	public int getIdInv() {
		return idInv;
	}
	public void setIdInv(int idInv) {
		this.idInv = idInv;
	}
	public LocalDate getDateInv() {
		return dateInv;
	}
	public void setDateInv(LocalDate dateInv) {
		this.dateInv = dateInv;
	}
	public String getTypeInv() {
		return typeInv;
	}
	public void setTypeInv(String typeInv) {
		this.typeInv = typeInv;
	}
	public boolean getEtatInv() {
		return etatInv;
	}
	public void setEtatInv(boolean etatInv) {
		this.etatInv = etatInv;
	}
	public int getIdEtud() {
		return IdEtud;
	}
	public void setIdEtud(int idEtud) {
		IdEtud = idEtud;
	}
	public int getIdProjet() {
		return IdProjet;
	}
	public void setIdProjet(int idProjet) {
		IdProjet = idProjet;
	}
	@Override
	public String toString() {
		return "Invitation [idInv=" + idInv + ", dateInv=" + dateInv + ", typeInv=" + typeInv + ", etatInv=" + etatInv
				+ ", IdEtud=" + IdEtud + ", IdProjet=" + IdProjet + "]";
	}
	
}
