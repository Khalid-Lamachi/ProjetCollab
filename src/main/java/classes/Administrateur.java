package classes;

import java.time.LocalDate;

public class Administrateur extends Personne{
	public Administrateur() {
		super();
	}
	public Administrateur(int id, String nom, String prenom, String email, String login, String password, LocalDate DateN) {
		super(id, nom, prenom, login, email, password, DateN);
	}

}
