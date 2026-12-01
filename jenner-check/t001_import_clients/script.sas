/* Import de la base de données clients (rows inlined from clients.csv) */
DATA RESULT.CLIENTS;
	LENGTH NUM_CLIENT $9. ACTIF 3 DATE_CREATION_COMPTE 8 A_ETE_PARRAINE $3. GENRE $5. DATE_NAISSANCE 8 INSCRIT_NL 3;
	FORMAT NUM_CLIENT $9. ACTIF 3. DATE_CREATION_COMPTE DDMMYY10. A_ETE_PARRAINE $3. GENRE $5. DATE_NAISSANCE DDMMYY10. INSCRIT_NL 3.;
	INFILE DATALINES DLM=";" DSD MISSOVER FIRSTOBS=2; 
	INFORMAT DATE_CREATION_COMPTE DATE_NAISSANCE DDMMYY10.;
	INPUT NUM_CLIENT $ ACTIF  DATE_CREATION_COMPTE A_ETE_PARRAINE $ GENRE $ DATE_NAISSANCE  INSCRIT_NL ;
	LABEL 
			NUM_CLIENT ="Numéro client"
			ACTIF      ="Client actif"
			DATE_CREATION_COMPTE = "Date de création de compte"
			GENRE = "Genre"
			A_ETE_PARRAINE = "A été parrainé"
			DATE_NAISSANCE = "Date de naissance"
			INSCRIT_NL = "Inscrit Newsletter";
DATALINES;
num_client;actif;date_création_compte;A_ete_parraine;Genre;date_naissance;inscrit_NL;
ID_100338;1;03/03/2016;NON;Homme;01/01/1973;0;
ID_100414;1;04/03/2016;OUI;Homme;02/03/1969;1;
ID_100415;1;04/03/2016;OUI;Homme;11/08/1957;1;
ID_100497;1;05/03/2016;OUI;Femme;09/12/1969;0;
ID_100580;1;06/03/2016;OUI;Homme;28/11/1971;1;
ID_100855;1;12/03/2016;NON;Homme;09/07/1969;1;
ID_101053;1;13/03/2016;OUI;Femme;;1;
ID_101520;1;13/03/2016;OUI;Femme;25/03/1956;1;
ID_101708;1;14/03/2016;NON;Homme;24/04/1961;0;
ID_101800;0;14/03/2016;OUI;Femme;20/02/1977;0;
ID_102018;1;17/03/2016;OUI;Femme;07/07/2009;1;
ID_102026;1;17/03/2016;OUI;Femme;22/04/1967;1;
ID_102459;1;18/03/2016;NON;Homme;14/01/1975;1;
ID_102464;1;18/03/2016;NON;Femme;23/06/1962;1;
ID_102538;1;19/03/2016;OUI;Femme;09/02/1982;1;
ID_102544;1;19/03/2016;OUI;Femme;10/03/1970;1;
ID_102565;1;19/03/2016;OUI;Femme;15/09/1962;0;
ID_102605;1;19/03/2016;OUI;Femme;05/12/1973;1;
ID_102619;1;19/03/2016;OUI;Femme;08/06/1976;1;
ID_102667;1;19/03/2016;OUI;Femme;28/09/1961;1;
ID_102776;1;19/03/2016;OUI;Femme;11/02/1943;1;
ID_102825;1;19/03/2016;OUI;Femme;06/10/1978;1;
ID_102891;1;20/03/2016;NON;Femme;28/05/1944;1;
ID_102907;1;20/03/2016;OUI;Femme;09/04/1973;1;
ID_103086;1;21/03/2016;NON;Homme;30/12/1973;1;
ID_103097;1;22/03/2016;OUI;Femme;29/03/1969;1;
ID_103230;1;24/03/2016;OUI;Femme;09/08/1970;1;
ID_103298;1;25/03/2016;;Femme;31/12/2008;0;
ID_103393;1;26/03/2016;OUI;Femme;09/02/1962;1;
ID_103421;1;26/03/2016;OUI;Femme;29/12/1952;1;
;
RUN;

                             /* Visualisuation de la table client */


TITLE "Visualisation des caractéristiques de la table CLIENTS";
PROC CONTENTS DATA = RESULT.CLIENTS; RUN; 
TITLE2 "Affichage des 10 premières observations.";
PROC PRINT DATA    = RESULT.CLIENTS(OBS=10); RUN;



           /* Affichage de valeurs manquantes en nombre et en pourcentage dans la table client */


PROC SQL;
  TITLE "Nombre de valeurs manquantes pour chaque variable de table CLIENTS";
  SELECT COUNT(*) AS n_obs,
         SUM(NUM_CLIENT = " ")         AS nmiss_NUM_CLIENT,
         SUM(ACTIF = .)                AS nmiss_ACTIF,
         SUM(DATE_CREATION_COMPTE = .) AS nmiss_DATE_CREATION_COMPTE,
         SUM(GENRE = " ")              AS nmiss_GENRE,
		 SUM(A_ETE_PARRAINE = " ")     AS nmiss_A_ETE_PARRAINE,
		 SUM(DATE_NAISSANCE = .)       AS nmiss_DATE_NAISSANCE,
		 SUM(INSCRIT_NL = .)           AS nmiss_INSCRIT_NL
  FROM RESULT.CLIENTS;
QUIT;


PROC SQL;
  TITLE "Pourcentage de valeurs manquantes pour chaque variable de table CLIENTS";
  SELECT COUNT(*) AS n_obs,
         SUM(NUM_CLIENT = " ")/COUNT(*)*100            AS nmiss_NUM_CLIENT,
         SUM(ACTIF = .)/COUNT(*)*100                   AS nmiss_ACTIF,
         SUM(DATE_CREATION_COMPTE = .)/COUNT(*)*100    AS nmiss_DATE_CREATION_COMPTE,
         SUM(GENRE = " ")/COUNT(*)*100                 AS nmiss_GENRE,
		 SUM(A_ETE_PARRAINE = " ")/COUNT(*)*100        AS nmiss_A_ETE_PARRAINE,
		 SUM(DATE_NAISSANCE = .)/COUNT(*)*100          AS nmiss_DATE_NAISSANCE,
		 SUM(INSCRIT_NL = .)/COUNT(*)*100              AS nmiss_INSCRIT_NL
  FROM RESULT.CLIENTS;
QUIT;
