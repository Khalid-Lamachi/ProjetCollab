package structures_DAO;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.sql.Timestamp;

import Connexion_BD.DBInteraction;
import classes.Document;
import classes.Personne;
import classes.Projet;
import classes.Tache;

public class ProjetDAO {
	
	public static void insererDocument(String nom, String chemin, LocalDateTime dateInsertion,int idProjet) {
		DBInteraction.connect();
	    String sql = "Insert into documents (date_stockage, nom_document, chemin, id_projet) "
	    		+ "values (?, ?, ?, ?)";

	    try{
	    	PreparedStatement pst = DBInteraction.getConn().prepareStatement(sql);
	        pst.setTimestamp(1,Timestamp.valueOf(dateInsertion));
	        pst.setString(2, nom);
	        pst.setString(3, chemin);
	        pst.setInt(4, idProjet);
	        
	        pst.executeUpdate();
	        pst.close();
	        
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

	public Projet getProjetById(int id) {
		Projet projet = null;
		DBInteraction.connect();
		String sql = "Select * from projets where idProjet = " + id + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				projet = new Projet(id, rs.getString("nomProjet"), rs.getDate("dateFin").toLocalDate(), rs.getString("filiere"),
						rs.getString("description"), rs.getInt("idChef"));
				projet.setDocuments(recupererDocuments(id));
				projet.setTaches(recupererTaches(id));
			}
		}catch(SQLException e ) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return projet;
	}

	private List<Document> recupererDocuments(int id){
		List<Document> docs = new ArrayList<>();
		DBInteraction.connect();
		String sql = "select * from documents where id_projet = " + id + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Document d = new Document(rs.getInt("idDoc"), rs.getString("nom_document"),
							rs.getString("chemin"), rs.getTimestamp("date_stockage").toLocalDateTime());
				docs.add(d);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return docs;
	}

	public int nombreMembres(int idProjet) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*)+1 as 'nb_membres' from invitation where idProjet = " + idProjet + " and etat = 1;";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_membres");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}
	
	public List<Personne> getAllMembres(int idP) {
		List<Personne> membres = new ArrayList<>();
		EtudiantDao edao = new EtudiantDao();
		DBInteraction.connect();
		String sql= "select * from invitation where idProjet="+idP+" and etat=1 ;";
		ResultSet rs = DBInteraction.lire(sql) ;
		try {
			while(rs.next())
			{
				int n = rs.getInt("idEtud");
				Personne p = (Personne) edao.getEtudiantById(n);
				membres.add(p);
			}
		}catch(SQLException e) {
			e.fillInStackTrace();
		}
		DBInteraction.disconnect();
		return membres;
	}
	
	public int ajouterTache(String nomTache, LocalDate dateFin, String description, String etat, int idP) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Insert into taches(nomTache, dateFin, description, etat, idProjet) "
				+ "values(?, ?, ?, ?, ?);";
		PreparedStatement ps;
		try {
			ps = DBInteraction.getConn().prepareStatement(sql);
			ps.setString(1, nomTache);
			ps.setDate(2, Date.valueOf(dateFin));
			ps.setString(3, description);
			ps.setString(4, etat);
			ps.setInt(5, idP);
			nb = ps.executeUpdate();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
		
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
			e.printStackTrace();;
		}
		DBInteraction.disconnect();
		return projets;
	}
	
	public List<Projet> RechercherProjets(String nom) {
	    List<Projet> projets = new ArrayList<>();
	    DBInteraction.connect();
	    String sql = "Select * from projets where nomProjet like ?;";
	    ResultSet rs;
	    try {
	        PreparedStatement ps = DBInteraction.getConn().prepareStatement(sql);
	        ps.setString(1, "%" + nom + "%");
	        rs = ps.executeQuery();
	        while (rs.next()) {
	        	Projet p = new Projet();
				p.setIdProjet(rs.getInt("idProjet"));
				p.setNomProjet(rs.getString("nomProjet"));
				p.setDateFin(rs.getDate("dateFin").toLocalDate());
				p.setFiliere(rs.getString("filiere"));
				p.setDescription(rs.getString("description"));
				p.setIdChef(rs.getInt("idChef"));
				projets.add(p);
	        }
	        ps.close();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    DBInteraction.disconnect();
	    return projets;
	}
	
	private List<Tache> recupererTaches(int id){
		List<Tache> taches = new ArrayList<>();
		DBInteraction.connect();
		String sql = "select * from taches where idProjet = " + id + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Tache t = new Tache(rs.getInt("idTache"), rs.getString("nomTache"), rs.getDate("dateFin").toLocalDate(),
							rs.getString("description"), rs.getString("etat"), rs.getInt("idMembre"));
				taches.add(t);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return taches;
	}
	
	public Tache getTacheById(int idT, int idP) {
		Tache t = null;
		DBInteraction.connect();
		String sql = "Select * from taches where idTache = " + idT + " and idProjet = " + idP + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				t = new Tache(idT, rs.getString("nomTache"), rs.getDate("dateFin").toLocalDate(), 
						rs.getString("description"), rs.getString("etat"), rs.getInt("idMembre"));
			}
		}catch(SQLException e ) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return t;
	}
	
	public int ModifierEtatTache(int idT, int idP,String NvEtat) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Update taches set etat = '" + NvEtat + "' where idTache = " + idT + " and idProjet = " + idP + ";";
		nb = DBInteraction.MAJ(sql);
		DBInteraction.disconnect();
		return nb;
	}
	
	public boolean verifierDiffernceInfos(String NvnomProjet, LocalDate NvdateFin, String Nvfiliere, String Nvdescription, int idProjet) {
		boolean different = false;
		DBInteraction.connect();
		String sql = "Select * from projets where idProjet = " + idProjet + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				if(!NvnomProjet.equals(rs.getString("nomProjet")) 
				|| ChronoUnit.DAYS.between(NvdateFin, rs.getDate("dateFin").toLocalDate()) != 0
				|| !Nvfiliere.equals(rs.getString("filiere")) 
				|| !Nvdescription.equals(rs.getString("description"))) 
				{
					different = true;
					
				}
			}
		}catch(SQLException e ) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return different;
	}
	
	public boolean estEvalue(int idProjet, int idProf) {
		boolean evalue;
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'est_evalue' from evaluation where idProf = "+ idProf +" and idProjet = "+ idProjet + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("est_evalue");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		if(nb == 0) {
			evalue = false;
		}else {
			evalue = true;
		}
		return evalue;
	}
	
	public Float CalculerMoyen(int idProjet) {
		int nbtotal = 0;
		float somme = 0F;
		float moyen = 0F;
		DBInteraction.connect();
		String sql = "Select note from evaluation where idProjet = "+ idProjet + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next()) {
				somme += rs.getFloat("note");
				nbtotal++;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		if(nbtotal == 0) {
			return null;
		}
		moyen = somme/nbtotal;
		return moyen;
	}
	
	public int nombreDemandesParticipations(int idP) {
		int nb = 0;
		DBInteraction.connect();
		String sql = "Select count(*) as 'nb_part' from invitation where idProjet = " + idP +
					" and etat = 0 and TypeInv = 'participation';";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			if(rs.next()) {
				nb = rs.getInt("nb_part");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return nb;
	}

}