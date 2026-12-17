package essaimDrones {
    package parts {
        /* Acteur et système */
        part def OperateurResponsable;
        part def DroneInspection;
        part def StationSol;
        part def ReseauCommunication;
        part def TableauDeBord;

        /* Composants physiques */
        part def CameraCapteurs;
        part def ControleurVolPX4;
        part def CalculateurEmbarque;
        part def ModuleCommunication;
        part def Batterie;
        part def ServeurStationSol;

        /* Composants logiciels */
        part def LogicielEmbarque;
        part def LogicielCoordination;
        part def LogicielDetection;
        part def LogicielSupervision;
        part def LogicielTableauDeBord;

        /* Données échangées */
        part def Position;
        part def Progression;
        part def DonneesInspection;
        part def Alerte;
        part def Consigne;
    }

    private import essaimDrones::parts::*;

    package exigences {
        /* Noms à aligner sur les exigences définies au TD 2 */
        requirement def InspectionZone;
        requirement def CoordinationDrones;
        requirement def DetectionAnomalies;
        requirement def TransmissionDonnees;
        requirement def SupervisionMission;
        requirement def ArretUrgence;
        requirement def SecuritePerteLiaison;
    }
}
