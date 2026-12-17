package essaimDrones {
    private import ScalarValues::Boolean;

    /* Scénario 1 : inspection nominale avec coordination des drones */
    action inspectionNominale {
        attribute missionRecue : Boolean;
        attribute essaimPret : Boolean;
        attribute liaisonDisponible : Boolean;
        attribute inspectionTerminee : Boolean;
        attribute anomalieDetectee : Boolean;

        action recevoirPlanMission;
        action verifierDisponibiliteEssaim;
        action signalerIndisponibilite;
        action repartirZonesEntreDrones;
        action transmettreConsignesAuxDrones;
        action transmettrePositionDrone1AuDrone2;
        action transmettrePositionDrone2AuDrone1;
        action partagerProgressionEntreDrones;
        action drone1InspecterSaZone;
        action drone2InspecterSaZone;
        action transmettreDonneesAStationSol;
        action coordonnerEssaimDepuisStationSol;
        action transmettreAlerteOperateur;
        action transmettreRapportFinal;

        decide decideDisponibilite;
        decide decideAnomalie;
        decide decideFinInspection;
        merge mergeAnomalie;
        merge mergeInspection;

        first start;
        succession start if missionRecue then recevoirPlanMission;
        then verifierDisponibiliteEssaim;
        then decideDisponibilite;

        if essaimPret and liaisonDisponible
            then repartirZonesEntreDrones;
        if not essaimPret or not liaisonDisponible
            then signalerIndisponibilite;

        succession signalerIndisponibilite then done;

        then transmettreConsignesAuxDrones;
        then transmettrePositionDrone1AuDrone2;
        then transmettrePositionDrone2AuDrone1;
        then partagerProgressionEntreDrones;
        then drone1InspecterSaZone;
        then drone2InspecterSaZone;
        then transmettreDonneesAStationSol;
        then coordonnerEssaimDepuisStationSol;
        then decideAnomalie;

        if anomalieDetectee then transmettreAlerteOperateur;
        if not anomalieDetectee then mergeAnomalie;

        succession transmettreAlerteOperateur then mergeAnomalie;
        then decideFinInspection;

        if inspectionTerminee then transmettreRapportFinal;
        if not inspectionTerminee then mergeInspection;

        succession mergeInspection then transmettreConsignesAuxDrones;
        succession transmettreRapportFinal then done;
    }

    /* Scénario 2 : essaim ou liaison indisponible */
    action essaimIndisponible {
        attribute missionRecue : Boolean;
        attribute essaimIndisponible : Boolean;
        attribute liaisonIndisponible : Boolean;

        action recevoirPlanMission;
        action verifierDisponibiliteEssaim;
        action demanderEtatAuxDrones;
        action recevoirEtatDrone1;
        action recevoirEtatDrone2;
        action signalerIndisponibilite;
        action informerOperateur;

        first start;
        succession start if missionRecue then recevoirPlanMission;
        then verifierDisponibiliteEssaim;
        then demanderEtatAuxDrones;
        then recevoirEtatDrone1;
        then recevoirEtatDrone2;
        succession recevoirEtatDrone2
            if essaimIndisponible or liaisonIndisponible
            then signalerIndisponibilite;
        then informerOperateur;
        then done;
    }

    /* Scénario 3 : arrêt d’urgence */
    action arretUrgenceEssaim {
        attribute missionEnCours : Boolean;
        attribute arretUrgenceRecu : Boolean;

        action recevoirDemandeArret;
        action transmettreArretAuxDrones;
        action drone1AppliquerArretSur;
        action drone2AppliquerArretSur;
        action dronesPartagerEtatFinal;
        action transmettreEtatFinalStationSol;
        action informerOperateur;

        first start;
        succession start if missionEnCours then recevoirDemandeArret;
        succession recevoirDemandeArret
            if arretUrgenceRecu
            then transmettreArretAuxDrones;
        then drone1AppliquerArretSur;
        then drone2AppliquerArretSur;
        then dronesPartagerEtatFinal;
        then transmettreEtatFinalStationSol;
        then informerOperateur;
        then done;
    }

    /* Scénario 4 : anomalie détectée par le drone 1 */
    action anomalieDetectee {
        attribute missionEnCours : Boolean;
        attribute anomalieDetectee : Boolean;
        attribute drone2Disponible : Boolean;

        action drone1AcquerirImagesEtMesures;
        action drone1AnalyserDonnees;
        action drone1PartagerAlerteAvecDrone2;
        action drone1TransmettreAlerteStationSol;
        action stationSolAnalyserAlerte;
        action informerOperateur;
        action transmettreConsigneVerificationDrone2;
        action drone2VerifierZone;
        action drone2TransmettreResultats;
        action mettreAJourRapportInspection;

        decide decideVerification;
        merge mergeVerification;

        first start;
        succession start if missionEnCours
            then drone1AcquerirImagesEtMesures;
        then drone1AnalyserDonnees;
        succession drone1AnalyserDonnees
            if anomalieDetectee
            then drone1PartagerAlerteAvecDrone2;
        then drone1TransmettreAlerteStationSol;
        then stationSolAnalyserAlerte;
        then informerOperateur;
        then decideVerification;

        if drone2Disponible
            then transmettreConsigneVerificationDrone2;
        if not drone2Disponible
            then mergeVerification;

        succession transmettreConsigneVerificationDrone2
            then drone2VerifierZone;
        then drone2TransmettreResultats;
        then mergeVerification;
        then mettreAJourRapportInspection;
        then done;
    }
}
