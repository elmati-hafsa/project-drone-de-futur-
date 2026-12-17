package essaimDrones {
    private import essaimDrones::parts::*;

    part essaimInterconnexions {
        part drone1 : DroneInspection;
        part drone2 : DroneInspection;
        part stationSol : StationSol;
        part reseau : ReseauCommunication;
        part tableauDeBord : TableauDeBord;

        flow partagerPositionDrone1 from drone1 to drone2;
        flow partagerPositionDrone2 from drone2 to drone1;
        flow partagerProgressionDrone1 from drone1 to drone2;
        flow partagerProgressionDrone2 from drone2 to drone1;

        flow transmettreDonneesDrone1 from drone1 to reseau;
        flow transmettreDonneesDrone2 from drone2 to reseau;
        flow transmettreDonneesStation from reseau to stationSol;

        flow transmettreConsignes from stationSol to reseau;
        flow transmettreConsignesDrone1 from reseau to drone1;
        flow transmettreConsignesDrone2 from reseau to drone2;

        flow afficherEtatMission from stationSol to tableauDeBord;

        connect drone1 to drone2;
        connect drone1 to reseau;
        connect drone2 to reseau;
        connect reseau to stationSol;
        connect stationSol to tableauDeBord;
    }
}
