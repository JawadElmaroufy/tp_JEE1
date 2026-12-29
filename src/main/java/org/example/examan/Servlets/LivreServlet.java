package org.example.examan.Servlets;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.examan.entities.Livre;
import org.example.examan.services.BibliothequeService;

import java.io.IOException;

@WebServlet("/livres")

public class LivreServlet extends HttpServlet {

    @Inject
    protected BibliothequeService bibliothequeService;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("listelivre",bibliothequeService.listerLivres());

        request.getRequestDispatcher("/WEB-INF/livres.jsp").forward(request, response);
        String action = request.getParameter("action");

        if ("supprimer".equals(action)) {
            int idLivre = Integer.parseInt(request.getParameter("id"));
            bibliothequeService.supprimerLivre(idLivre);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("ajouter".equals(action)) {

            String titre = request.getParameter("titre");
            String isbn = request.getParameter("isbn");
            String auteurIdStr = request.getParameter("auteurId");


            Livre nouveauLivre = new Livre();
            nouveauLivre.setTitre(titre);
            nouveauLivre.setIsbn(isbn);
            nouveauLivre.setDisponible(true);

            int auteurId = Integer.parseInt(auteurIdStr);

            bibliothequeService.ajouterLivre(nouveauLivre, auteurId);
        }

        response.sendRedirect(request.getContextPath() + "/livres");



    }

    }

