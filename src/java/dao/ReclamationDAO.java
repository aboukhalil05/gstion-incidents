package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Personne;
import model.Reclamation;
import model.Categorie;

public class ReclamationDAO {

    public List<Reclamation> getAllReclamations() {
        List<Reclamation> list = new ArrayList<>();
        String query = "SELECT r.*, p.nom as emp_nom, p.prenom as emp_prenom, c.libelle as cat_libelle " +
                       "FROM reclamation r " +
                       "JOIN personne p ON r.employe_id = p.id " +
                       "LEFT JOIN categorie c ON r.categorie_id = c.id";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Reclamation r = extractReclamationFromResultSet(rs);
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Reclamation> getReclamationsByEmploye(int employeId) {
        List<Reclamation> list = new ArrayList<>();
        String query = "SELECT r.*, p.nom as emp_nom, p.prenom as emp_prenom, c.libelle as cat_libelle " +
                       "FROM reclamation r " +
                       "JOIN personne p ON r.employe_id = p.id " +
                       "LEFT JOIN categorie c ON r.categorie_id = c.id " +
                       "WHERE r.employe_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, employeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractReclamationFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Reclamation> getReclamationsByTechnicien(int tsId) {
        List<Reclamation> list = new ArrayList<>();
        String query = "SELECT r.*, p.nom as emp_nom, p.prenom as emp_prenom, c.libelle as cat_libelle " +
                       "FROM reclamation r " +
                       "JOIN personne p ON r.employe_id = p.id " +
                       "LEFT JOIN categorie c ON r.categorie_id = c.id " +
                       "WHERE r.ts_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tsId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractReclamationFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void createReclamation(Reclamation r) {
        String query = "INSERT INTO reclamation (titre, description, dateCreation, priorite, statut, employe_id, categorie_id) " +
                       "VALUES (?, ?, CURDATE(), ?, 'EN_ATTENTE', ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, r.getTitre());
            ps.setString(2, r.getDescription());
            ps.setString(3, r.getPriorite());
            ps.setInt(4, r.getEmploye().getId());
            ps.setInt(5, r.getCategorie() != null ? r.getCategorie().getId() : null);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void affecterTechnicien(int reclamationId, int tsId, int dsiId) {
        String query = "UPDATE reclamation SET ts_id = ?, dsi_id = ?, statut = 'EN_COURS' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tsId);
            ps.setInt(2, dsiId);
            ps.setInt(3, reclamationId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateStatut(int reclamationId, String statut) {
        String query = "UPDATE reclamation SET statut = ? ";
        if ("RESOLU".equals(statut) || "FERME".equals(statut)) {
            query += ", dateCloture = CURDATE() ";
        }
        query += "WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, statut);
            ps.setInt(2, reclamationId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private Reclamation extractReclamationFromResultSet(ResultSet rs) throws SQLException {
        Reclamation r = new Reclamation();
        r.setId(rs.getInt("id"));
        r.setTitre(rs.getString("titre"));
        r.setDescription(rs.getString("description"));
        r.setDateCreation(rs.getDate("dateCreation"));
        r.setDateCloture(rs.getDate("dateCloture"));
        r.setPriorite(rs.getString("priorite"));
        r.setStatut(rs.getString("statut"));
        
        Personne emp = new Personne();
        emp.setId(rs.getInt("employe_id"));
        emp.setNom(rs.getString("emp_nom"));
        emp.setPrenom(rs.getString("emp_prenom"));
        r.setEmploye(emp);

        if (rs.getObject("categorie_id") != null) {
            Categorie c = new Categorie();
            c.setId(rs.getInt("categorie_id"));
            c.setLibelle(rs.getString("cat_libelle"));
            r.setCategorie(c);
        }
        return r;
    }
}
