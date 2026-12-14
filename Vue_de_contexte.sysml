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

        /* Échanges du drone avec la station sol via le réseau */
        flow transmetConsignes from stationSol to reseau;
        flow relaieConsignes from reseau to drone;
        flow transmetDonnees from drone to reseau;
        flow relaieDonnees from reseau to stationSol;

        /* Interaction de l’opérateur avec la station sol */
        flow commandeMission from operateur to stationSol;
        flow afficheEtatMission from stationSol to operateur;

        /* Interaction directe de l’opérateur avec le drone */
        flow commandeDirecte from operateur to drone;
        flow retourEtatDirect from drone to operateur;

        /* Autres interactions directes */
        flow fournitPosition from gnss to drone;
        flow observe from drone to zone;
        flow fournitEnergie from batterie to drone;
    }
}
