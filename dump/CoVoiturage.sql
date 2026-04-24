CREATE TABLE type_vehicule(
   id_type_vehicule SERIAL,
   nom VARCHAR(50)  NOT NULL,
   consommation_moyenne VARCHAR(50)  NOT NULL,
   PRIMARY KEY(id_type_vehicule)
);

CREATE TABLE carburant(
   id_carburant SERIAL,
   nom VARCHAR(50)  NOT NULL,
   prix_unite MONEY NOT NULL,
   PRIMARY KEY(id_carburant)
);

CREATE TABLE commentaire(
   id_commentaire SERIAL,
   note_com VARCHAR(50)  NOT NULL,
   date_com VARCHAR(50)  NOT NULL,
   PRIMARY KEY(id_commentaire)
);

CREATE TABLE session_formation(
   id_session SERIAL,
   date_debut DATE NOT NULL,
   date_fin DATE NOT NULL,
   PRIMARY KEY(id_session)
);

CREATE TABLE formation(
   id_formation SERIAL,
   nom VARCHAR(50)  NOT NULL,
   id_session INTEGER NOT NULL,
   PRIMARY KEY(id_formation),
   FOREIGN KEY(id_session) REFERENCES session_formation(id_session)
);

CREATE TABLE preference_notification(
   id_pref SERIAL,
   notif_email BOOLEAN NOT NULL,
   notif_sms BOOLEAN NOT NULL,
   notif_appli BOOLEAN NOT NULL,
   PRIMARY KEY(id_pref)
);

CREATE TABLE centre_formation(
   id_centre SERIAL,
   nom_centre VARCHAR(50)  NOT NULL,
   horaire_ouverture VARCHAR(50)  NOT NULL,
   adresse VARCHAR(50)  NOT NULL,
   PRIMARY KEY(id_centre)
);

CREATE TABLE vehicule(
   id_vehicule SERIAL,
   modele VARCHAR(50)  NOT NULL,
   nombre_place VARCHAR(50)  NOT NULL,
   estimation_consommation VARCHAR(50)  NOT NULL,
   id_carburant INTEGER NOT NULL,
   id_type_vehicule INTEGER NOT NULL,
   PRIMARY KEY(id_vehicule),
   FOREIGN KEY(id_carburant) REFERENCES carburant(id_carburant),
   FOREIGN KEY(id_type_vehicule) REFERENCES type_vehicule(id_type_vehicule)
);

CREATE TABLE utilisateur(
   id_utilisateur SERIAL,
   nom_ VARCHAR(50)  NOT NULL,
   prenom VARCHAR(50)  NOT NULL,
   email VARCHAR(50)  NOT NULL,
   numero_tel VARCHAR(50)  NOT NULL,
   photo_profil VARCHAR(50) ,
   statut_compte VARCHAR(50)  NOT NULL,
   date_creation DATE NOT NULL,
   id_pref INTEGER NOT NULL,
   id_vehicule INTEGER NOT NULL,
   PRIMARY KEY(id_utilisateur),
   FOREIGN KEY(id_pref) REFERENCES preference_notification(id_pref),
   FOREIGN KEY(id_vehicule) REFERENCES vehicule(id_vehicule)
);

CREATE TABLE trajet(
   id_trajet SERIAL,
   adresse_depart VARCHAR(50)  NOT NULL,
   heure_depart TIME NOT NULL,
   prix_trajet MONEY NOT NULL,
   type_trajet VARCHAR(50)  NOT NULL,
   adresse_arrive VARCHAR(50)  NOT NULL,
   id_vehicule INTEGER NOT NULL,
   id_utilisateur INTEGER NOT NULL,
   PRIMARY KEY(id_trajet),
   FOREIGN KEY(id_vehicule) REFERENCES vehicule(id_vehicule),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE participation(
   id_participation SERIAL,
   statut VARCHAR(50)  NOT NULL,
   date_demande DATE NOT NULL,
   date_debut DATE NOT NULL,
   date_fin DATE NOT NULL,
   id_utilisateur INTEGER NOT NULL,
   id_trajet INTEGER NOT NULL,
   PRIMARY KEY(id_participation),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur),
   FOREIGN KEY(id_trajet) REFERENCES trajet(id_trajet)
);

CREATE TABLE employe(
   id_employe SERIAL,
   role VARCHAR(50)  NOT NULL,
   type_contrat VARCHAR(50)  NOT NULL,
   debut_contrat DATE NOT NULL,
   fin_contrat DATE NOT NULL,
   id_utilisateur INTEGER NOT NULL,
   PRIMARY KEY(id_employe),
   UNIQUE(id_utilisateur),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE stagiaire(
   id_stagiaire SERIAL,
   id_utilisateur INTEGER NOT NULL,
   PRIMARY KEY(id_stagiaire),
   UNIQUE(id_utilisateur),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE notification(
   id_notif SERIAL,
   message VARCHAR(50)  NOT NULL,
   canal VARCHAR(50)  NOT NULL,
   id_utilisateur INTEGER NOT NULL,
   PRIMARY KEY(id_notif),
   FOREIGN KEY(id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE formateur(
   id_formateur SERIAL,
   id_employe INTEGER NOT NULL,
   PRIMARY KEY(id_formateur),
   UNIQUE(id_employe),
   FOREIGN KEY(id_employe) REFERENCES employe(id_employe)
);

CREATE TABLE participation_commentaire(
   id_participation INTEGER,
   id_commentaire INTEGER,
   PRIMARY KEY(id_participation, id_commentaire),
   FOREIGN KEY(id_participation) REFERENCES participation(id_participation),
   FOREIGN KEY(id_commentaire) REFERENCES commentaire(id_commentaire)
);

CREATE TABLE inscrit(
   id_stagiaire INTEGER,
   id_session INTEGER,
   PRIMARY KEY(id_stagiaire, id_session),
   FOREIGN KEY(id_stagiaire) REFERENCES stagiaire(id_stagiaire),
   FOREIGN KEY(id_session) REFERENCES session_formation(id_session)
);

CREATE TABLE forme(
   id_formation INTEGER,
   id_formateur INTEGER,
   referent BOOLEAN NOT NULL,
   PRIMARY KEY(id_formation, id_formateur),
   FOREIGN KEY(id_formation) REFERENCES formation(id_formation),
   FOREIGN KEY(id_formateur) REFERENCES formateur(id_formateur)
);
