package essaimDrones {
    package parts {
        /* Acteur */
        part def OperateurResponsable;

        /* Système étudié et éléments de contexte */
        part def DroneInspection;
        part def ReseauCommunication;
        part def StationSol;
        part def TableauDeBord;
        part def ZoneInspection;
        part def SystemeGNSS;
        part def Batterie;
    }

    private import essaimDrones::parts::*;

    part def Contexte {
        part operateur : OperateurResponsable;
        part drone : DroneInspection;
        part reseau : ReseauCommunication;
        part stationSol : StationSol;
        part tableauDeBord : TableauDeBord;
        part zone : ZoneInspection;
        part gnss : SystemeGNSS;
        part batterie : Batterie;

        /* Opérateur et supervision */
        flow commandeMission from operateur to tableauDeBord;
        flow afficheEtatMission from tableauDeBord to operateur;

        /* Échanges entre le drone et la station sol via le réseau */
        flow transmetDonnees from drone to reseau;
        flow transmetDonneesVersStation from reseau to stationSol;
        flow transmetConsignesVersReseau from stationSol to reseau;
        flow transmetConsignes from reseau to drone;

        /* Environnement et ressources du drone */
        flow observe from drone to zone;
        flow fournitPosition from gnss to drone;
        flow fournitEnergie from batterie to drone;

        /* Acheminement des données vers le tableau de bord */
        flow transmetEtatMission from stationSol to tableauDeBord;
    }
}
