occurrence anomalieDetectee {
    part drone1 : DroneInspection;
    part drone2 : DroneInspection;
    part capteurs1 : Capteurs;
    part reseau : ReseauCommunication;
    part stationSol : StationSol;
    part tableauDeBord : TableauDeBord;

    message acquerirImagesEtMesures
        from drone1 to capteurs1;
    message transmettreDonnees of DonneesInspection
        from capteurs1 to drone1;
    message detecterAnomalie of Alerte
        from drone1 to drone1;

    /* Le drone 1 avertit directement le drone 2 */
    message partagerAlerteDrone2 of Alerte
        from drone1 to drone2;

    /* L’alerte est aussi transmise à la station sol */
    message transmettreAlerteStation of Alerte
        from drone1 to reseau;
    message transmettreAlerte of Alerte
        from reseau to stationSol;

    message envoyerConsigneVerification of Consigne
        from stationSol to reseau;
    message transmettreConsigneDrone2 of Consigne
        from reseau to drone2;
    message verifierZone from drone2 to drone2;

    message transmettreResultatVerification of DonneesInspection
        from drone2 to reseau;
    message transmettreResultatStation of DonneesInspection
        from reseau to stationSol;
    message actualiserAlerte
        from stationSol to tableauDeBord;
}
