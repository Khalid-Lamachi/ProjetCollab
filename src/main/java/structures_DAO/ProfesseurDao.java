package structures_DAO;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import Connexion_BD.DBInteraction;
import classes.Professeur;

public class ProfesseurDao {

	public Professeur authentification(String log, String pass) {
		Professeur Prof = null;
		DBInteraction.connect();
		String sql = "select * from professeurs where (loginProfesseur ='"+log+"' or emailProfesseur='"+log+"') and password = '"+pass+"';";
		ResultSet rs = null;
		rs = DBInteraction.lire(sql);
		try {
			if(rs.next() && rs!=null)
			{
				Prof = new Professeur(
						rs.getInt(1),
						rs.getString("NomProfesseur"),
						rs.getString("PrenomProfesseur"),
						rs.getString("emailProfesseur"),
						rs.getString("loginProfesseur"),
						rs.getString("password"),
						rs.getDate("dateNaissance").toLocalDate(),
						rs.getString("Specialite")
					);
			}
		} catch (SQLException e) {
			System.err.print("Erreur lors de l'authentification!");
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return Prof;
	}
	
	public int inscription(String nom, String prenom, String email, String login, String pass, LocalDate DateN, String specialite)
	{
		int nb = 0;
		DBInteraction.connect();
		String sql = "Insert into professeurs(NomProfesseur,PrenomProfesseur,emailProfesseur,loginProfesseur,password,dateNaissance,Specialite)"
					+ "Values(?,?,?,?,?,?,?);";
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql);
			ps.setString(1, nom);
			ps.setString(2, prenom);
			ps.setString(3, email);
			ps.setString(4, login);
			ps.setString(5, pass);
			ps.setDate(6, Date.valueOf(DateN));
			ps.setString(7, specialite);
			nb = ps.executeUpdate();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public Professeur getProfesseurById(int idProf) {
		Professeur prof = null;
		DBInteraction.connect();
		String sql = "Select * from professeurs where idProfesseur = " + idProf + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try { 
			if(rs.next())
			{
				prof = new Professeur(idProf, rs.getString("NomProfesseur"), rs.getString("PrenomProfesseur"), rs.getString("emailProfesseur"),
						rs.getString("loginProfesseur"), rs.getString("password"), rs.getDate("dateNaissance").toLocalDate(), rs.getString("Specialite"));
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return prof;
	}
	
	public List<Professeur> allProfesseurs(){
		List<Professeur> allProf = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from professeurs;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Professeur Prof = new Professeur(
						rs.getInt("idProfesseur"),
						rs.getString("NomProfesseur"),
						rs.getString("PrenomProfesseur"),
						rs.getString("emailProfesseur"),
						rs.getString("loginProfesseur"),
						rs.getString("password"),
						rs.getDate("dateNaissance").toLocalDate(),
						rs.getString("Specialite")
				);
				allProf.add(Prof);
			}
		}catch(SQLException e) {
			e.printStackTrace();;
		}
		DBInteraction.disconnect();
		return allProf;
	}
	
	public int nombreProfesseurs() {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_prof' from professeurs;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_prof");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public List<Professeur> RechercherProfesseurs(String nom) {
	    List<Professeur> professeurs = new ArrayList<>();
	    DBInteraction.connect();
	    String[] mots = nom.trim().split("\\s+");
	    StringBuilder sql = new StringBuilder("select * from professeurs");
	    for (int i = 0; i < mots.length; i++) {
	        sql.append(" where (NomProfesseur like ? OR PrenomProfesseur like ?)");
	    }
	    try {
	        PreparedStatement ps = DBInteraction.getConn().prepareStatement(sql.toString());
	        int paramIndex = 1;
	        for (String mot : mots) {
	            String pattern = "%" + mot + "%";
	            ps.setString(paramIndex++, pattern);
	            ps.setString(paramIndex++, pattern);
	        }
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	        	Professeur Prof = new Professeur(
						rs.getInt("idProfesseur"),
						rs.getString("NomProfesseur"),
						rs.getString("PrenomProfesseur"),
						rs.getString("emailProfesseur"),
						rs.getString("loginProfesseur"),
						rs.getString("password"),
						rs.getDate("dateNaissance").toLocalDate(),
						rs.getString("Specialite")
				);
	        	professeurs.add(Prof);
	        }
	        ps.close();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    DBInteraction.disconnect();
	    return professeurs;
	}
	
	public int EvaluerProjet(Float note, int idProjet, int idProf) {
		int nb = 0;
		DBInteraction.connect();
		String sql = " insert into evaluation(note, idProf, idProjet) values(?, ?, ?);";
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql);
			ps.setFloat(1, note);
			ps.setInt(2, idProf);
			ps.setInt(3, idProjet);
			nb = ps.executeUpdate();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public int NombreEvaluations(int idProf) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_evaluations' from evaluation where idProf = " + idProf + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_evaluations");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}

}
