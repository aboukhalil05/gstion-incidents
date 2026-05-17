package model;

import java.util.Date;

public class Reclamation {
    private int id;
    private String titre;
    private String description;
    private Date dateCreation;
    private Date dateCloture;
    private String priorite; // FAIBLE, MOYENNE, HAUTE, CRITIQUE
    private String statut; // EN_ATTENTE, EN_COURS, RESOLU, FERME
    private Personne employe;
    private Personne dsi;
    private Personne ts;
    private Categorie categorie;

    public Reclamation() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitre() {
        return titre;
    }

    public void setTitre(String titre) {
        this.titre = titre;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getDateCreation() {
        return dateCreation;
    }

    public void setDateCreation(Date dateCreation) {
        this.dateCreation = dateCreation;
    }

    public Date getDateCloture() {
        return dateCloture;
    }

    public void setDateCloture(Date dateCloture) {
        this.dateCloture = dateCloture;
    }

    public String getPriorite() {
        return priorite;
    }

    public void setPriorite(String priorite) {
        this.priorite = priorite;
    }

    public String getStatut() {
        return statut;
    }

    public void setStatut(String statut) {
        this.statut = statut;
    }

    public Personne getEmploye() {
        return employe;
    }

    public void setEmploye(Personne employe) {
        this.employe = employe;
    }

    public Personne getDsi() {
        return dsi;
    }

    public void setDsi(Personne dsi) {
        this.dsi = dsi;
    }

    public Personne getTs() {
        return ts;
    }

    public void setTs(Personne ts) {
        this.ts = ts;
    }

    public Categorie getCategorie() {
        return categorie;
    }

    public void setCategorie(Categorie categorie) {
        this.categorie = categorie;
    }
}
