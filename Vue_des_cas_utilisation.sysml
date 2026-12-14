package droneInspection {
    package parts {
        /* Acteurs */
        part def Utilisateur;
        part def Operateur :> Utilisateur;
        part def StationSol :> Utilisateur;
        part def ReseauCommunication :> Utilisateur;

        /* Système étudié */
        part def Drone;
    }

    package useCases {
        private import droneInspection::parts::*;

        actor utilisateur : Utilisateur;
        actor operateur : Operateur :> utilisateur;
        actor stationSol : StationSol :> utilisateur;
        actor reseau : ReseauCommunication :> utilisateur;

        use case executerMissionInspection {
            ref actor utilisateur;
        }

        use case recevoirCommandes {
            ref actor utilisateur;
        }

        use case transmettreTelemetrieEtAlertes {
            ref actor utilisateur;
        }

        use case acquerirImagesEtMesures {
            ref actor utilisateur;
        }

        use case detecterAnomalie {
            ref actor utilisateur;
        }
    }
}
