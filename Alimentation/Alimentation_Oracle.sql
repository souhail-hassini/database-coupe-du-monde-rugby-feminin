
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

COMMIT;

