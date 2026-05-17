package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Personne;
import model.Specialite;

public class PersonneDAO {

    public List<Personne> getAllTechniciens() {
        List<Personne> list = new ArrayList<>();
        String query = "SELECT p.*, s.libelle as spec_libelle " +
                       "FROM personne p " +
                       "LEFT JOIN specialite s ON p.specialite_id = s.id " +
                       "WHERE p.type_personne = 'TS'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Personne p = new Personne();
                p.setId(rs.getInt("id"));
                p.setNom(rs.getString("nom"));
                p.setPrenom(rs.getString("prenom"));
                
                if (rs.getObject("specialite_id") != null) {
                    Specialite s = new Specialite();
                    s.setId(rs.getInt("specialite_id"));
                    s.setLibelle(rs.getString("spec_libelle"));
                    p.setSpecialite(s);
                }
                
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
