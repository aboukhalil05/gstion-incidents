package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.Personne;

public class LoginDAO {

    public Personne authenticate(String email, String password) {
        Personne personne = null;
        String query = "SELECT * FROM personne WHERE email = ? AND password = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, email);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    personne = new Personne();
                    personne.setId(rs.getInt("id"));
                    personne.setNom(rs.getString("nom"));
                    personne.setPrenom(rs.getString("prenom"));
                    personne.setEmail(rs.getString("email"));
                    personne.setTelephone(rs.getString("telephone"));
                    personne.setPassword(rs.getString("password"));
                    personne.setTypePersonne(rs.getString("type_personne"));
                    
                    // Note: In a complete implementation, you would also fetch Depot, Service, and Specialite
                    // using their respective DAOs or via JOINs, but for authentication this is usually enough.
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return personne;
    }
}
