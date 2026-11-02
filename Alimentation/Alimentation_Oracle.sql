
-- alimentation de la table Edition Walid

INSERT ALL 
INTO P03_Edition (annee_edition,pays_hote) VALUES (1991,'Pays de Galles')
INTO P03_Edition (annee_edition,pays_hote) VALUES (1994,'Écosse')
INTO P03_Edition (annee_edition,pays_hote) VALUES (1998,'Pays-Bas')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2002,'Espagne')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2006,'Canada')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2010,'Angleterre')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2014,'France')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2017,'Irlande')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2022,'Nouvelle-Zélande')
INTO P03_Edition (annee_edition,pays_hote) VALUES (2025,'Angleterre')
SELECT * FROM dual;


-- Alimentation de la table Classement Walid

-- Édition 1991
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 17, 'A', 10, 1, 3)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 6, 'A', 2, 2, 5)     -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 19, 'A', 2, 3, 10)   -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 11, 'B', 10, 1, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 23, 'B', 5, 2, 9)    -- Suède
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 15, 'B', 0, 3, 12)   -- Japon
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 9, 'C', 9, 1, 1)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 18, 'C', 6, 2, 7)    -- Pays-Bas
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 24, 'C', 0, 3, 11)   -- URSS
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 3, 'D', 9, 1, 2)     -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 8, 'D', 4, 2, 6)     -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (1, 14, 'D', 1, 3, 8)    -- Italie
SELECT * FROM dual;

-- Édition 1994
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 9, 'A', 10, 1, 2)    -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 15, 'A', 4, 2, 8)    -- Japon
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 23, 'A', 1, 3, 10)   -- Suède
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 11, 'B', 10, 1, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 13, 'B', 4, 2, 7)    -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 22, 'B', 0, 3, 12)   -- Scottish Students
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 3, 'C', 10, 1, 1)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 7, 'C', 5, 2, 5)     -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 20, 'C', 0, 3, 11)   -- Russie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 19, 'D', 9, 1, 4)    -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 6, 'D', 6, 2, 6)     -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (2, 16, 'D', 0, 3, 9)    -- Kazakhstan
SELECT * FROM dual;

-- Édition 1998
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 3, 'A', 10, 1, 3)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 6, 'A', 4, 2, 4)     -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 18, 'A', 4, 3, 13)   -- Pays-Bas
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 23, 'A', 0, 4, 15)   -- Suède
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 9, 'B', 10, 1, 2)    -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 8, 'B', 5, 2, 7)     -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 19, 'B', 5, 3, 11)   -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 20, 'B', 0, 4, 16)   -- Russie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 17, 'C', 10, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 7, 'C', 5, 2, 6)     -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 14, 'C', 5, 3, 12)   -- Italie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 2, 'C', 0, 4, 14)    -- Allemagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 11, 'D', 8, 1, 8)    -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 4, 'D', 5, 2, 5)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 16, 'D', 4, 3, 9)    -- Kazakhstan
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (3, 13, 'D', 1, 4, 10)   -- Irlande
SELECT * FROM dual;

-- Édition 2002
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 17, 'A', 10, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 4, 'A', 5, 2, 5)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 19, 'A', 5, 3, 10)   -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 2, 'A', 0, 4, 16)    -- Allemagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 11, 'B', 9, 1, 3)    -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 9, 'B', 5, 2, 7)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 16, 'B', 5, 3, 11)   -- Kazakhstan
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 18, 'B', 0, 4, 15)   -- Pays-Bas
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 3, 'C', 9, 1, 2)     -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 8, 'C', 5, 2, 8)     -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 14, 'C', 5, 3, 12)   -- Italie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 15, 'C', 0, 4, 14)   -- Japon
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 6, 'D', 9, 1, 4)     -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 7, 'D', 4, 2, 6)     -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 21, 'D', 4, 3, 9)    -- Samoa
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (4, 13, 'D', 0, 4, 13)   -- Irlande
SELECT * FROM dual;

-- Édition 2006
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 17, 'A', 14, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 8, 'A', 4, 2, 9)     -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 16, 'A', 0, 3, 11)   -- Kazakhstan
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 3, 'B', 14, 1, 2)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 4, 'B', 6, 2, 7)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 13, 'B', 5, 3, 8)    -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 11, 'C', 10, 1, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 9, 'C', 9, 2, 5)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 1, 'C', 0, 3, 12)    -- Afrique du Sud
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 6, 'D', 10, 1, 4)    -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 7, 'D', 10, 2, 6)    -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (5, 21, 'D', 5, 3, 10)   -- Samoa
SELECT * FROM dual;

-- Édition 2010
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 17, 'A', 15, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 4, 'A', 10, 2, 3)    -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 1, 'A', 4, 3, 10)    -- Afrique du Sud
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 19, 'A', 1, 4, 9)    -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 3, 'B', 15, 1, 2)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 13, 'B', 10, 2, 7)   -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 9, 'B', 5, 3, 5)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 16, 'B', 0, 4, 11)   -- Kazakhstan
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 11, 'C', 13, 1, 4)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 6, 'C', 10, 2, 6)    -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 7, 'C', 5, 3, 8)     -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (6, 23, 'C', 1, 4, 12)   -- Suède
SELECT * FROM dual;

-- Édition 2014
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 3, 'A', 12, 1, 1)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 6, 'A', 12, 2, 2)    -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 8, 'A', 5, 3, 9)     -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 21, 'A', 0, 4, 11)   -- Samoa
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 13, 'B', 13, 1, 4)   -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 17, 'B', 11, 2, 5)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 9, 'B', 6, 3, 6)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 16, 'B', 0, 4, 12)   -- Kazakhstan
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 11, 'C', 14, 1, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 4, 'C', 8, 2, 7)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 19, 'C', 5, 3, 8)    -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (7, 1, 'C', 0, 4, 10)    -- Afrique du Sud
SELECT * FROM dual;

