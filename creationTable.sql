

CREATE TABLE P03_Stade(

	id_stade INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
	nom_stade VARCHAR(50)NOT NULL,
	ville_stade VARCHAR(50)NOT NULL,
	capacite_stade INT  NOT NULL,
	CONSTRAINT chk_capacite_stade CHECK (capacite_stade > 0) 	

);


CREATE TABLE P03_Score(

	essais_score INT CHECK(essais_score >= 0),
	transformation_score INT CHECK(transformation_score >= 0),
	penalites_score INT CHECK(penalites_score >= 0),
	drop_scrore INT CHECK(drop_scrore >= 0),
<<<<<<< HEAD
	

	FOREIGN KEY (id_match) REFERENCES Match(id_match),
	
=======
	id_match INT NOT NULL, 


	FOREIGN KEY (id_match) REFERENCES P03_Match(id_match)

>>>>>>> 07b3b69a0c435c59ecaf877d6168abb3421fa7c7
);



CREATE TABLE P03_Match ( 

	id_match INT AUTO_INCREMENT PRIMARY KEY NOT NULL, 
	date_match DATE NOT NULL, 
	heure_match TIME NOT NULL, 
    phase_match VARCHAR(50) NOT NULL, 
	id_edition INT NOT NULL, 
	id_stade INT NOT NULL, 

	CHECK (phase_match IN ('Poule','Quart','Demi-Finale','Match-Classement','Match 3e Place','Finale')), 
	FOREIGN KEY (id_edition) REFERENCES P03_Edition(id_edition), 
	FOREIGN KEY (id_stade) REFERENCES P03_Stade(id_stade), 

)

CREATE TABLE P03_Feuille_Match ( 

	titulaire INT NOT NULL, 
	id_match INT NOT NULL, 
	id_joueuse INT NOT NULL, 
	
	CHECK ( titulaire IN(0,1)), 
	FOREIGN KEY (id_match) REFERENCES P03_Match (id_match), 
	FOREIGN KEY (id_joueuse) REFERENCES P03_Joueuse (id_joueuse), 
	PRIMARY KEY (id_match, id_joueuse)
); 

