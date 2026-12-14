package droneInspection {
    package parts {
        /* Acteurs extérieurs au système */
        part def Operateur;
        part def StationSol;
        part def ReseauCommunication;

        /* Système étudié */
        part def Drone;
    }

    package useCases {
        private import droneInspection::parts::*;

        actor operateur : Operateur;
        actor stationSol : StationSol;
        actor reseau : ReseauCommunication;

        use case executerMissionInspection {
            ref actor operateur;
            ref actor stationSol;
        }

        use case recevoirCommandes {
            ref actor operateur;
            ref actor stationSol;
            ref actor reseau;
        }

        use case transmettreTelemetrieEtAlertes {
            ref actor operateur;
            ref actor stationSol;
            ref actor reseau;
        }

        use case acquerirImagesEtMesures {
            ref actor operateur;
        }

        use case detecterAnomalie {
            ref actor operateur;
        }
    }
}
