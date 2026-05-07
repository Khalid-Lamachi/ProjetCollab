package structures_DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import Connexion_BD.DBInteraction;
import classes.*;

import java.sql.Date;

public class EtudiantDao {

	public Etudiant authentification(String log, String pass) {
		Etudiant E = null;
		DBInteraction.connect();
		String sql = "select * from etudiants where (loginEtudiant ='"+log+"' or emailEtudiant='"+log+"') and password = '"+pass+"';";
		ResultSet rs = null;
		rs = DBInteraction.lire(sql);
		try {
			if(rs.next() && rs!=null)
			{	
				E = new Etudiant(rs.getInt(1), rs.getString("NomEtudiant"), rs.getString("PrenomEtudiant"), rs.getString("emailEtudiant"),
						rs.getString("loginEtudiant"), rs.getString("password"), rs.getDate("dateNaissance").toLocalDate(), rs.getString("filiere"));
			}
		} catch (SQLException e) {
			System.err.print("Erreur lors de l'authentification!");
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return E;
	}
	
	public int inscription(String nom, String prenom, String email, String login, String pass, LocalDate DateN, String filiere)
	{
		int nb = 0;
		DBInteraction.connect();
		String sql = "Insert into etudiants(NomEtudiant,PrenomEtudiant,emailEtudiant,loginEtudiant,password,dateNaissance,filiere)"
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
			ps.setString(7, filiere);
			nb = ps.executeUpdate();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		DBInteraction.disconnect();
		return nb;
	}
	
	public int ajouterProjet(String nomProjet, LocalDate dateFin, String filiere, String description, int idChef) {
		int nb = 0;
		int idProjet = -1;
		DBInteraction.connect();
		String sql = "Insert into projets(nomProjet, dateFin, filiere, description, idChef) "
				+ "values(?, ?, ?, ?, " +idChef +");";
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
			ps.setString(1, nomProjet);
			ps.setDate(2, Date.valueOf(dateFin));
			ps.setString(3, filiere);
			ps.setString(4, description);
			nb = ps.executeUpdate();
			
			if (nb > 0) {
	            ResultSet rs = ps.getGeneratedKeys();
	            if (rs.next()) {
	            	idProjet = rs.getInt(1);
	            }
	            rs.close();
	        }
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return idProjet;
	}

	public Etudiant getEtudiantById(int idE) {
		Etudiant E = null;
		DBInteraction.connect();
		String sql = "Select * from etudiants where idEtudiant = " + idE + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try { 
			if(rs.next())
			{
				E = new Etudiant(idE, rs.getString("NomEtudiant"), rs.getString("PrenomEtudiant"), rs.getString("emailEtudiant"),
						rs.getString("loginEtudiant"), rs.getString("password"), rs.getDate("dateNaissance").toLocalDate(), rs.getString("filiere"));
				E.setRole(rs.getString("role"));
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return E;
	}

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
	
	public int ModifierInfosProjet(String NvnomProjet, LocalDate NvdateFin, String Nvfiliere, String Nvdescription, int idProjet) {
		int nb = 0;
		DBInteraction.connect();
		String sql = " Update projets "
					+ "set nomProjet = ?, dateFin = ?, filiere = ?, description = ? "
					+ "where idProjet = ?;";
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
			ps.setString(1, NvnomProjet);
			ps.setDate(2, Date.valueOf(NvdateFin));
			ps.setString(3, Nvfiliere);
			ps.setString(4, Nvdescription);
			ps.setInt(5, idProjet);
			nb = ps.executeUpdate();
		}catch(SQLException e ) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public int SupprimerDocument(int idD, int idP) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Delete from documents where  idDoc = " + idD + " and id_projet = " + idP + ";";
		nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}
	
	public int SupprimerProjet(int idP){
		int nb = 0;
		DBInteraction.connect();
		String sql = "Delete from projets where idProjet = " + idP + ";";
		nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}
	
	public List<Etudiant> allEtudiants(){
		List<Etudiant> allEtud = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from etudiants;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{				
				Etudiant E = new Etudiant(
						rs.getInt("idEtudiant"),
						rs.getString("NomEtudiant"),
						rs.getString("PrenomEtudiant"),
						rs.getString("emailEtudiant"),
						rs.getString("loginEtudiant"),
						rs.getString("password"),
						rs.getDate("dateNaissance").toLocalDate(),
						rs.getString("filiere")
				);
				allEtud.add(E);
			}
		}catch(SQLException e) {
			e.fillInStackTrace();
		}
		DBInteraction.disconnect();
		return allEtud;
	}

	public int nombreEtudiants() {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_etud' from etudiants;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_etud");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public List<Etudiant> RechercherEtudiants(String nom) {
	    List<Etudiant> etudiants = new ArrayList<>();
	    DBInteraction.connect();
	    String[] mots = nom.trim().split("\\s+");
	    StringBuilder sql = new StringBuilder("select * from etudiants");
	    for (int i = 0; i < mots.length; i++) {
	        sql.append(" where (NomEtudiant like ? OR PrenomEtudiant like ?)");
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
	            Etudiant e = new Etudiant(
	                rs.getInt("idEtudiant"),
	                rs.getString("NomEtudiant"),
	                rs.getString("PrenomEtudiant"),
	                rs.getString("emailEtudiant"),
	                rs.getString("loginEtudiant"),
	                rs.getString("password"),
	                rs.getDate("dateNaissance").toLocalDate(),
	                rs.getString("filiere")
	            );
	            etudiants.add(e);
	        }
	        ps.close();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    DBInteraction.disconnect();
	    return etudiants;
	}

	public int inviter(int idE, int idP, String type) {
		DBInteraction.connect();
		String sql = "insert into invitation(dateInv, TypeInv, idEtud, idProjet) values(?, ?, ?, ?);";
		int nb = 0;
		try { 
			PreparedStatement ps = DBInteraction.getConn().prepareStatement(sql);
			ps.setDate(1, Date.valueOf(LocalDate.now()));
			ps.setString(2, type);
			ps.setInt(3, idE);
			ps.setInt(4, idP);;
			nb = ps.executeUpdate();
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	} 
	
	public Invitation isInvite(int idP, int idE, String type) {
		Invitation v = null;
		DBInteraction.connect();
		String sql = "Select * from invitation where (idEtud ="+ idE +" and idProjet ="+ idP +") and TypeInv = '"+ type +"';";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next())
			{
				v = new Invitation(
						rs.getInt("idInv"),
						rs.getDate("dateInv").toLocalDate(),
						rs.getString("TypeInv"),
						rs.getBoolean("etat"),
						idE,
						idP
				);
				
			}
		}catch(SQLException e) {
			e.printStackTrace();	
		}
		
		DBInteraction.disconnect();
		return v;
	}
	
