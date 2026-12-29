package org.example.examan.services;
import jakarta.annotation.PostConstruct;
import jakarta.ejb.Singleton;
import jakarta.ejb.Startup;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.example.examan.entities.Auteur;
import org.example.examan.entities.Livre;

@Singleton
@Startup
public class DataInitializer {

    @PersistenceContext
    private EntityManager em;

    @PostConstruct
    public void init() {
        System.out.println("=== INITIALISATION DES DONNEES H2 ===");


        Auteur auteur1 = new Auteur();
        auteur1.setNom("Hugo");
        auteur1.setPrenom("Victor");
        em.persist(auteur1);


        Livre livre1 = new Livre();
        livre1.setTitre("Les Misérables");
        livre1.setIsbn("978-2070409228");
        livre1.setAuteur(auteur1);
        em.persist(livre1);

        System.out.println("=== 1 AUTEUR ET 1 LIVRE INSERES AVEC SUCCES ===");
    }
}