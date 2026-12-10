package essaimDrones {
    package parts {
        /* acteurs */
        part def OperateurResponsable;
        part def Encadrant;
        part def TechnicienMaintenance;

        /* système et contexte */
        part def EssaimDrones;
        part def Drone;
        part def SatellitesGPS;
        part def ReseauCommunication;
        part def InstallationAInspecter;
        part def EnvironnementDeVol;
        part def ChargeurBatteries;
    }

    private import essaimDrones::parts::*;

    part def Contexte {
        part operateur : OperateurResponsable;
        part encadrant : Encadrant;
        part technicien : TechnicienMaintenance[1..*];
        part essaim : EssaimDrones {
            part drone : Drone[2];
        }
        part gps : SatellitesGPS;
        part reseau : ReseauCommunication;
        part installation : InstallationAInspecter;
        part environnement : EnvironnementDeVol;
        part chargeur : ChargeurBatteries;

        flow commande from operateur to essaim;
        flow alerte from essaim to operateur;
        flow arreteEnUrgence from encadrant to essaim;
        flow entretient from technicien to essaim;
        flow positionne from gps to essaim;
        flow transmet from essaim to reseau;
        flow transmet from reseau to essaim;
        flow inspecte from essaim to installation;
        flow perturbe from environnement to essaim;
        flow recharge from chargeur to essaim;
        connect essaim to reseau;
    }
}
