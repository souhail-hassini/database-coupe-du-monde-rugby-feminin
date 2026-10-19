

create table Stade(
	id_stade INT AUTO_INCREMENT PRIMARY KEY NOT NULL ,
	nom_stade VARCHAR(50)NOT NULL,
	ville_stade VARCHAR(50)NOT NULL,
	capacite_stade INT  NOT NULL,
	CONSTRAINT chk_capacite_stade CHECK (capacite_stade > 0) 	

);


create table Score(
	essais_score INT CHECK(essais_score >= 0),
	transformation_score INT CHECK(transformation_score >= 0),
	penalites_score INT CHECK(penalites_score >= 0),
	drop_scrore INT CHECK(drop_scrore >= 0),
	id_match INT NOT NULL,
	FOREIGN KEY (id_match) REFERENCES Match(id_match) 
	#todo 

	#clé étrangère vers equipe)
	
);