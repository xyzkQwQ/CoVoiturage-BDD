CREATE TABLE type_vehicule(
   id_type_vehicule COUNTER,
   nom VARCHAR(50),
   consommation_moyenne VARCHAR(50),
   PRIMARY KEY(id_type_vehicule)
);

CREATE TABLE carburant(
   id_carburant COUNTER,
   nom VARCHAR(50),
   prix_unite CURRENCY,
   PRIMARY KEY(id_carburant)
);

CREATE TABLE trajet(
   id_trajet COUNTER,
   adresse_depart VARCHAR(50),
   heure_depart TIME,
   prix_trajet CURRENCY,
   type_trajet VARCHAR(50),
   descriptif_trajet VARCHAR(50),
   adresse_arrive VARCHAR(50),
   type_vehicule VARCHAR(50),
   PRIMARY KEY(id_trajet)
);

CREATE TABLE participation(
   id_participation COUNTER,
   statut VARCHAR(50),
   date_demande DATE,
   date_debut DATE,
   date_fin DATE,
   PRIMARY KEY(id_participation)
);

CREATE TABLE commentaire(
   id_commentaire COUNTER,
   note_com VARCHAR(50),
   date_com VARCHAR(50),
   PRIMARY KEY(id_commentaire)
);

CREATE TABLE notification(
   id_notif COUNTER,
   canal VARCHAR(50),
   PRIMARY KEY(id_notif)
);

CREATE TABLE session_formation(
   id_session COUNTER,
   date_debut DATE,
   date_fin DATE,
   PRIMARY KEY(id_session)
);

CREATE TABLE vehicule(
   id_vehicule COUNTER,
   modele VARCHAR(50),
   type_vehicule VARCHAR(50),
   type_carburant VARCHAR(50),
   nombre_place VARCHAR(50),
   estimation_consommation VARCHAR(50),
   id_carburant INT NOT NULL,
   id_type_vehicule INT NOT NULL,
   PRIMARY KEY(id_vehicule),
   FOREIGN KEY(id_carburant) REFERENCES carburant(id_carburant),
   FOREIGN KEY(id_type_vehicule) REFERENCES type_vehicule(id_type_vehicule)
);

CREATE TABLE utilisateur(
   id_utilisateur COUNTER,
   nom_ VARCHAR(50),
   prenom VARCHAR(50),
   email VARCHAR(50),
   numero_tel INT,
   fonction_afpa VARCHAR(50),
   photo_profil VARCHAR(50),
   statut_compte VARCHAR(50),
   date_creation INT,
   id_trajet INT NOT NULL,
   id_vehicule INT NOT NULL,
   PRIMARY KEY(id_utilisateur),
   FOREIGN KEY(id_trajet) REFERENCES trajet(id_trajet),
   FOREIGN KEY(id_vehicule) REFERENCES vehicule(id_vehicule)
);

CREATE TABLE employe(
   id_employe COUNTER,
   role VARCHAR(50),
   type_contrat VARCHAR(50),
   debut_contrat DATE,
   fin_contrat DATE,
   id_utilisateur INT NOT NULL,
   PRIMARY KEY(id_employe),
   UNIQUE(id_utilisateur),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE stagiaire(
   id_stagiaire COUNTER,
   id_utilisateur INT NOT NULL,
   PRIMARY KEY(id_stagiaire),
   UNIQUE(id_utilisateur),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE formateur(
   id_formateur COUNTER,
   referent VARCHAR(50),
   id_employe INT NOT NULL,
   PRIMARY KEY(id_formateur),
   UNIQUE(id_employe),
   FOREIGN KEY(id_employe) REFERENCES employe(id_employe)
);

CREATE TABLE formation(
   id_formation COUNTER,
   nom_formation VARCHAR(50),
   id_formateur INT NOT NULL,
   id_session INT NOT NULL,
   PRIMARY KEY(id_formation),
   FOREIGN KEY(id_formateur) REFERENCES formateur(id_formateur),
   FOREIGN KEY(id_session) REFERENCES session_formation(id_session)
);

CREATE TABLE concerne(
   id_trajet INT,
   id_participation INT,
   PRIMARY KEY(id_trajet, id_participation),
   FOREIGN KEY(id_trajet) REFERENCES trajet(id_trajet),
   FOREIGN KEY(id_participation) REFERENCES participation(id_participation)
);

CREATE TABLE participation_commentaire(
   id_participation INT,
   id_commentaire INT,
   PRIMARY KEY(id_participation, id_commentaire),
   FOREIGN KEY(id_participation) REFERENCES participation(id_participation),
   FOREIGN KEY(id_commentaire) REFERENCES commentaire(id_commentaire)
);

CREATE TABLE notifie(
   id_utilisateur INT,
   id_notif INT,
   PRIMARY KEY(id_utilisateur, id_notif),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur),
   FOREIGN KEY(id_notif) REFERENCES notification(id_notif)
);

CREATE TABLE inscrit(
   id_stagiaire INT,
   id_session INT,
   PRIMARY KEY(id_stagiaire, id_session),
   FOREIGN KEY(id_stagiaire) REFERENCES stagiaire(id_stagiaire),
   FOREIGN KEY(id_session) REFERENCES session_formation(id_session)
);

CREATE TABLE associe(
   id_vehicule INT,
   id_trajet INT,
   PRIMARY KEY(id_vehicule, id_trajet),
   FOREIGN KEY(id_vehicule) REFERENCES vehicule(id_vehicule),
   FOREIGN KEY(id_trajet) REFERENCES trajet(id_trajet)
);
