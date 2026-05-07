package classes;

import java.time.LocalDate;

public class Personne {
	private int id;
	private String nom, prenom;
	private String login, email;
	private String password;
	private LocalDate dateNaissance;
	
	public Personne() {
		
	}

	public Personne(int id, String nom, String prenom, String login, String email, String password, LocalDate dateNaissance) {
		super();
		this.id = id;
		this.nom = nom;
		this.prenom = prenom;
		this.login = login;
		this.email = email;
		this.password = password;
		this.dateNaissance = dateNaissance;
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

	public String getPrenom() {
		return prenom;
	}
	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}

	public String getLogin() {
		return login;
	}
	public void setLogin(String login) {
		this.login = login;
	}

	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public LocalDate getDateNaissance() {
		return dateNaissance;
	}
	public void setDateNaissance(LocalDate dateNaissance) {
		this.dateNaissance = dateNaissance;
	}

	@Override
	public String toString() {
		return "Personne [id=" + id + ", nom=" + nom + ", prenom=" + prenom + ", login=" + login + ", email=" + email
				+ ", dateNaissance=" + dateNaissance + "]";
	}
	@Override
	public boolean equals(Object o) {
	    if (this == o) 
	    	return true;
	    if (o == null || getClass() != o.getClass()) 
	    	return false;
	    Personne p = (Personne) o;
	    return this.getId() == p.getId(); 
	}
	
}
