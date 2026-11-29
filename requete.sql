-- 1. Les livres de la catégorie Informatique parus après 2000
SELECT id_livre, cote, titre, annee_parution
FROM livre
WHERE id_categorie = 3 AND annee_parution > 2000
ORDER BY annee_parution ASC;

-- 2. Les adhérents dont l'adresse e-mail commence par la lettre m
SELECT id_adherent, nom, prenom, email
FROM adherent
WHERE email ILIKE 'm%';

-- 3. Les emprunts effectués en octobre 2026
SELECT id_emprunt, date_emprunt, date_retour_prevue, date_retour
FROM emprunt
WHERE date_emprunt >= DATE '2026-10-01'
AND date_emprunt <  DATE '2026-11-01'
ORDER BY date_emprunt;

-- 4. Le code-barres, le titre du livre et la catégorie de chaue exemplaire
SELECT ex.code_barre, l.titre, c.libelle AS categorie
FROM exemplaire ex
JOIN livre l ON l.id_livre = ex.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE ex.etat = 'mauvais';

-- 5. Les livres d'Albert Camus avec leur catégorie
SELECT l.titre, c.libelle AS categorie
FROM auteur a
JOIN ecrire ec ON ec.id_auteur = a.id_auteur
JOIN livre l ON l.id_livre = ec.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE a.nom ILIKE 'Camus';

-- 6. L'historique des emprunts de Lova Rasoanaivo
SELECT em.date_emprunt, l.titre, em.date_retour
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
JOIN exemplaire ex ON ex.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = ex.id_livre
WHERE a.nom ILIKE 'Rasoanaivo' AND a.prenom ILIKE 'Lova'
ORDER BY em.date_emprunt DESC;

-- 7. Les filleuls d'Andrianina Rakotomalala
SELECT f.id_adherent, f.nom, f.prenom
FROM adherent f
JOIN adherent p ON p.id_adherent = f.id_parrain
WHERE p.nom ILIKE 'Rakotomalala' AND p.prenom ILIKE 'Andrianina';

-- 8. Les livres qui n'ont jamais été empruntés
SELECT l.id_livre, l.titre
FROM livre l
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt em    ON em.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
HAVING COUNT(em.id_emprunt) = 0;

-- 9. Les auteurs qui ont écrit ou co-écrit au moins deux livres
SELECT a.id_auteur, a.nom, a.prenom, COUNT(*) AS nb_livres
FROM auteur a
JOIN ecrire ec ON ec.id_auteur = a.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(*) >= 2;

-- 10. Les cinq livres les plus empruntés
SELECT l.titre, COUNT(em.id_emprunt) AS nb_emprunts
FROM livre l
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nb_emprunts DESC
LIMIT 5;

-- 11. le nombre d'emprunts rendus après la date prévue de chaque adherent
SELECT a.id_adherent, a.nom, a.prenom, COUNT(*) AS nb_retards
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nb_retards DESC;

-- 12. Le nombre de filleuls de chaque parrain 
SELECT p.id_adherent, p.nom, p.prenom, COUNT(f.id_adherent) AS nb_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom;

-- 14. Les adhérents qui ont actuellement plus d'un emprunt en cours
SELECT a.id_adherent, a.nom, a.prenom, COUNT(*) AS nb_emprunts_en_cours
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(*) > 1;

-- 15. Le nombre de livres, le nombre d'exemplaires et le nombre total d'emprunts de chaque categorie
SELECT c.libelle AS categorie,
    COUNT(DISTINCT l.id_livre)       AS nb_livres,
    COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
    COUNT(DISTINCT em.id_emprunt)    AS nb_emprunts
FROM categorie c
LEFT JOIN livre l       ON l.id_categorie = c.id_categorie
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt em    ON em.id_exemplaire = ex.id_exemplaire
GROUP BY c.id_categorie, c.libelle;