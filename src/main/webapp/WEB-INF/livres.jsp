<%--
  Created by IntelliJ IDEA.
  User: msi
  Date: 11/10/2026
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de la Bibliothèque</title>
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --danger: #ef4444;
            --danger-hover: #dc2626;
            --bg: #f8fafc;
            --card-bg: #ffffff;
            --text: #0f172a;
            --text-muted: #64748b;
            --border: #e2e8f0;
            --success: #10b981;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg);
            color: var(--text);
            padding: 2rem;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 1100px;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 2rem;
        }

        @media (max-width: 900px) {
            .container {
                grid-template-columns: 1fr;
            }
        }

        .card {
            background: var(--card-bg);
            padding: 1.8rem;
            border-radius: 16px;
            box-shadow: 0 4px 20px -2px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border);
        }

        h2 {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: var(--text);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Styling du Tableau */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            font-size: 0.95rem;
        }

        th {
            background-color: #f1f5f9;
            color: var(--text-muted);
            font-weight: 600;
            padding: 0.85rem 1rem;
            border-bottom: 2px solid var(--border);
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.05em;
        }

        td {
            padding: 1rem;
            border-bottom: 1px solid var(--border);
            color: var(--text);
        }

        tr:hover td {
            background-color: #f8fafc;
        }

        /* Badges & Boutons */
        .badge {
            display: inline-block;
            padding: 0.25rem 0.6rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .badge-success {
            background-color: #d1fae5;
            color: #065f46;
        }

        .badge-danger {
            background-color: #fee2e2;
            color: #991b1b;
        }

        .btn-delete {
            color: var(--danger);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.85rem;
            padding: 0.4rem 0.8rem;
            border-radius: 8px;
            transition: all 0.2s;
            background-color: #fef2f2;
        }

        .btn-delete:hover {
            background-color: var(--danger);
            color: white;
        }

        /* Formulaire */
        .form-group {
            margin-bottom: 1.2rem;
        }

        label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 0.4rem;
            color: var(--text);
        }

        input, select {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 0.95rem;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
            background-color: #fff;
        }

        input:focus, select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        button[type="submit"] {
            width: 100%;
            padding: 0.85rem;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: background-color 0.2s;
            margin-top: 0.5rem;
        }

        button[type="submit"]:hover {
            background-color: var(--primary-hover);
        }
    </style>
</head>
<body>

<div class="container">

    <!-- Section Liste des Livres -->
    <div class="card">
        <h2>📚 Liste des Livres</h2>
        <div class="table-responsive">
            <table>
                <thead>
                <tr>
                    <th>Titre</th>
                    <th>Auteur</th>
                    <th>ISBN</th>
                    <th>Disponibilité</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="livre" items="${listelivre}">
                    <tr>
                        <td><strong>${livre.titre}</strong></td>
                        <td>${livre.auteur.nom} ${livre.auteur.prenom}</td>
                        <td><code>${livre.isbn}</code></td>
                        <td>
                            <c:choose>
                                <c:when test="${livre.disponible}">
                                    <span class="badge badge-success">Disponible</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-danger">Emprunté</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a class="btn-delete" href="${pageContext.request.contextPath}/livres?action=supprimer&id=${livre.id}">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listelivre}">
                    <tr>
                        <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                            Aucun livre disponible dans la bibliothèque.
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Section Formulaire -->
    <div class="card">
        <h2>➕ Ajouter un Livre</h2>
        <form action="${pageContext.request.contextPath}/livres" method="post">
            <input type="hidden" name="action" value="ajouter">

            <div class="form-group">
                <label for="titre">Titre du livre</label>
                <input type="text" id="titre" name="titre" placeholder="ex: Les Misérables" required>
            </div>

            <div class="form-group">
                <label for="isbn">Code ISBN</label>
                <input type="number" id="isbn" name="isbn" placeholder="ex: 9782070409228" required>
            </div>

            <div class="form-group">
                <label for="anneePublication">Date de Publication</label>
                <input type="date" id="anneePublication" name="anneePublication">
            </div>

            <div class="form-group">
                <label for="auteurId">Auteur</label>
                <select id="auteurId" name="auteurId" required>
                    <option value="" disabled selected>Sélectionner un auteur</option>
                    <option value="1">Auteur 1</option>
                    <option value="2">Auteur 2</option>
                </select>
            </div>

            <button type="submit">Ajouter à la collection</button>
        </form>
    </div>

</div>

</body>
</html>