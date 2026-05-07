package structures_DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import Connexion_BD.DBInteraction;
import classes.Tache;

public class TacheDAO {
	
	public static int DeposerTache(LocalDate dateDepot, String chemin, int idProjet, int idMembre, int idTache) {
		int nb = 0;
	    DBInteraction.connect();
	    String sql = "Insert into Document_tache (date_depot, chemin, id_projet, id_membre, idTache)"
	    			+ " values (?, ?, ?, ?, ?)";

	    try {
	        PreparedStatement pst = DBInteraction.getConn().prepareStatement(sql);
	        pst.setDate(1, java.sql.Date.valueOf(dateDepot));
	        pst.setString(2, chemin);
	        pst.setInt(3, idProjet);
	        pst.setInt(4, idMembre);
	        pst.setInt(5, idTache);

	        nb = pst.executeUpdate();
	        pst.close();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return nb;
	}
	
	public static Tache getTacheById(int idTache) {
	    Tache tache = null;
	    DBInteraction.connect();
	    String sql = "select * from taches where idTache = " + idTache + ";";
	    ResultSet rs = DBInteraction.lire(sql);
	    try {
	        if (rs.next()) {
	            tache = new Tache(
	                rs.getInt("idTache"),
	                rs.getString("nomTache"),
	                rs.getDate("dateFin").toLocalDate(),
	                rs.getString("description"),
	                rs.getString("etat"),
	                rs.getInt("idMembre")
	            );
	            tache.setChemins(recupererchemins(idTache));
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    DBInteraction.disconnect();
	    return tache;
	}

	public static List<String> recupererchemins(int id){
		List<String> docs = new ArrayList<>();
		DBInteraction.connect();
		String sql = "select chemin from document_tache where idTache = " + id + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				String c = rs.getString("chemin");
				docs.add(c);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		DBInteraction.disconnect();
		return docs;
	}

}
