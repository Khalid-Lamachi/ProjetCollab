package structures_DAO;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

import Connexion_BD.DBInteraction;
import classes.Projet;

public class PersonneDAO {
	
	public List<Projet> chercherProjet(String nom){
		List<Projet> cherche = new ArrayList<>();
		DBInteraction.connect();
		String sql= "select * from projets where nomProjet like ?;";
		ResultSet rs ;
		try { 
			PreparedStatement ps = DBInteraction.getConn().prepareStatement(sql);
	        ps.setString(1, "%" + nom + "%");
	        rs = ps.executeQuery();
			while(rs.next())
			{
				Projet P = new Projet(rs.getInt("idProjet"),rs.getString("nomProjet"), rs.getDate("dateFin").toLocalDate(),
						rs.getString("filiere"), rs.getString("description"), rs.getInt("idChef"));
				cherche.add(P);
			}
		}catch(SQLException e) {
			e.fillInStackTrace();
		}
		DBInteraction.disconnect();
		return cherche;
	}
	
	public List<Projet> allProjets(){
		List<Projet> projets = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from projets order by dateFin ;";
		ResultSet rs = DBInteraction.lire(sql);
		try { 
			while(rs.next())
			{
				Projet p = new Projet();
				p.setIdProjet(rs.getInt("idProjet"));
				p.setNomProjet(rs.getString("nomProjet"));
				p.setDateFin(rs.getDate("dateFin").toLocalDate());
				p.setFiliere(rs.getString("filiere"));
				p.setDescription(rs.getString("description"));
				p.setIdChef(rs.getInt("idChef"));
				projets.add(p);
			}
		}catch(SQLException e) {
			e.fillInStackTrace();
		}
		DBInteraction.disconnect();
		return projets;
	}
	
	public boolean verifierDiffernceInfosPersonnels(int id, String nom, String prenom, String email, LocalDate dateN, String Domaine, String TypeUser) {
		boolean different = false;
		DBInteraction.connect();
		String sql = "";
		if(TypeUser.equals("etudiant")) {
			sql = "Select * from etudiants Where idEtudiant = " + id + ";";
			ResultSet rs = DBInteraction.lire(sql);
			try {
				if(rs.next()) {
					if(!nom.equals(rs.getString("NomEtudiant")) || !prenom.equals(rs.getString("PrenomEtudiant")) 
					|| !email.equals(rs.getString("emailEtudiant")) 
					|| ChronoUnit.DAYS.between(dateN, rs.getDate("dateNaissance").toLocalDate()) != 0
					|| !Domaine.equals(rs.getString("filiere")))
					{
						different = true;
					}
				}
			}catch(SQLException e ) {
				e.printStackTrace();
			}
		}else if(TypeUser.equals("professeur")){
			sql = "Select * from professeurs Where idProfesseur = " + id + ";";
			ResultSet rs = DBInteraction.lire(sql);
			try {
				if(rs.next()) {
					if(!nom.equals(rs.getString("NomProfesseur")) || !prenom.equals(rs.getString("PrenomProfesseur")) 
					|| !email.equals(rs.getString("emailProfesseur")) 
					|| ChronoUnit.DAYS.between(dateN, rs.getDate("dateNaissance").toLocalDate()) != 0
					|| !Domaine.equals(rs.getString("Specialite")))
					{
						different = true;
					}
				}
			}catch(SQLException e ) {
				e.printStackTrace();
			}
		}
		DBInteraction.disconnect();
		return different;
	}
	
	public int ModifierInfosPersonnels(int id, String nom, String prenom, String email, LocalDate dateN, String Domaine, String TypeUser) {
		int nb = 0;
		DBInteraction.connect();
		String sql = " ";
		if(TypeUser.equals("etudiant")) {
			sql = "Update etudiants set NomEtudiant = ?, PrenomEtudiant = ?, emailEtudiant = ?, dateNaissance = ?, filiere = ?"
					+"Where idEtudiant = ?;";
		}else if(TypeUser.equals("professeur")){
			sql = "Update professeurs set NomProfesseur = ?, PrenomProfesseur = ?, emailProfesseur = ?, dateNaissance = ?, Specialite = ?"
				+ "Where idProfesseur = ?;";
		}
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql);
			ps.setString(1, nom);
			ps.setString(2, prenom);
			ps.setString(3, email);
			ps.setDate(4, Date.valueOf(dateN));
			ps.setString(5, Domaine);
			ps.setInt(6, id);
			nb = ps.executeUpdate();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}

	public int ModifierPassword(int idPersonne, String nouveauPass, String typeUser) {
		int nb = 0;
		DBInteraction.connect();
		String table = typeUser.equals("etudiant") ? "etudiants" : "professeurs";
		String id = typeUser.equals("etudiant") ? "idEtudiant" : "idProfesseur";
		String sql = "update " + table + " set password = ? where " + id + " = ?";
		try {
	        PreparedStatement pst = DBInteraction.getConn().prepareStatement(sql);
	        pst.setString(1, nouveauPass);
	        pst.setInt(2, idPersonne);
	        nb = pst.executeUpdate();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
		DBInteraction.disconnect(); 
		return nb;	
	}
	
	public int supprimerCompte(int idPersonne, String typeUser) {
		int nb = 0;
		DBInteraction.connect();
		String table = typeUser.equals("etudiant") ? "etudiants" : "professeurs";
		String id = typeUser.equals("etudiant") ? "idEtudiant" : "idProfesseur";
	    String sql = "Delete from " + table + " where " + id + " = " + idPersonne + ";";
	    nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}
	
	public int AjouterCommentaire(String contenu, int idProjet, int idAuteur, String typeAuteur) {
		int nb = 0;
        DBInteraction.connect(); 
        String sql = "Insert into commentaire (contenu, idProjet, idAuteur, typeAuteur) VALUES (?, ?, ?, ?)";
        PreparedStatement pst;
        try {
            pst = DBInteraction.getConn().prepareStatement(sql);
            pst.setString(1, contenu);
            pst.setInt(2, idProjet);
            pst.setInt(3, idAuteur);
            pst.setString(4, typeAuteur);
            nb = pst.executeUpdate();
            pst.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        DBInteraction.disconnect(); 
        return nb;
    }

}
