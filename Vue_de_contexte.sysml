package essaimDrones {
    package parts {
        /* Acteur */
        part def Operateur;

        /* Système étudié et éléments de contexte */
        part def EssaimDrones;
        part def DroneInspection;
        part def StationSol;
        part def ReseauCommunication;
        part def SystemeGNSS;
        part def ZoneInspection;
        part def Batterie;
    }

    private import essaimDrones::parts::*;

    part def Contexte {
        /* Système étudié */
        part essaim : EssaimDrones;

        /* Drones composant l’essaim */
        part drones : DroneInspection[2..*];

        /* Éléments extérieurs en interaction avec l’essaim */
        part operateur : Operateur;
        part stationSol : StationSol;
        part reseau : ReseauCommunication;
        part gnss : SystemeGNSS;
        part zone : ZoneInspection;
        part batteries : Batterie[2..*];

        /* Relations et flux */
        flow commandeMission from operateur to stationSol;
        flow afficheEtatMission from stationSol to operateur;

        flow transmetConsignes from stationSol to essaim;
        flow transmetDonnees from essaim to stationSol;

        flow coordonne from drones to drones;

        flow fournitPosition from gnss to drones;
        flow observe from drones to zone;
        flow fournitEnergie from batteries to drones;

        connect stationSol to reseau;
        connect essaim to reseau;
    }
}
