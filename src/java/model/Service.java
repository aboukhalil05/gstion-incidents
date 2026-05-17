package model;

public class Service {
    private int id;
    private String nom;
    private String responsable;

    public Service() {
    }

    public Service(int id, String nom, String responsable) {
        this.id = id;
        this.nom = nom;
        this.responsable = responsable;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getResponsable() {
        return responsable;
    }

    public void setResponsable(String responsable) {
        this.responsable = responsable;
    }
}
