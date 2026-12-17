package essaimDrones {
    private import essaimDrones::parts::*;
    private import essaimDrones::exigences::*;

    package useCases {
        actor operateur : OperateurResponsable;

        use case executerInspection {
            ref actor operateur;
            require InspectionZone;
        }

        use case coordonnerEssaim {
            ref actor operateur;
            require CoordinationDrones;
        }

        use case consulterAlertes {
            ref actor operateur;
            require DetectionAnomalies;
            require SupervisionMission;
        }

        use case commanderArretUrgence {
            ref actor operateur;
            require ArretUrgence;
        }
    }

    package verification {
        verification essaiInspection {
            verify InspectionZone;
        }

        verification essaiCoordinationMultiDrones {
            verify CoordinationDrones;
        }

        verification essaiDetectionAnomalies {
            verify DetectionAnomalies;
        }

        verification essaiTransmissionDonnees {
            verify TransmissionDonnees;
        }

        verification essaiSupervision {
            verify SupervisionMission;
        }

        verification essaiArretUrgence {
            verify ArretUrgence;
        }

        verification essaiPerteLiaison {
            verify SecuritePerteLiaison;
        }
    }

    /* Composants contribuant aux exigences */
    part drone1 : DroneInspection {
        satisfy InspectionZone;
        satisfy DetectionAnomalies;
        satisfy TransmissionDonnees;
        satisfy SecuritePerteLiaison;
    }

    part drone2 : DroneInspection {
        satisfy InspectionZone;
        satisfy DetectionAnomalies;
        satisfy TransmissionDonnees;
        satisfy SecuritePerteLiaison;
    }

    part stationSol : StationSol {
        satisfy CoordinationDrones;
        satisfy SupervisionMission;
        satisfy ArretUrgence;
    }

    part reseau : ReseauCommunication {
        satisfy TransmissionDonnees;
        satisfy CoordinationDrones;
    }
}
