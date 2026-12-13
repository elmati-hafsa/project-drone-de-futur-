package essaimDrones {
    package parts {
        part def Operateur;
        part def EssaimDrones;
    }

    package useCases {
        private import essaimDrones::parts::*;

        actor operateur : Operateur;

        use case preparerMission {
            ref actor operateur;
        }

        use case superviserEssaim {
            ref actor operateur;
        }

        use case consulterResultatsInspection {
            ref actor operateur;
        }

        use case recevoirAlertes {
            ref actor operateur;
        }

        use case declencherArretUrgence {
            ref actor operateur;
        }
    }
}
