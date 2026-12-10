package essaimDrones {
    package parts {
        /* acteurs */
        part def Utilisateur;
        part def OperateurResponsable :> Utilisateur;
        part def Encadrant :> Utilisateur;
        part def TechnicienMaintenance;

        /* système */
        part def EssaimDrones;
    }

    package useCases {
        private import essaimDrones::parts::*;

        actor utilisateur : Utilisateur;
        actor operateur : OperateurResponsable ::> utilisateur;
        actor encadrant : Encadrant ::> utilisateur;
        actor technicien : TechnicienMaintenance;

        use case superviserMission {
            ref actor utilisateur;
        }
        use case arreterEnUrgence {
            ref actor utilisateur;
        }
        use case definirZone {
            ref actor operateur;
        }
        use case lancerMission {
            ref actor operateur;
        }
        use case recevoirAlertes {
            ref actor operateur;
        }
        use case consulterRapport {
            ref actor operateur;
        }
        use case mesurerPerformancesReseau {
            ref actor operateur;
        }
        use case preparerDrones {
            ref actor technicien;
        }
        use case mettreAJourModeleIA {
            ref actor technicien;
        }
    }
}