-- Édition 2017
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 17, 'A', 15, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 6, 'A', 9, 2, 5)     -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 19, 'A', 5, 3, 7)    -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 12, 'A', 0, 4, 12)   -- Hong Kong
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 3, 'B', 15, 1, 2)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 9, 'B', 11, 2, 4)    -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 8, 'B', 4, 3, 10)    -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 14, 'B', 0, 4, 9)    -- Italie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 11, 'C', 14, 1, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 13, 'C', 8, 2, 8)    -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 4, 'C', 6, 3, 6)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (8, 15, 'C', 0, 4, 11)   -- Japon
SELECT * FROM dual;

-- Édition 2021 (jouée en 2022)
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 17, 'A', 15, 1, 1)   -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 4, 'A', 8, 2, 6)     -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 19, 'A', 5, 3, 8)    -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 7, 'A', 2, 4, 10)    -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 6, 'B', 15, 1, 4)    -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 14, 'B', 9, 2, 5)    -- Italie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 9, 'B', 5, 3, 7)     -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 15, 'B', 0, 4, 12)   -- Japon
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 3, 'C', 14, 1, 2)    -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 11, 'C', 11, 2, 3)   -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 10, 'C', 4, 3, 9)    -- Fidji
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (9, 1, 'C', 1, 4, 11)    -- Afrique du Sud
SELECT * FROM dual;

-- Édition 2025
INSERT ALL
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 3, 'A', 15, 1, 1)   -- Angleterre
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 4, 'A', 8, 2, 8)    -- Australie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 9, 'A', 8, 3, 9)    -- États-Unis
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 21, 'A', 0, 4, 16)  -- Samoa
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 6, 'B', 15, 1, 2)   -- Canada
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 7, 'B', 10, 2, 5)   -- Écosse
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 10, 'B', 5, 3, 12)  -- Fidji
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 19, 'B', 2, 4, 13)  -- Pays de Galles
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 17, 'C', 15, 1, 3)  -- Nouvelle-Zélande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 13, 'C', 10, 2, 7)  -- Irlande
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 15, 'C', 5, 3, 11)  -- Japon
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 8, 'C', 1, 4, 14)   -- Espagne
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 11, 'D', 14, 1, 4)  -- France
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 1, 'D', 10, 2, 6)   -- Afrique du Sud
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 14, 'D', 7, 3, 10)  -- Italie
  INTO P03_Classement (id_edition, id_equipe, lettre_poule, pts_poule, pos_poule, pos_generale) VALUES (10, 5, 'D', 0, 4, 15)   -- Brésil
SELECT * FROM dual;


-- Alimentation de la table Match Souhail

