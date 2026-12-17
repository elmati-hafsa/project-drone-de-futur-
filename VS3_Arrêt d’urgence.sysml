occurrence arretUrgence {
    part stationSol : StationSol;
    part reseau : ReseauCommunication;
    part drone1 : DroneInspection;
    part drone2 : DroneInspection;
    part tableauDeBord : TableauDeBord;

    message transmettreArretDrone1 from stationSol to reseau;
    message transmettreArretDrone2 from stationSol to reseau;
    message arreterDrone1 from reseau to drone1;
    message arreterDrone2 from reseau to drone2;

    message transmettreEtatFinalDrone1 of EtatDrone
        from drone1 to reseau;
    message transmettreEtatFinalDrone2 of EtatDrone
        from drone2 to reseau;
    message transmettreEtatsStation of EtatDrone
        from reseau to stationSol;
    message actualiserEtatEssaim
        from stationSol to tableauDeBord;
}