	public List<Invitation> allInvitations(int idE, String type) {
		List<Invitation> allInv = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from invitation where idEtud = "+ idE + " and TypeInv = '"+ type +"' and etat=0;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Invitation v = new Invitation(
						rs.getInt("idInv"),
						rs.getDate("dateInv").toLocalDate(),
						rs.getString("TypeInv"),
						rs.getBoolean("etat"),
						idE,
						rs.getInt("idProjet")
					);
				allInv.add(v);
				
			}
		}catch(SQLException e) {
			e.printStackTrace();	
		}
		DBInteraction.disconnect();
		return allInv;
	}
	
	public List<Invitation> allIParticipatins(int idP, String type) {
		List<Invitation> allInv = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from invitation where idProjet = "+ idP + " and TypeInv = '"+ type +"' and etat=0;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Invitation v = new Invitation(
						rs.getInt("idInv"),
						rs.getDate("dateInv").toLocalDate(),
						rs.getString("TypeInv"),
						rs.getBoolean("etat"),
						rs.getInt("idEtud"),
						rs.getInt("idProjet")
					);
				allInv.add(v);
				
			}
		}catch(SQLException e) {
			e.printStackTrace();	
		}
		DBInteraction.disconnect();
		return allInv;
	}
	
	public int accepter(int idE, int idP, String type) {
		DBInteraction.connect();
		String sql = "update invitation set etat = 1"
					+ " where ( idEtud="+idE+" and idProjet="+idP+")"
					+ " and TypeInv = '" + type + "' ;";
		int nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}

	public int refuser(int idE, int idP, String type) {
		DBInteraction.connect();
		String sql = "delete from invitation where ( idEtud="+idE+" and idProjet="+idP+")"
					+ " and TypeInv = '" + type + "';";
		int nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}

	public int nombreProjetsCrees(int idE) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_projets' from projets where idChef = " + idE + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_projets");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public int nombreParticipations(int idE) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_participations' from invitation where idEtud = " + idE + " and etat = 1;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_participations");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public int assignerTache(int idTache, int idMembre) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Update taches set idMembre = " + idMembre + " where idTache = " + idTache + " ;";
		nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}

	public int supprimerMembre(int idMembre, int idProjet) {
		DBInteraction.connect();
		String sql = "delete from invitation where ( idEtud="+idMembre+" and idProjet="+idProjet+");";
		int nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}
	
//	public int ajouterDemande(Invitation i) {
//		int nb = 0;
//		DBInteraction.connect();
//		String sql = "Insert into invitation (typeInv, etat, idEtud, idProjet) VALUES (?, ?, ?, ?, ?)";
//		try {
//		    PreparedStatement ps = DBInteraction.getConn().prepareStatement(sql);
//		    ps.setDate(1, java.sql.Date.valueOf(i.getDateInv()));
//		    ps.setString(2, i.getTypeInv());
//		    ps.setBoolean(3, i.getEtatInv());
//		   	ps.setInt(4, i.getIdEtud());
//		   	ps.setInt(5, i.getIdProjet());
//		   	nb = ps.executeUpdate();
//	        ps.close();
//		} catch (SQLException e) {
//		    e.printStackTrace();
//	    }
//	    return nb;
//	}
}
