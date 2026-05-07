package structures_DAO;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import Connexion_BD.DBInteraction;
import classes.*;

public class CommentaireDAO {

	public static List<Commentaire> allComments(int idProjet){
		List<Commentaire> allComments = new ArrayList<>();
		DBInteraction.connect();
		String sql = "Select * from commentaire where idProjet = " + idProjet + ";";
		ResultSet rs = DBInteraction.lire(sql);
		try {
			while(rs.next())
			{
				Commentaire C = new Commentaire(
						rs.getInt("idC"),
						rs.getString("contenu"),
						rs.getTimestamp("dateC").toLocalDateTime(),
						rs.getInt("idProjet"),
						rs.getInt("idAuteur"),
						rs.getString("typeAuteur")
				);
				allComments.add(C);
			}
		}catch(SQLException e) {
			e.fillInStackTrace();
		}
		DBInteraction.disconnect();
		return allComments;
	}
	
}
