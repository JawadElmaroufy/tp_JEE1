package org.example.examan.services;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.example.examan.entities.Auteur;
import org.example.examan.entities.Livre;

import java.util.List;

@ApplicationScoped

public class BibliothequeService {

 @Inject
 @PersistenceContext(unitName = "bibliothequePU")
    private EntityManager em;


 @Transactional
 public void ajouterAuteur(Auteur a){
     em.persist(a);
 }

    @Transactional
 public void ajouterLivre(Livre l, int auteurId) {
        Auteur auteur = em.find(Auteur.class, auteurId);

            l.setAuteur(auteur);
            em.persist(l);

    }

    @Transactional
 public List<Livre> listerLivres(){

     return em.createQuery("select l from Livre l ", Livre.class).getResultList();
 }
    @Transactional
 public List<Livre> listerLivresDisponibles() {
     return em.createNamedQuery("Livre.findDisponibles", Livre.class).getResultList();
 }

    @Transactional
 public void supprimerLivre(int idLivre){
        Livre l = em.find(Livre.class, idLivre);
        if (l != null) {
            em.remove(l);
    }
 }
}
