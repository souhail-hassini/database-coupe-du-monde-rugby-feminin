
SET NAMES 'utf8';

-- Suppression des anciennes tables 

DROP VIEW  IF EXISTS P03_V_Score_totale;
DROP TABLE IF EXISTS P03_Feuille_Match CASCADE ;
DROP TABLE IF EXISTS P03_Score CASCADE;
DROP TABLE IF EXISTS P03_Classement CASCADE;
DROP TABLE IF EXISTS P03_Match CASCADE;
DROP TABLE IF EXISTS P03_Joueuse CASCADE;
DROP TABLE IF EXISTS P03_Edition CASCADE;
DROP TABLE IF EXISTS P03_Equipe CASCADE;
DROP TABLE IF EXISTS P03_Stade CASCADE;

CREATE TABLE P03_Stade (

    id_stade SERIAL PRIMARY KEY,
    nom_stade VARCHAR(50) NOT NULL,
    ville_stade VARCHAR(50) NOT NULL,
    capacite_stade INT NOT NULL,

    CONSTRAINT chk_capacite_stade CHECK (capacite_stade > 0)
);

CREATE TABLE P03_Equipe (

    id_equipe SERIAL PRIMARY KEY,
    nom_equipe VARCHAR(100) UNIQUE NOT NULL

);
CREATE  TABLE P03_Joueuse (

    id_joueuse SERIAL PRIMARY KEY,
    nom_joueuse VARCHAR(100) NOT NULL,
    prenom_joueuse VARCHAR(100) NOT NULL,
    date_naissance DATE NULL,
    poste VARCHAR(30) NOT NULL CHECK (poste IN (
        'pilier',
        'talonneur',
        'deuxième ligne',
        'troisième ligne',
        'demi de mêlée',
        'demi d''ouverture',
        'centre',
        'ailier',
        'arrière'
    ) 
    
),

    id_equipe INTEGER NOT NULL, 

     FOREIGN KEY (id_equipe) REFERENCES P03_Equipe(id_equipe)
);

CREATE TABLE P03_Edition (

    id_edition SERIAL PRIMARY KEY,
    annee_edition INT NOT NULL UNIQUE CHECK (annee_edition >=  1991),
    pays_hote VARCHAR(50) NOT NULL
);

CREATE TABLE P03_Match (
    id_match SERIAL PRIMARY KEY,
    date_match DATE NOT NULL,
    heure_match TIME NOT NULL,
    phase_match VARCHAR(50) NOT NULL,
    id_edition INTEGER NOT NULL,
    id_stade INTEGER NOT NULL,

    CHECK (phase_match IN ('poule','quart','demi-finale','match de classement','match 3e place','finale')),

    FOREIGN KEY (id_edition) REFERENCES P03_Edition(id_edition),
    FOREIGN KEY (id_stade) REFERENCES P03_Stade(id_stade)
);

CREATE TABLE P03_Classement (

    id_edition INTEGER NOT NULL,
    id_equipe INTEGER NOT NULL,
    lettre_poule CHAR(1) NOT NULL CHECK ( lettre_poule IN ('A' , 'B' , 'C' , 'D')), 

    pts_poule INT NOT NULL CHECK (pts_poule >= 0) ,
    pos_poule INT NOT NULL CHECK (pos_poule >= 1), 
    pos_generale INT NOT NULL CHECK (pos_generale >= 1), 

    PRIMARY KEY (id_edition, id_equipe),
    UNIQUE (id_edition, lettre_poule, pos_poule),
    FOREIGN KEY (id_edition) REFERENCES P03_Edition(id_edition),
    FOREIGN KEY (id_equipe) REFERENCES P03_Equipe(id_equipe) 
 
);


CREATE TABLE P03_Score (

    id_match INTEGER NOT NULL,
    id_equipe INTEGER NOT NULL,
    essais INT NOT NULL DEFAULT 0 CHECK (essais >= 0),
    transformations INT NOT NULL DEFAULT 0 CHECK (transformations >= 0),
    penalites INT NOT NULL DEFAULT 0 CHECK (penalites >= 0),
    drops INT NOT NULL DEFAULT 0 CHECK (drops >= 0),

    CHECK (transformations <= essais),
    PRIMARY KEY (id_match, id_equipe),
    FOREIGN KEY (id_match) REFERENCES P03_Match(id_match),
    FOREIGN KEY (id_equipe) REFERENCES P03_Equipe(id_equipe)
);

-- Score total dérivé, donc calculé et non stocké, l'essai valait 4 points en 1991
 
CREATE VIEW P03_V_Score_totale AS
SELECT s.id_match, s.id_equipe, s.essais, s.transformations, s.penalites, s.drops,
       CASE WHEN e.annee_edition < 1992 THEN 4 ELSE 5 END * s.essais
       + 2 * s.transformations + 3 * s.penalites + 3 * s.drops AS score
FROM P03_Score s
JOIN P03_Match   m ON m.id_match   = s.id_match
JOIN P03_Edition e ON e.id_edition = m.id_edition;
 



CREATE TABLE P03_Feuille_Match (

    id_match INTEGER NOT NULL,
    id_joueuse INTEGER NOT NULL,
    titulaire INTEGER NOT NULL,

    CHECK (titulaire IN (0,1)),

    FOREIGN KEY (id_match) REFERENCES P03_Match (id_match),
	FOREIGN KEY (id_joueuse) REFERENCES P03_Joueuse (id_joueuse),

	PRIMARY KEY (id_match, id_joueuse)


);



