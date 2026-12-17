package essaimDrones {
    package parts {
        /* Composants */
        part def StationSol;
        part def ReseauCommunication;
        part def DroneInspection;
        part def Capteurs;
        part def TableauDeBord;
        part def Message;

        /* Types de données transportées */
        part def PlanMission;
        part def Consigne;
        part def Position;
        part def Progression;
        part def DonneesInspection;
        part def Alerte;
        part def EtatDrone;
    }

    private import essaimDrones::parts::*;

    package sequences {

        /* Scénario 1 : inspection nominale avec coordination directe */
        occurrence inspectionNominale {
            part stationSol : StationSol;
            part reseau : ReseauCommunication;
            part drone1 : DroneInspection;
            part drone2 : DroneInspection;
            part capteurs1 : Capteurs;
            part capteurs2 : Capteurs;
            part tableauDeBord : TableauDeBord;
            part plan : PlanMission;
            part consigne1 : Consigne;
            part consigne2 : Consigne;
            part position1 : Position;
            part position2 : Position;
            part progression1 : Progression;
            part progression2 : Progression;
            part donnees1 : DonneesInspection;
            part donnees2 : DonneesInspection;

            message transmettrePlan of PlanMission
                from stationSol to reseau;
            message transmettreConsigneDrone1 of Consigne
                from reseau to drone1;
            message transmettreConsigneDrone2 of Consigne
                from reseau to drone2;

            message demanderPosition from drone1 to drone2;
            message transmettrePositionDrone2 of Position
                from drone2 to drone1;
            message transmettreProgressionDrone1 of Progression
                from drone1 to drone2;
            message transmettreProgressionDrone2 of Progression
                from drone2 to drone1;

            message acquerirDonnees from drone1 to capteurs1;
            message transmettreDonneesDrone1 of DonneesInspection
                from capteurs1 to drone1;
            message transmettreDonneesDrone1Station of DonneesInspection
                from drone1 to reseau;

            message acquerirDonnees from drone2 to capteurs2;
            message transmettreDonneesDrone2 of DonneesInspection
                from capteurs2 to drone2;
            message transmettreDonneesDrone2Station of DonneesInspection
                from drone2 to reseau;

            message transmettreDonneesStation of DonneesInspection
                from reseau to stationSol;
            message coordonnerEssaim
                from stationSol to stationSol;
            message actualiserTableau
                from stationSol to tableauDeBord;
        }

        /* Scénario 2 : essaim ou liaison indisponible */
        occurrence essaimIndisponible {
            part stationSol : StationSol;
            part reseau : ReseauCommunication;
            part drone1 : DroneInspection;
            part drone2 : DroneInspection;
            part messageErreur : Message;
            part etat1 : EtatDrone;
            part etat2 : EtatDrone;

            message verifierDisponibilite from stationSol to reseau;
            message demanderEtatDrone1 from reseau to drone1;
            message transmettreEtatDrone1 of EtatDrone
                from drone1 to reseau;
            message demanderEtatDrone2 from reseau to drone2;
            message transmettreEtatDrone2 of EtatDrone
                from drone2 to reseau;
            message transmettreEtats of EtatDrone
                from reseau to stationSol;
            message signalerIndisponibilite
                from stationSol to messageErreur;
            message transmettreErreurOperateur
                from messageErreur to stationSol;
        }

        /* Scénario 3 : arrêt d’urgence de l’essaim */
        occurrence arretUrgence {
            part stationSol : StationSol;
            part reseau : ReseauCommunication;
            part drone1 : DroneInspection;
            part drone2 : DroneInspection;
            part etat1 : EtatDrone;
            part etat2 : EtatDrone;
            part tableauDeBord : TableauDeBord;

            message transmettreArretDrone1
                from stationSol to reseau;
            message transmettreArretDrone2
                from stationSol to reseau;
            message arreterDrone1 from reseau to drone1;
            message arreterDrone2 from reseau to drone2;

            message confirmerArretDrone1 of EtatDrone
                from drone1 to drone2;
            message confirmerArretDrone2 of EtatDrone
                from drone2 to drone1;

            message transmettreEtatDrone1 of EtatDrone
                from drone1 to reseau;
            message transmettreEtatDrone2 of EtatDrone
                from drone2 to reseau;
            message transmettreEtatsStation
                from reseau to stationSol;
            message actualiserEtatEssaim
                from stationSol to tableauDeBord;
        }

        /* Scénario 4 : anomalie détectée par le drone 1 */
        occurrence anomalieDetectee {
            part drone1 : DroneInspection;
            part drone2 : DroneInspection;
            part capteurs1 : Capteurs;
            part reseau : ReseauCommunication;
            part stationSol : StationSol;
            part tableauDeBord : TableauDeBord;
            part donnees : DonneesInspection;
            part alerte : Alerte;
            part consigne2 : Consigne;

            message acquerirImagesEtMesures
                from drone1 to capteurs1;
            message transmettreDonnees of DonneesInspection
                from capteurs1 to drone1;
            message detecterAnomalie of Alerte
                from drone1 to drone1;

            message partagerAlerteDrone2 of Alerte
                from drone1 to drone2;
            message transmettreAlerteStation of Alerte
                from drone1 to reseau;
            message transmettreAlerte of Alerte
                from reseau to stationSol;

            message transmettreConsigneVerification of Consigne
                from stationSol to reseau;
            message envoyerConsigneDrone2 of Consigne
                from reseau to drone2;
            message verifierZone from drone2 to drone2;
            message transmettreResultatVerification of DonneesInspection
                from drone2 to reseau;
            message transmettreResultatStation of DonneesInspection
                from reseau to stationSol;
            message actualiserAlerte
                from stationSol to tableauDeBord;
        }
    }
}
