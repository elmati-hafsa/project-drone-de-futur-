package droneInspection {
    package parts {
        /* Acteur extérieur */
        part def OperateurResponsable;

        /* Système étudié */
        part def Drone;
    }

    package useCases {
        private import droneInspection::parts::*;

        actor operateur : OperateurResponsable;

        use case preparerMission {
            ref actor operateur;
        }

        use case lancerMissionInspection {
            ref actor operateur;
        }

        use case superviserDrone {
            ref actor operateur;
        }

        use case consulterDonneesEtAlertes {
            ref actor operateur;
        }

        use case modifierMission {
            ref actor operateur;
        }

        use case declencherArretUrgence {
            ref actor operateur;
        }
    }
}