-- Édition 1991 (Pays de Galles)
INSERT ALL
    -- Matchs de poule
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (1, TO_DATE('1991-04-06', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 2) -- Nouvelle-Zélande vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (2, TO_DATE('1991-04-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 2) -- Pays de Galles vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (3, TO_DATE('1991-04-10', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 1) -- Pays de Galles vs Nouvelle-Zélande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (4, TO_DATE('1991-04-06', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 5) -- France vs Japon
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (5, TO_DATE('1991-04-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 2) -- France vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (6, TO_DATE('1991-04-10', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 5) -- Japon vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (7, TO_DATE('1991-04-06', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 4) -- Pays-Bas vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (8, TO_DATE('1991-04-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 5) -- Pays-Bas vs URSS
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (9, TO_DATE('1991-04-10', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 2) -- États-Unis vs URSS
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (10, TO_DATE('1991-04-06', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 6) -- Angleterre vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (11, TO_DATE('1991-04-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 5) -- Angleterre vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (12, TO_DATE('1991-04-10', 'YYYY-MM-DD'), '14:30:00', 'poule', 1, 2) -- Italie vs Espagne
    -- Matchs de classement
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (13, TO_DATE('1991-04-11', 'YYYY-MM-DD'), '12:30:00', 'match de classement', 1, 3) -- Canada vs URSS
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (14, TO_DATE('1991-04-11', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 1, 3) -- Italie vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (15, TO_DATE('1991-04-11', 'YYYY-MM-DD'), '17:30:00', 'match de classement', 1, 3) -- Pays de Galles vs Pays-Bas
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (16, TO_DATE('1991-04-11', 'YYYY-MM-DD'), '19:30:00', 'match de classement', 1, 3) -- Japon vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (17, TO_DATE('1991-04-12', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 1, 3) -- Canada vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (18, TO_DATE('1991-04-12', 'YYYY-MM-DD'), '17:30:00', 'match de classement', 1, 3) -- Pays-Bas vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (19, TO_DATE('1991-04-13', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 1, 3) -- Finale Plate : Canada vs Espagne
    -- Phases finales (Cup)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (20, TO_DATE('1991-04-12', 'YYYY-MM-DD'), '14:30:00', 'demi-finale', 1, 3) -- Nouvelle-Zélande vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (21, TO_DATE('1991-04-12', 'YYYY-MM-DD'), '17:30:00', 'demi-finale', 1, 3) -- Angleterre vs France
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (22, TO_DATE('1991-04-14', 'YYYY-MM-DD'), '14:30:00', 'finale', 1, 3) -- Finale : Angleterre vs États-Unis
SELECT * FROM dual;

-- Edition 1994 (Écosse)
INSERT ALL
    -- Poule A (Melrose - id_stade = 7)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (23, TO_DATE('1994-04-11', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 7) -- Suède vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (24, TO_DATE('1994-04-13', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 7) -- Japon vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (25, TO_DATE('1994-04-15', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 7) -- Japon vs États-Unis
    -- Poule B (Meggetland Stadium - id_stade = 9)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (26, TO_DATE('1994-04-11', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 9) -- Étudiantes Écossaises vs France
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (27, TO_DATE('1994-04-13', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 9) -- Étudiantes Écossaises vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (28, TO_DATE('1994-04-15', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 9) -- France vs Irlande
    -- Poule C (Burnbrae Stadium - id_stade = 10)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (29, TO_DATE('1994-04-11', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 10) -- Angleterre vs Russie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (30, TO_DATE('1994-04-13', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 10) -- Écosse vs Russie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (31, TO_DATE('1994-04-15', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 10) -- Écosse vs Angleterre
    -- Poule D (Raeburn Place - id_stade = 8)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (32, TO_DATE('1994-04-11', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 8) -- Canada vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (33, TO_DATE('1994-04-13', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 8) -- Kazakhstan vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (34, TO_DATE('1994-04-15', 'YYYY-MM-DD'), '14:00:00', 'poule', 2, 8) -- Canada vs Kazakhstan
    -- Quarts de finale (17 avril 1994)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (35, TO_DATE('1994-04-17', 'YYYY-MM-DD'), '13:00:00', 'quart', 2, 9) -- États-Unis vs Irlande (Meggetland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (36, TO_DATE('1994-04-17', 'YYYY-MM-DD'), '14:30:00', 'quart', 2, 11) -- Angleterre vs Canada (Netherdale)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (37, TO_DATE('1994-04-17', 'YYYY-MM-DD'), '14:30:00', 'quart', 2, 8) -- France vs Japon (Raeburn Place)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (38, TO_DATE('1994-04-17', 'YYYY-MM-DD'), '16:00:00', 'quart', 2, 7) -- Écosse vs Pays de Galles (Melrose)
    -- Matchs de classement Consolations (Round Robin / Shield)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (39, TO_DATE('1994-04-18', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 2, 12) -- Kazakhstan vs Suède (Beveridge Park)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (40, TO_DATE('1994-04-19', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 2, 12) -- Russie vs Étudiantes Écossaises (Beveridge Park)
    -- Demi-finales (20 avril 1994 - jouées à Netherdale Stadium, id_stade = 11)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (41, TO_DATE('1994-04-20', 'YYYY-MM-DD'), '13:00:00', 'match de classement', 2, 11) -- Demi-finale Shield : Canada vs Japon
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (42, TO_DATE('1994-04-20', 'YYYY-MM-DD'), '15:00:00', 'match de classement', 2, 11) -- Demi-finale Shield : Écosse vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (43, TO_DATE('1994-04-20', 'YYYY-MM-DD'), '16:00:00', 'demi-finale', 2, 11) -- Demi-finale Cup : États-Unis vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (44, TO_DATE('1994-04-20', 'YYYY-MM-DD'), '18:00:00', 'demi-finale', 2, 11) -- Demi-finale Cup : Angleterre vs France
    -- Matchs de classement finaux (23 - 24 avril 1994)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (45, TO_DATE('1994-04-23', 'YYYY-MM-DD'), '13:00:00', 'match de classement', 2, 9) -- 7e place : Irlande vs Japon (Meggetland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (46, TO_DATE('1994-04-23', 'YYYY-MM-DD'), '15:00:00', 'match de classement', 2, 9) -- 5e place : Écosse vs Canada (Meggetland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (47, TO_DATE('1994-04-24', 'YYYY-MM-DD'), '13:00:00', 'match 3e place', 2, 8) -- 3e place : France vs Pays de Galles (Raeburn Place)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (48, TO_DATE('1994-04-24', 'YYYY-MM-DD'), '15:00:00', 'finale', 2, 8) -- Finale : Angleterre vs États-Unis (Raeburn Place)
SELECT * FROM dual;

-- Edition 1998 (Pays-Bas)

INSERT ALL
    -- Phase de Poules (1, 2 et 5 mai 1998) - Tous au NRCA d'Amsterdam
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (49, TO_DATE('1998-05-01', 'YYYY-MM-DD'), '14:00:00', 'poule', 3, 14) -- Pays-Bas vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (50, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '12:00:00', 'poule', 3, 14) -- Angleterre vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (51, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '14:00:00', 'poule', 3, 14) -- Espagne vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (52, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '16:00:00', 'poule', 3, 14) -- Russie vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (53, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '18:00:00', 'poule', 3, 14) -- Allemagne vs Nouvelle-Zélande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (54, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '12:00:00', 'poule', 3, 14) -- Italie vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (55, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '14:00:00', 'poule', 3, 14) -- France vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (56, TO_DATE('1998-05-02', 'YYYY-MM-DD'), '16:00:00', 'poule', 3, 14) -- Australie vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (57, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '12:00:00', 'poule', 3, 14) -- Canada vs Angleterre
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (58, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '14:00:00', 'poule', 3, 14) -- Pays-Bas vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (59, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '16:00:00', 'poule', 3, 14) -- Espagne vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (60, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '18:00:00', 'poule', 3, 14) -- Russie vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (61, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '12:00:00', 'poule', 3, 14) -- Nouvelle-Zélande vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (62, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '14:00:00', 'poule', 3, 14) -- Allemagne vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (63, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '16:00:00', 'poule', 3, 14) -- Australie vs France
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (64, TO_DATE('1998-05-05', 'YYYY-MM-DD'), '18:00:00', 'poule', 3, 14) -- Irlande vs Kazakhstan
    -- Quarts de finale et matchs de classement (9 mai 1998)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (65, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '12:00:00', 'quart', 3, 14) -- Quart de finale Cup : Angleterre vs Australie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (66, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '14:00:00', 'quart', 3, 14) -- Quart de finale Cup : Nouvelle-Zélande vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (67, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '16:00:00', 'quart', 3, 14) -- Quart de finale Cup : France vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (68, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '18:00:00', 'quart', 3, 14) -- Quart de finale Cup : États-Unis vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (69, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Pays-Bas vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (70, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Allemagne vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (71, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Kazakhstan vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (72, TO_DATE('1998-05-09', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Italie vs Russie
    -- Demi-finales et matchs de classement (12 mai 1998)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (73, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '14:00:00', 'demi-finale', 3, 14) -- Demi-finale Cup : Nouvelle-Zélande vs Angleterre
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (74, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '16:00:00', 'demi-finale', 3, 14) -- Demi-finale Cup : États-Unis vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (75, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Ireland vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (76, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Kazakhstan vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (77, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Netherlands vs Russia
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (78, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- Germany vs Sweden
    -- Finales et classements finaux (15 et 16 mai 1998)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (79, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '14:00:00', 'match 3e place', 3, 14) -- Petite finale : Angleterre vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (80, TO_DATE('1998-05-16', 'YYYY-MM-DD'), '16:00:00', 'finale', 3, 14) -- Finale : Nouvelle-Zélande vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (81, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- 11e/12e place (Italy vs Wales)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (82, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- 9e place (Ireland vs Kazakhstan)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (83, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- 15e/16e place (Russia vs Sweden)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (84, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 3, 14) -- 13e place (Netherlands vs Germany)
SELECT * FROM dual;

-- Edition 2002 (Espagne)

INSERT ALL
    -- 1er tour de poule (13 mai 2002)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (85, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '11:00:00', 'poule', 4, 15) -- Nouvelle-Zélande vs Allemagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (86, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '13:00:00', 'poule', 4, 15) -- Australie vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (87, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '15:00:00', 'poule', 4, 15) -- États-Unis vs Pays-Bas
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (88, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '17:00:00', 'poule', 4, 15) -- France vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (89, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '11:00:00', 'poule', 4, 16) -- Angleterre vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (90, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '13:00:00', 'poule', 4, 16) -- Espagne vs Japon
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (91, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '15:00:00', 'poule', 4, 16) -- Canada vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (92, TO_DATE('2002-05-13', 'YYYY-MM-DD'), '17:00:00', 'poule', 4, 16) -- Écosse vs Samoa
    -- 2e tour de poule (17 mai 2002) : vainqueurs contre vainqueurs, perdants contre perdants
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (93, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '11:00:00', 'poule', 4, 15) -- Nouvelle-Zélande vs Australie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (94, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '13:00:00', 'poule', 4, 15) -- Pays de Galles vs Allemagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (95, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '15:00:00', 'poule', 4, 15) -- France vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (96, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '17:00:00', 'poule', 4, 15) -- Kazakhstan vs Pays-Bas
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (97, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '11:00:00', 'poule', 4, 16) -- Angleterre vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (98, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '13:00:00', 'poule', 4, 16) -- Italie vs Japon
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (99, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '15:00:00', 'poule', 4, 16) -- Canada vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (100, TO_DATE('2002-05-17', 'YYYY-MM-DD'), '17:00:00', 'poule', 4, 16) -- Samoa vs Irlande
    -- Demi-finales (21 mai 2002)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (101, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '16:00:00', 'demi-finale', 4, 16) -- Nouvelle-Zélande vs France (RCDE)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (102, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '18:00:00', 'demi-finale', 4, 17) -- Angleterre vs Canada (Gérone)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (103, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 16) -- Places 5-8 : Écosse vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (104, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 4, 16) -- Places 5-8 : Australie vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (105, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 15) -- Places 9-12 : Pays de Galles vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (106, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 4, 15) -- Places 9-12 : Samoa vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (107, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 17) -- Places 13-16 : Irlande vs Allemagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (108, TO_DATE('2002-05-21', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 4, 17) -- Places 13-16 : Pays-Bas vs Japon
    -- Finales (25 mai 2002)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (109, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '14:00:00', 'match 3e place', 4, 15) -- France vs Canada (Stade olympique)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (110, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '16:30:00', 'finale', 4, 15) -- Nouvelle-Zélande vs Angleterre (Stade olympique)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (111, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 4, 17) -- 5e place : Australie vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (112, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 16) -- 7e place : États-Unis vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (113, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 4, 16) -- 9e place : Pays de Galles vs Samoa
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (114, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 15) -- 11e place : Kazakhstan vs Italie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (115, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 4, 17) -- 13e place : Irlande vs Japon
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (116, TO_DATE('2002-05-25', 'YYYY-MM-DD'), '10:00:00', 'match de classement', 4, 18) -- 15e place : Allemagne vs Pays-Bas (Saragosse)
SELECT * FROM dual;

-- Edition 2006 (Canada)

INSERT ALL
    -- Phase de Poules / Matchs de classement des poules (31 août, 4 et 8 septembre 2006)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (117, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 20) -- Nouvelle-Zélande vs Canada (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (118, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 21) -- Espagne vs Écosse (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (119, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 20) -- Kazakhstan vs Samoa (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (120, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 21) -- Angleterre vs États-Unis (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (121, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 20) -- Australie vs Afrique du Sud (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (122, TO_DATE('2006-08-31', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 21) -- Irlande vs France (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (123, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 21) -- Nouvelle-Zélande vs Samoa (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (124, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 20) -- Angleterre vs Afrique du Sud (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (125, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 21) -- Canada vs Espagne (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (126, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 20) -- Australie vs France (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (127, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 21) -- Kazakhstan vs Écosse (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (128, TO_DATE('2006-09-04', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 20) -- Irlande vs États-Unis (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (129, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 20) -- Nouvelle-Zélande vs Écosse (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (130, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '14:30:00', 'poule', 5, 21) -- Espagne vs Samoa (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (131, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 20) -- Canada vs Kazakhstan (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (132, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '17:30:00', 'poule', 5, 21) -- Angleterre vs France (St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (133, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 20) -- Australie vs États-Unis (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (134, TO_DATE('2006-09-08', 'YYYY-MM-DD'), '19:30:00', 'poule', 5, 21) -- Irlande vs Afrique du Sud (St. Albert)
    -- Demi-finales et matchs de classement (12 septembre 2006)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (135, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '14:30:00', 'demi-finale', 5, 20) -- Demi-finale Cup : Nouvelle-Zélande vs France (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (136, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '17:30:00', 'demi-finale', 5, 20) -- Demi-finale Cup : Canada vs Angleterre (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (137, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 21) -- États-Unis vs Australie (5e-8e place - St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (138, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 20) -- Irlande vs Écosse (5e-8e place - Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (139, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 21) -- Samoa vs Afrique du Sud (9e-12e place - St. Albert)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (140, TO_DATE('2006-09-12', 'YYYY-MM-DD'), '17:30:00', 'match de classement', 5, 20) -- Espagne vs Kazakhstan (9e-12e place - Ellerslie)
    -- Finales et matchs de classement finaux (16 et 17 septembre 2006)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (141, TO_DATE('2006-09-16', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 20) -- 11e/12e place : Kazakhstan vs Afrique du Sud (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (142, TO_DATE('2006-09-16', 'YYYY-MM-DD'), '17:30:00', 'match de classement', 5, 20) -- 9e/10e place : Espagne vs Samoa (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (143, TO_DATE('2006-09-16', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 20) -- 7e/8e place : Irlande vs Australie (Ellerslie)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (144, TO_DATE('2006-09-17', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 5, 19) -- 5e/6e place : Écosse vs États-Unis (Commonwealth Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (145, TO_DATE('2006-09-17', 'YYYY-MM-DD'), '14:30:00', 'match 3e place', 5, 19) -- Petite finale : Canada vs France (Commonwealth Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (146, TO_DATE('2006-09-17', 'YYYY-MM-DD'), '17:30:00', 'finale', 5, 19) -- Finale : Angleterre vs Nouvelle-Zélande (Commonwealth Stadium)
SELECT * FROM dual;

-- Edition 2010 (Angleterre)

INSERT ALL
    -- 1re journée (20 août 2010) - Surrey Sports Park (id_stade = 23)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (147, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '12:00:00', 'poule', 6, 23) -- Canada vs Écosse (match d'ouverture)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (148, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '14:00:00', 'poule', 6, 23) -- France vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (149, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '16:00:00', 'poule', 6, 23) -- Pays de Galles vs Australie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (150, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '18:00:00', 'poule', 6, 23) -- Nouvelle-Zélande vs Afrique du Sud
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (151, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '19:30:00', 'poule', 6, 23) -- États-Unis vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (152, TO_DATE('2010-08-20', 'YYYY-MM-DD'), '21:00:00', 'poule', 6, 23) -- Angleterre vs Irlande
    -- 2e journée (24 août 2010)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (153, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '12:00:00', 'poule', 6, 23) -- Pays de Galles vs Afrique du Sud
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (154, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '14:00:00', 'poule', 6, 23) -- Nouvelle-Zélande vs Australie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (155, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '16:00:00', 'poule', 6, 23) -- États-Unis vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (156, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '18:00:00', 'poule', 6, 23) -- Angleterre vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (157, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '19:30:00', 'poule', 6, 23) -- France vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (158, TO_DATE('2010-08-24', 'YYYY-MM-DD'), '21:00:00', 'poule', 6, 23) -- Canada vs Suède
    -- 3e journée (28 août 2010)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (159, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '12:00:00', 'poule', 6, 23) -- Nouvelle-Zélande vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (160, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '14:00:00', 'poule', 6, 23) -- Australie vs Afrique du Sud
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (161, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '16:00:00', 'poule', 6, 23) -- Irlande vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (162, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '18:00:00', 'poule', 6, 23) -- Angleterre vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (163, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '19:30:00', 'poule', 6, 23) -- Écosse vs Suède
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (164, TO_DATE('2010-08-28', 'YYYY-MM-DD'), '21:00:00', 'poule', 6, 23) -- France vs Canada
    -- Demi-finales et demi-finales de classement (1er septembre 2010)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (165, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '14:00:00', 'demi-finale', 6, 22) -- Nouvelle-Zélande vs France (Twickenham Stoop)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (166, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '19:30:00', 'demi-finale', 6, 22) -- Angleterre vs Australie (Twickenham Stoop)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (167, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 6, 23) -- Places 5-8 : Canada vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (168, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 6, 23) -- Places 5-8 : Irlande vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (169, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '17:00:00', 'match de classement', 6, 23) -- Places 9-12 : Afrique du Sud vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (170, TO_DATE('2010-09-01', 'YYYY-MM-DD'), '19:30:00', 'match de classement', 6, 23) -- Places 9-12 : Pays de Galles vs Suède
    -- Finales (5 septembre 2010)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (171, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '11:00:00', 'match de classement', 6, 23) -- 11e place : Suède vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (172, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '13:15:00', 'match de classement', 6, 23) -- 9e place : Pays de Galles vs Afrique du Sud
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (173, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '15:30:00', 'match de classement', 6, 23) -- 7e place : Irlande vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (174, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 6, 22) -- 5e place : États-Unis vs Canada
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (175, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '14:30:00', 'match 3e place', 6, 22) -- France vs Australie
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (176, TO_DATE('2010-09-05', 'YYYY-MM-DD'), '17:00:00', 'finale', 6, 22) -- Nouvelle-Zélande vs Angleterre
SELECT * FROM dual;

-- Edition 2014 (France)

INSERT ALL
    -- 1re journée (1er août 2014)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (177, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '13:00:00', 'poule', 7, 25) -- Angleterre vs Samoa (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (178, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '15:00:00', 'poule', 7, 25) -- Espagne vs Canada (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (179, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 25) -- États-Unis vs Irlande (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (180, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 24) -- Nouvelle-Zélande vs Kazakhstan (Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (181, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '19:00:00', 'poule', 7, 25) -- Australie vs Afrique du Sud (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (182, TO_DATE('2014-08-01', 'YYYY-MM-DD'), '20:45:00', 'poule', 7, 24) -- France vs Pays de Galles (Stade Jean-Bouin)
    -- 2e journée (5 août 2014)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (183, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '13:00:00', 'poule', 7, 25) -- Irlande vs Nouvelle-Zélande (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (184, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '15:00:00', 'poule', 7, 25) -- Canada vs Samoa (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (185, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 25) -- États-Unis vs Kazakhstan (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (186, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 24) -- Angleterre vs Espagne (Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (187, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '19:00:00', 'poule', 7, 25) -- Australie vs Pays de Galles (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (188, TO_DATE('2014-08-05', 'YYYY-MM-DD'), '20:45:00', 'poule', 7, 24) -- France vs Afrique du Sud (Stade Jean-Bouin)
    -- 3e journée (9 août 2014)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (189, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '13:00:00', 'poule', 7, 25) -- Pays de Galles vs Afrique du Sud (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (190, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '15:00:00', 'poule', 7, 25) -- Angleterre vs Canada (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (191, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 25) -- Espagne vs Samoa (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (192, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '17:00:00', 'poule', 7, 24) -- États-Unis vs Nouvelle-Zélande (Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (193, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '19:00:00', 'poule', 7, 25) -- Irlande vs Kazakhstan (CNR Marcoussis)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (194, TO_DATE('2014-08-09', 'YYYY-MM-DD'), '20:45:00', 'poule', 7, 24) -- France vs Australie (Stade Jean-Bouin)
    -- Demi-finales et demi-finales de classement (13 août 2014)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (195, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '14:00:00', 'demi-finale', 7, 24) -- Irlande vs Angleterre (Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (196, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '20:45:00', 'demi-finale', 7, 24) -- France vs Canada (Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (197, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '13:30:00', 'match de classement', 7, 25) -- Places 5-8 : Nouvelle-Zélande vs Pays de Galles
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (198, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '16:30:00', 'match de classement', 7, 25) -- Places 5-8 : Australie vs États-Unis
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (199, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '13:00:00', 'match de classement', 7, 25) -- Places 9-12 : Espagne vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (200, TO_DATE('2014-08-13', 'YYYY-MM-DD'), '16:00:00', 'match de classement', 7, 25) -- Places 9-12 : Afrique du Sud vs Samoa
    -- Finales (17 août 2014, Stade Jean-Bouin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (201, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '11:30:00', 'match de classement', 7, 24) -- 11e place : Samoa vs Kazakhstan
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (202, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '13:45:00', 'match de classement', 7, 24) -- 9e place : Espagne vs Afrique du Sud
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (203, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '14:15:00', 'match de classement', 7, 25) -- 7e place : Australie vs Pays de Galles (CNR)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (204, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '16:30:00', 'match de classement', 7, 25) -- 5e place : Nouvelle-Zélande vs États-Unis (CNR)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (205, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '16:30:00', 'match 3e place', 7, 24) -- France vs Irlande
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (206, TO_DATE('2014-08-17', 'YYYY-MM-DD'), '18:45:00', 'finale', 7, 24) -- Angleterre vs Canada
SELECT * FROM dual;

-- Edition 2017 (Irlande)

INSERT ALL
    -- Phase de Poules (9, 13 et 17 août 2017)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (207, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '14:00:00', 'poule', 8, 27) -- Nouvelle-Zélande vs Pays de Galles (UCD Bowl, Dublin - id = 27)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (208, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '14:30:00', 'poule', 8, 28) -- Angleterre vs Espagne (Queen's University, Belfast - id = 28)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (209, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '17:00:00', 'poule', 8, 27) -- États-Unis vs Italie (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (210, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '17:15:00', 'poule', 8, 28) -- Canada vs Hong Kong (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (211, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '19:30:00', 'poule', 8, 27) -- Irlande vs Australie (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (212, TO_DATE('2017-08-09', 'YYYY-MM-DD'), '19:45:00', 'poule', 8, 28) -- France vs Japon (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (213, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '12:00:00', 'poule', 8, 27) -- Nouvelle-Zélande vs Hong Kong (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (214, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '14:30:00', 'poule', 8, 27) -- Angleterre vs Italie (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (215, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '14:30:00', 'poule', 8, 28) -- Canada vs Galles (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (216, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '17:00:00', 'poule', 8, 27) -- États-Unis vs Espagne (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (217, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '17:15:00', 'poule', 8, 28) -- France vs Australie (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (218, TO_DATE('2017-08-13', 'YYYY-MM-DD'), '19:45:00', 'poule', 8, 27) -- Irlande vs Japon (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (219, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '12:00:00', 'poule', 8, 27) -- Canada vs Nouvelle-Zélande (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (220, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '12:00:00', 'poule', 8, 28) -- Pays de Galles vs Hong Kong (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (221, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '14:30:00', 'poule', 8, 27) -- Italie vs Espagne (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (222, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '14:30:00', 'poule', 8, 28) -- Australie vs Japon (Queen's University, Belfast)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (223, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '17:00:00', 'poule', 8, 27) -- Angleterre vs États-Unis (UCD Bowl, Dublin)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (224, TO_DATE('2017-08-17', 'YYYY-MM-DD'), '19:45:00', 'poule', 8, 27) -- Irlande vs France (UCD Bowl, Dublin)
    -- Demi-finales et matchs de classement (22 août 2017)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (225, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '13:00:00', 'demi-finale', 8, 26) -- Demi-finale Cup : Angleterre vs France (Kingspan Stadium - id = 26)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (226, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '17:00:00', 'demi-finale', 8, 26) -- Demi-finale Cup : Nouvelle-Zélande vs États-Unis (Kingspan Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (227, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 8, 26) -- Places 5-8 : Canada vs Pays de Galles (Kingspan Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (228, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 8, 28) -- Places 5-8 : Irlande vs Australie (Queen's University)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (229, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 8, 28) -- Espagne vs Hong Kong (9e-12e place, Queen's Univ. - id = 28)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (230, TO_DATE('2017-08-22', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 8, 28) -- Italie vs Japon (9e-12e place, Queen's Univ.)
    -- Finales et matchs de classement finaux (26 août 2017)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (231, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '11:30:00', 'match de classement', 8, 27) -- 11e/12e place : Hong Kong vs Japon (UCD Bowl - id = 27)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (232, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '14:00:00', 'match de classement', 8, 27) -- 9e/10e place : Espagne vs Italie (UCD Bowl)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (233, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 8, 26) -- 7e/8e place : Irlande vs Pays de Galles (Kingspan Stadium - id = 26)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (234, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '14:30:00', 'match de classement', 8, 26) -- 5e/6e place : Canada vs Australie (Kingspan Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (235, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '17:00:00', 'match 3e place', 8, 26) -- Petite finale : France vs États-Unis (Kingspan Stadium)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (236, TO_DATE('2017-08-26', 'YYYY-MM-DD'), '19:45:00', 'finale', 8, 26) -- Finale : Angleterre vs Nouvelle-Zélande (Kingspan Stadium)
SELECT * FROM dual;

-- Edition 2021, jouée en 2022 (Nouvelle-Zélande)

INSERT ALL
    -- Phase de Poules (8, 9, 15, 16, 22 et 23 octobre 2022)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (237, TO_DATE('2022-10-08', 'YYYY-MM-DD'), '14:15:00', 'poule', 9, 29) -- Afrique du Sud vs France (Eden Park, Auckland - id = 29)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (238, TO_DATE('2022-10-08', 'YYYY-MM-DD'), '16:45:00', 'poule', 9, 29) -- Fidji vs Angleterre (Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (239, TO_DATE('2022-10-08', 'YYYY-MM-DD'), '19:30:00', 'poule', 9, 29) -- Australie vs Nouvelle-Zélande (Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (240, TO_DATE('2022-10-09', 'YYYY-MM-DD'), '12:45:00', 'poule', 9, 30) -- États-Unis vs Italie (Okara Park / Northland Events Centre, Whangarei - id = 30)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (241, TO_DATE('2022-10-09', 'YYYY-MM-DD'), '15:15:00', 'poule', 9, 30) -- Japon vs Canada (Okara Park, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (242, TO_DATE('2022-10-09', 'YYYY-MM-DD'), '17:45:00', 'poule', 9, 30) -- Pays de Galles vs Écosse (Okara Park, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (243, TO_DATE('2022-10-15', 'YYYY-MM-DD'), '14:00:00', 'poule', 9, 32) -- Écosse vs Australie (Waitakere Stadium, Auckland - id = 32)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (244, TO_DATE('2022-10-15', 'YYYY-MM-DD'), '16:30:00', 'poule', 9, 32) -- États-Unis vs Japon (Waitakere Stadium, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (245, TO_DATE('2022-10-15', 'YYYY-MM-DD'), '19:15:00', 'poule', 9, 32) -- Nouvelle-Zélande vs Pays de Galles (Waitakere Stadium, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (246, TO_DATE('2022-10-16', 'YYYY-MM-DD'), '12:45:00', 'poule', 9, 29) -- France vs Angleterre (Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (247, TO_DATE('2022-10-16', 'YYYY-MM-DD'), '15:15:00', 'poule', 9, 29) -- Italie vs Canada (Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (248, TO_DATE('2022-10-16', 'YYYY-MM-DD'), '17:45:00', 'poule', 9, 29) -- Afrique du Sud vs Fidji (Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (249, TO_DATE('2022-10-22', 'YYYY-MM-DD'), '14:00:00', 'poule', 9, 30) -- Australie vs Pays de Galles (Okara Park, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (250, TO_DATE('2022-10-22', 'YYYY-MM-DD'), '16:30:00', 'poule', 9, 30) -- Nouvelle-Zélande vs Écosse (Okara Park, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (251, TO_DATE('2022-10-22', 'YYYY-MM-DD'), '19:15:00', 'poule', 9, 30) -- France vs Fidji (Okara Park, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (252, TO_DATE('2022-10-23', 'YYYY-MM-DD'), '12:45:00', 'poule', 9, 32) -- Angleterre vs Afrique du Sud (Waitakere Stadium, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (253, TO_DATE('2022-10-23', 'YYYY-MM-DD'), '15:15:00', 'poule', 9, 32) -- Canada vs États-Unis (Waitakere Stadium, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (254, TO_DATE('2022-10-23', 'YYYY-MM-DD'), '17:45:00', 'poule', 9, 32) -- Japon vs Italie (Waitakere Stadium, Auckland)
    -- Quarts de finale (29 et 30 octobre 2022 au Okara Park / Northland Events Centre, Whangarei)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (255, TO_DATE('2022-10-29', 'YYYY-MM-DD'), '16:30:00', 'quart', 9, 30) -- Quart de finale 1 : France vs Italie (id = 30)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (256, TO_DATE('2022-10-29', 'YYYY-MM-DD'), '19:30:00', 'quart', 9, 30) -- Quart de finale 2 : Nouvelle-Zélande vs Pays de Galles (id = 30)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (257, TO_DATE('2022-10-30', 'YYYY-MM-DD'), '13:30:00', 'quart', 9, 30) -- Quart de finale 3 : Angleterre vs Australie (id = 30)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (258, TO_DATE('2022-10-30', 'YYYY-MM-DD'), '16:30:00', 'quart', 9, 30) -- Quart de finale 4 : Canada vs États-Unis (id = 30)
    -- Demi-finales (5 novembre 2022 à l'Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (259, TO_DATE('2022-11-05', 'YYYY-MM-DD'), '16:30:00', 'demi-finale', 9, 29) -- Demi-finale 1 : Nouvelle-Zélande vs France (Eden Park - id = 29)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (260, TO_DATE('2022-11-05', 'YYYY-MM-DD'), '19:30:00', 'demi-finale', 9, 29) -- Demi-finale 2 : Angleterre vs Canada (Eden Park)
    -- Finales et match pour la 3e place (12 novembre 2022 à l'Eden Park, Auckland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (261, TO_DATE('2022-11-12', 'YYYY-MM-DD'), '16:30:00', 'match 3e place', 9, 29) -- Petite finale : France vs Canada (Eden Park)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (262, TO_DATE('2022-11-12', 'YYYY-MM-DD'), '19:30:00', 'finale', 9, 29) -- Finale : Nouvelle-Zélande vs Angleterre (Eden Park)
SELECT * FROM dual;

-- Edition 2025 (Angleterre) : 24 matchs de poule + 4 quarts + 2 demies + 3e place + finale = 32 matchs

INSERT ALL
    -- Journée 1
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (263, TO_DATE('2025-08-22', 'YYYY-MM-DD'), '19:30:00', 'poule', 10, 34) -- Angleterre vs États-Unis (Sunderland)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (264, TO_DATE('2025-08-23', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 39) -- Australie vs Samoa (Salford)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (265, TO_DATE('2025-08-23', 'YYYY-MM-DD'), '14:45:00', 'poule', 10, 39) -- Écosse vs Pays de Galles (Salford)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (266, TO_DATE('2025-08-23', 'YYYY-MM-DD'), '17:30:00', 'poule', 10, 40) -- Canada vs Fidji (York)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (267, TO_DATE('2025-08-23', 'YYYY-MM-DD'), '20:15:00', 'poule', 10, 37) -- France vs Italie (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (268, TO_DATE('2025-08-24', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 38) -- Irlande vs Japon (Northampton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (269, TO_DATE('2025-08-24', 'YYYY-MM-DD'), '14:45:00', 'poule', 10, 38) -- Afrique du Sud vs Brésil (Northampton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (270, TO_DATE('2025-08-24', 'YYYY-MM-DD'), '17:30:00', 'poule', 10, 40) -- Nouvelle-Zélande vs Espagne (York)
    -- Journée 2
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (271, TO_DATE('2025-08-30', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 39) -- Canada vs Pays de Galles (Salford)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (272, TO_DATE('2025-08-30', 'YYYY-MM-DD'), '14:45:00', 'poule', 10, 39) -- Écosse vs Fidji (Salford)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (273, TO_DATE('2025-08-30', 'YYYY-MM-DD'), '17:00:00', 'poule', 10, 38) -- Angleterre vs Samoa (Northampton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (274, TO_DATE('2025-08-30', 'YYYY-MM-DD'), '19:30:00', 'poule', 10, 40) -- États-Unis vs Australie (York)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (275, TO_DATE('2025-08-31', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 38) -- Irlande vs Espagne (Northampton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (276, TO_DATE('2025-08-31', 'YYYY-MM-DD'), '14:00:00', 'poule', 10, 37) -- Nouvelle-Zélande vs Japon (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (277, TO_DATE('2025-08-31', 'YYYY-MM-DD'), '15:30:00', 'poule', 10, 40) -- Italie vs Afrique du Sud (York)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (278, TO_DATE('2025-08-31', 'YYYY-MM-DD'), '16:45:00', 'poule', 10, 37) -- France vs Brésil (Exeter)
    -- Journée 3
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (279, TO_DATE('2025-09-06', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 37) -- Canada vs Écosse (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (280, TO_DATE('2025-09-06', 'YYYY-MM-DD'), '13:30:00', 'poule', 10, 40) -- États-Unis vs Samoa (York)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (281, TO_DATE('2025-09-06', 'YYYY-MM-DD'), '14:45:00', 'poule', 10, 37) -- Pays de Galles vs Fidji (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (282, TO_DATE('2025-09-06', 'YYYY-MM-DD'), '17:00:00', 'poule', 10, 35) -- Angleterre vs Australie (Brighton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (283, TO_DATE('2025-09-07', 'YYYY-MM-DD'), '12:00:00', 'poule', 10, 40) -- Japon vs Espagne (York)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (284, TO_DATE('2025-09-07', 'YYYY-MM-DD'), '14:00:00', 'poule', 10, 38) -- Italie vs Brésil (Northampton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (285, TO_DATE('2025-09-07', 'YYYY-MM-DD'), '14:45:00', 'poule', 10, 35) -- Nouvelle-Zélande vs Irlande (Brighton)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (286, TO_DATE('2025-09-07', 'YYYY-MM-DD'), '16:45:00', 'poule', 10, 38) -- France vs Afrique du Sud (Northampton)
    -- Quarts de finale
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (287, TO_DATE('2025-09-13', 'YYYY-MM-DD'), '13:00:00', 'quart', 10, 37) -- 1er C vs 2e D : Nouvelle-Zélande vs Afrique du Sud (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (288, TO_DATE('2025-09-13', 'YYYY-MM-DD'), '16:00:00', 'quart', 10, 36) -- 1er B vs 2e A : Canada vs Australie (Bristol)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (289, TO_DATE('2025-09-14', 'YYYY-MM-DD'), '13:00:00', 'quart', 10, 37) -- 1er D vs 2e C : France vs Irlande (Exeter)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (290, TO_DATE('2025-09-14', 'YYYY-MM-DD'), '16:00:00', 'quart', 10, 36) -- 1er A vs 2e B : Angleterre vs Écosse (Bristol)
    -- Demi-finales
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (291, TO_DATE('2025-09-19', 'YYYY-MM-DD'), '19:00:00', 'demi-finale', 10, 36) -- Canada vs Nouvelle-Zélande (Bristol)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (292, TO_DATE('2025-09-20', 'YYYY-MM-DD'), '15:30:00', 'demi-finale', 10, 36) -- Angleterre vs France (Bristol)
    -- Match pour la 3e place et finale
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (293, TO_DATE('2025-09-27', 'YYYY-MM-DD'), '12:30:00', 'match 3e place', 10, 33) -- Nouvelle-Zélande vs France (Twickenham)
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (294, TO_DATE('2025-09-27', 'YYYY-MM-DD'), '16:00:00', 'finale', 10, 33) -- Angleterre vs Canada (Twickenham)
SELECT * FROM dual;

-- Edition 1998 : matchs de classement des places 5 à 8 (ajoutés ensuite, id_match 295 à 298)
INSERT ALL
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (295, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 3, 14) -- Places 5-8 : Australie vs Espagne
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (296, TO_DATE('1998-05-12', 'YYYY-MM-DD'), '18:00:00', 'match de classement', 3, 14) -- Places 5-8 : Écosse vs France
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (297, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '12:00:00', 'match de classement', 3, 14) -- 5e place : Australie vs Écosse
    INTO P03_Match (id_match, date_match, heure_match, phase_match, id_edition, id_stade) VALUES (298, TO_DATE('1998-05-15', 'YYYY-MM-DD'), '16:00:00', 'match de classement', 3, 14) -- 7e place : Espagne vs France
SELECT * FROM dual;


COMMIT;

