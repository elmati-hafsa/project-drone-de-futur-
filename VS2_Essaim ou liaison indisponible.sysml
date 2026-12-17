occurrence droneIndisponible {
    part stationSol : StationSol;
    part reseau : ReseauCommunication;
    part drone1 : DroneInspection;
    part drone2 : DroneInspection;
    part messageErreur : Message;

    message verifierDisponibilite from stationSol to reseau;
    message demanderEtatDrone1 from reseau to drone1;
    message transmettreEtatDrone1 of EtatDrone
        from drone1 to reseau;
    message demanderEtatDrone2 from reseau to drone2;
    message transmettreEtatDrone2 of EtatDrone
        from drone2 to reseau;
    message transmettreEtats of EtatDrone
        from reseau to stationSol;
    message signalerIndisponibilite
        from stationSol to messageErreur;
}
