package org.example.examan.entities;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;

import java.util.List;

@Entity
public class Auteur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id_auteur;
    @NotBlank
    private String nom;
    private String prenom;

    @OneToMany(mappedBy = "auteur")
    private List<Livre> livres;



    public void setId(int id) {
        this.id_auteur = id;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public void setLivres(List<Livre> livres) {
        this.livres = livres;
    }

    public int getId() {
        return id_auteur;
    }

    public String getPrenom() {
        return prenom;
    }

    public String getNom() {
        return nom;
    }

    public List<Livre> getLivres() {
        return livres;
    }

    public Auteur() {

    }
}
