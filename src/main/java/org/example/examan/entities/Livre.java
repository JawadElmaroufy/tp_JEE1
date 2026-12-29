package org.example.examan.entities;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;

import java.math.BigDecimal;
import java.util.Date;

@Entity
@NamedQuery(name = "Livre.findDisponibles", query = "SELECT l FROM Livre l WHERE l.disponible = true")
public class Livre {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @NotBlank
    private String titre;

    @Column(unique = true)
    private String isbn;

    private Date anneePublication;

    private boolean disponible;

    @ManyToOne
    @JoinColumn(name = "id_auteur")
    private Auteur auteur;

    public Livre() {

    }
    public Livre(String titre, String isbn, Date anneePublication) {

        this.titre = titre;
        this.isbn = isbn;
        this.anneePublication = anneePublication;
        this.disponible = true;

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

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public Date getAnneePublication() {
        return anneePublication;
    }

    public void setAnneePublication(Date anneePublication) {
        this.anneePublication = anneePublication;
    }

    public boolean isDisponible() {
        return disponible;
    }

    public void setDisponible(boolean disponible) {
        this.disponible = disponible;
    }

    public Auteur getAuteur() {
        return auteur;
    }

    public void setAuteur(Auteur auteur) {
        this.auteur = auteur;
    }

}
