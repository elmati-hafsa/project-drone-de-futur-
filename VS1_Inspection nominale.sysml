occurrence inspectionNominale {
    part stationSol : StationSol;
    part reseau : ReseauCommunication;
    part drone1 : DroneInspection;
    part drone2 : DroneInspection;
    part capteurs1 : Capteurs;
    part capteurs2 : Capteurs;
    part tableauDeBord : TableauDeBord;

    message transmettrePlan of PlanMission
        from stationSol to reseau;
    message transmettreConsigneDrone1 of Consigne
        from reseau to drone1;
    message transmettreConsigneDrone2 of Consigne
        from reseau to drone2;

    /* Coordination directe entre les drones */
    message transmettrePositionDrone1 of Position
        from drone1 to drone2;
    message transmettrePositionDrone2 of Position
        from drone2 to drone1;
    message transmettreProgressionDrone1 of Progression
        from drone1 to drone2;
    message transmettreProgressionDrone2 of Progression
        from drone2 to drone1;

    /* Acquisition et envoi des données */
    message acquerirDonneesDrone1 from drone1 to capteurs1;
    message transmettreDonneesDrone1 of DonneesInspection
        from capteurs1 to drone1;
    message envoyerDonneesDrone1 of DonneesInspection
        from drone1 to reseau;

    message acquerirDonneesDrone2 from drone2 to capteurs2;
    message transmettreDonneesDrone2 of DonneesInspection
        from capteurs2 to drone2;
    message envoyerDonneesDrone2 of DonneesInspection
        from drone2 to reseau;

    message transmettreDonneesStation of DonneesInspection
        from reseau to stationSol;
    message coordonnerEssaim from stationSol to stationSol;
    message actualiserTableau from stationSol to tableauDeBord;
}
