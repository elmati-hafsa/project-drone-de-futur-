package essaimDrones {
    package parts {
        /* Système étudié */
        part def EssaimDrones;
        part def DroneInspection;
        part def StationSol;
        part def OperateurResponsable;

        /* Éléments extérieurs en interaction avec le système */
        part def ZoneInspection;
        part def InfrastructureReseau;
        part def SystemeGNSS;
        part def Alimentation;
    }

    private import essaimDrones::parts::*;

    part def Contexte {
        part essaim: EssaimDrones;
        part drones: DroneInspection[2..*];
        part stationSol: StationSol;
        part operateur: OperateurResponsable;
        part zone: ZoneInspection;
        part reseau: InfrastructureReseau;
        part gnss: SystemeGNSS;
        part alimentation: Alimentation;

        /* Coordination directe entre les drones */
        flow coordonne from drones to drones;

        /* Échanges entre l’essaim et la station sol */
        flow transmetDonnees from essaim to stationSol;
        flow transmetConsignes from stationSol to essaim;

        /* Interaction de l’opérateur avec la station sol */
        flow commandeMission from operateur to stationSol;
        flow afficheEtatMission from stationSol to operateur;

        /* Interactions avec l’environnement */
        flow observe from essaim to zone;
        flow fournitPosition from gnss to drones;
        flow fournitEnergie from alimentation to drones;

        /* Support de communication entre drones et station sol */
        connect essaim to reseau;
        connect stationSol to reseau;
    }
}
