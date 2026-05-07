package classes;

import java.time.LocalDate;

public class Etudiant extends Personne{
	private String filiere, role;
	
	public Etudiant() {
		super();
	}
	public Etudiant(int idEtud, String nomEtud, String prenomEtud, String emailEtud, String loginEtud, String password, LocalDate DateN ,String filiere) {
		super(idEtud, nomEtud, prenomEtud, loginEtud, emailEtud, password, DateN);
		this.filiere = filiere;
	}
	
	public int getId() {
		return super.getId();
	}
	
	public String getFiliere() {
		return filiere;
	}
	public void setFiliere(String filiere) {
		this.filiere = filiere;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	@Override
	public String toString() {
		return  super.toString() + "[filiere=" + filiere + ", role=" + role + "]";
	}	
	@Override
	public boolean equals(Object o) {
	    if (this == o) 
	    	return true;
	    if (o == null || getClass() != o.getClass()) 
	    	return false;
	    Etudiant etudiant = (Etudiant) o;
	    return this.getId() == etudiant.getId(); 
	}

}
