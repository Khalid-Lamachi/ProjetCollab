package classes;

import java.time.LocalDate;

public class Professeur extends Personne{
	private String Spécialité;
	
	public Professeur() {
		
	}
	public Professeur(int idProf, String nomProf, String prenomProf, String emailProf, String loginProf, String password,LocalDate DateN, String spécialité) {
		super(idProf, nomProf, prenomProf, loginProf, emailProf, password, DateN);
		Spécialité = spécialité;
	}

	public String getSpécialité() {
		return Spécialité;
	}
	public void setSpécialité(String spécialité) {
		Spécialité = spécialité;
	}
	
}
