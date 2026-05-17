package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Commentaire;
import model.Personne;

public class CommentaireDAO {

    public List<Commentaire> getCommentairesByReclamation(int reclamationId) {
        List<Commentaire> list = new ArrayList<>();
        String query = "SELECT c.*, p.nom, p.prenom, p.type_personne " +
                       "FROM commentaire c " +
                       "JOIN personne p ON c.personne_id = p.id " +
                       "WHERE c.reclamation_id = ? ORDER BY c.dateCommentaire ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, reclamationId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Commentaire c = new Commentaire();
                    c.setId(rs.getInt("id"));
                    c.setContenu(rs.getString("contenu"));
                    c.setDateCommentaire(rs.getTimestamp("dateCommentaire"));
                    
                    Personne p = new Personne();
                    p.setId(rs.getInt("personne_id"));
                    p.setNom(rs.getString("nom"));
                    p.setPrenom(rs.getString("prenom"));
                    p.setTypePersonne(rs.getString("type_personne"));
                    c.setPersonne(p);
                    
                    list.add(c);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void addCommentaire(int reclamationId, int personneId, String contenu) {
        String query = "INSERT INTO commentaire (contenu, reclamation_id, personne_id) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, contenu);
            ps.setInt(2, reclamationId);
            ps.setInt(3, personneId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
