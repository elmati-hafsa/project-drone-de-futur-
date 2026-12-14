package droneInspection {
    package parts {
        part def Drone;
        part def ReseauCommunication;
        part def StationSol;
        part def Operateur;
        part def SystemeGNSS;
        part def ZoneInspection;
        part def Batterie;
    }

    private import droneInspection::parts::*;

    part def Contexte {
        /* Drone étudié */
        part drone : Drone;

        /* Éléments extérieurs */
        part reseau : ReseauCommunication;
        part stationSol : StationSol;
        part operateur : Operateur;
        part gnss : SystemeGNSS;
        part zone : ZoneInspection;
        part batterie : Batterie;

        /* Le drone reçoit les consignes via le réseau */
        flow transmetConsignes from stationSol to reseau;
        flow relaieConsignes from reseau to drone;

        /* Le drone transmet ses données à la station sol via le réseau */
        flow transmetDonnees from drone to reseau;
        flow relaieDonnees from reseau to stationSol;

        /* L’opérateur commande et supervise depuis la station sol */
        flow commandeMission from operateur to stationSol;
        flow afficheEtatMission from stationSol to operateur;

        /* Interactions directes avec le drone */
        flow fournitPosition from gnss to drone;
        flow observe from drone to zone;
        flow fournitEnergie from batterie to drone;
    }
}
