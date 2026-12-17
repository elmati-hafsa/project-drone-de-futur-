package essaimDrones {
    private import essaimDrones::parts::*;

    part essaimPhysique {
        part drones : DroneInspection[2..*] {
            part cameraCapteurs : CameraCapteurs;
            part controleurVol : ControleurVolPX4;
            part calculateur : CalculateurEmbarque;
            part moduleCommunication : ModuleCommunication;
            part batterie : Batterie;
        }

        part stationSol : StationSol {
            part serveur : ServeurStationSol;
            part moduleCommunication : ModuleCommunication;
        }

        part reseau : ReseauCommunication;
        part tableauDeBord : TableauDeBord;
    }
}
