package essaimDrones {
    package parts {
        /* Éléments du système et du contexte */
        part def DroneInspection;
        part def ReseauCommunication;
        part def StationSol;
        part def TableauDeBord;
        part def OperateurResponsable;
    }

    private import essaimDrones::parts::*;

    part def Contexte {
        /* Deux drones dans l’essaim */
        part drone1 : DroneInspection;
        part drone2 : DroneInspection;

        /* Communication et supervision */
        part reseau : ReseauCommunication;
        part stationSol : StationSol;
        part tableauDeBord : TableauDeBord;
        part operateur : OperateurResponsable;

        /* Drones vers le réseau */
        flow transmetDonneesDrone1 from drone1 to reseau;
        flow transmetDonneesDrone2 from drone2 to reseau;

        /* Réseau vers les drones : consignes et commandes */
        flow transmetConsignesDrone1 from reseau to drone1;
        flow transmetConsignesDrone2 from reseau to drone2;

        /* Réseau et station sol */
        flow transmetDonneesVersStation from reseau to stationSol;
        flow transmetConsignesVersReseau from stationSol to reseau;

        /* Station sol, tableau de bord et opérateur */
        flow transmetEtatMission from stationSol to tableauDeBord;
        flow afficheEtatMission from tableauDeBord to operateur;
        flow commandeMission from operateur to tableauDeBord;
    }
}
