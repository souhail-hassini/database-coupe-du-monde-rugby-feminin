CREATE TABLE P03_Stade(

	id_stade INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
	nom_stade VARCHAR(50)NOT NULL,
	ville_stade VARCHAR(50)NOT NULL,
	capacite_stade INT  NOT NULL,
	CONSTRAINT chk_capacite_stade CHECK (capacite_stade > 0)

);


CREATE TABLE P03_Equipe(

    id_equipe INT AUTO_INCREMENT PRIMARY KEY,
    nom_equipe VARCHAR(100) UNIQUE NOT NULL

);


CREATE TABLE P03_Joueuse(

    id_joueuse INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nom_joueuse VARCHAR(100) NOT NULL,
    prenom_joueuse VARCHAR(100) NOT NULL,
    date_naissance DATE NOT NULL,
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
    )),
    id_equipe INT NOT NULL REFERENCES P03_Equipe(id_equipe)
        );

CREATE TABLE P03_Edition(
	id_edition INT AUTO_INCREMENT PRIMARY KEY,
	annee_edition INT NOT NULL UNIQUE,
	pays_edition VARCHAR(50) NOT NULL
				);

CREATE TABLE P03_Match (

	id_match INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
	date_match DATE NOT NULL,
	heure_match TIME NOT NULL,
    phase_match VARCHAR(50) NOT NULL,
    id_edition BIGINT UNSIGNED NOT NULL,
	id_stade INT NOT NULL,

	CHECK (phase_match IN ('Poule','Quart','Demi-Finale','Match-Classement','Match 3e Place','Finale')),
	FOREIGN KEY (id_edition) REFERENCES P03_Edition(id_edition),
	FOREIGN KEY (id_stade) REFERENCES P03_Stade(id_stade)

) ;

CREATE TABLE P03_Participation(
    id_match INT NOT NULL,
    id_equipe INT NOT NULL,
    est_domicile INT NOT NULL CHECK (est_domicile IN (0,1)),

    PRIMARY KEY (id_match, id_equipe),
    FOREIGN KEY (id_match) REFERENCES P03_Match(id_match),
    FOREIGN KEY (id_equipe) REFERENCES P03_Equipe(id_equipe)
) ;

CREATE TABLE P03_Score(
    id_match INT NOT NULL,
    id_equipe INT NOT NULL,
    essais_score INT NOT NULL DEFAULT 0 CHECK (essais_score >= 0),
    transformation_score INT NOT NULL DEFAULT 0 CHECK (transformation_score >= 0),
    penalites_score INT NOT NULL DEFAULT 0 CHECK (penalites_score >= 0),
    drop_score INT NOT NULL DEFAULT 0 CHECK (drop_score >= 0),

    PRIMARY KEY (id_match, id_equipe),
    FOREIGN KEY (id_match) REFERENCES P03_Match(id_match),
    FOREIGN KEY (id_equipe) REFERENCES P03_Equipe(id_equipe)
);


CREATE TABLE P03_Feuille_Match (

	titulaire INT NOT NULL,
	id_match INT NOT NULL,
	id_joueuse INT NOT NULL,

	CHECK ( titulaire IN(0,1)),
	FOREIGN KEY (id_match) REFERENCES P03_Match (id_match),
	FOREIGN KEY (id_joueuse) REFERENCES P03_Joueuse (id_joueuse),
	PRIMARY KEY (id_match, id_joueuse)
);
