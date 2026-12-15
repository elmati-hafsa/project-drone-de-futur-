package essaimDrones {
    private import ScalarValues::Boolean;

    action scenarioInspectionAvecCoordination {
        attribute missionRecue : Boolean;
        attribute essaimPret : Boolean;
        attribute liaisonDisponible : Boolean;
        attribute anomalieDetectee : Boolean;
        attribute zonesInspectees : Boolean;

        action recevoirPlanMission;
        action verifierDisponibiliteEssaim;
        action signalerIndisponibilite;
        action repartirZonesEntreDrones;
        action transmettreConsignesAuxDrones;

        action transmettrePositionDrone1AuDrone2;
        action transmettrePositionDrone2AuDrone1;
        action partagerProgressionEntreDrones;
        action ajusterProgressionDesDrones;

        action drone1InspecterSaZone;
        action drone2InspecterSaZone;
        action transmettreDonneesDrone1AStationSol;
        action transmettreDonneesDrone2AStationSol;
        action traiterDonneesEtCoordonnerEssaim;
        action transmettreAlerteOperateur;
        action transmettreRapportFinal;

        decide decideDisponibilite;
        decide decideAnomalie;
        decide decideFinInspection;
        merge mergeAnalyse;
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

        /* Échanges directs entre les drones */
        then transmettrePositionDrone1AuDrone2;
        then transmettrePositionDrone2AuDrone1;
        then partagerProgressionEntreDrones;
        then ajusterProgressionDesDrones;

        /* Inspection et transmission des résultats */
        then drone1InspecterSaZone;
        then drone2InspecterSaZone;
        then transmettreDonneesDrone1AStationSol;
        then transmettreDonneesDrone2AStationSol;
        then traiterDonneesEtCoordonnerEssaim;
        then decideAnomalie;

        if anomalieDetectee then transmettreAlerteOperateur;
        if not anomalieDetectee then mergeAnalyse;

        succession transmettreAlerteOperateur then mergeAnalyse;
        then decideFinInspection;

        if zonesInspectees then transmettreRapportFinal;
        if not zonesInspectees then mergeInspection;

        succession mergeInspection then transmettreConsignesAuxDrones;
        succession transmettreRapportFinal then done;
    }
}
