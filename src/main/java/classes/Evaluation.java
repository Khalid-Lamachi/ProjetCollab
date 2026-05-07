package classes;

import java.time.LocalDate;

public class Evaluation {
	private int idEval;
	private LocalDate dateEval;
	private float note;
	private int IdProf, IdProjet;
	
	public Evaluation() {
		
	}
	public Evaluation(int idEval, LocalDate dateEval, float note, int idProf, int idProjet) {
		this.idEval = idEval;
		this.dateEval = dateEval;
		this.note = note;
		IdProf = idProf;
		IdProjet = idProjet;
	}
	public int getIdEval() {
		return idEval;
	}
	public void setIdEval(int idEval) {
		this.idEval = idEval;
	}
	public LocalDate getDateEval() {
		return dateEval;
	}
	public void setDateEval(LocalDate dateEval) {
		this.dateEval = dateEval;
	}
	public float getNote() {
		return note;
	}
	public void setNote(float note) {
		this.note = note;
	}
	public int getIdProf() {
		return IdProf;
	}
	public void setIdProf(int idProf) {
		IdProf = idProf;
	}
	public int getIdProjet() {
		return IdProjet;
	}
	public void setIdProjet(int idProjet) {
		IdProjet = idProjet;
	}

}
