-- 1. Les livres de la catégorie Informatique parus après 2000
SELECT id_livre, cote, titre, annee_parution
FROM livre
WHERE id_categorie = 3 AND annee_parution > 2000
ORDER BY annee_parution ASC;
