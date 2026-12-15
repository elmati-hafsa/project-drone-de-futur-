action scenarioAnomalieDetectee {
    attribute missionEnCours : Boolean;
    attribute anomalieDetectee : Boolean;
    attribute drone2Disponible : Boolean;

    action drone1AcquerirImagesEtMesures;
    action drone1DetecterAnomalie;
    action transmettreAlerteEtPositionStationSol;
    action analyserAnomalieStationSol;
    action informerOperateur;
    action transmettreConsigneDrone2;
    action drone2VerifierZone;
    action mettreAJourRapportInspection;

    decide decideDrone2;
    merge mergeAnalyse;

    first start;
    succession start if missionEnCours
        then drone1AcquerirImagesEtMesures;
    then drone1DetecterAnomalie;
    succession drone1DetecterAnomalie
        if anomalieDetectee
        then transmettreAlerteEtPositionStationSol;
    then analyserAnomalieStationSol;
    then informerOperateur;
    then decideDrone2;

    if drone2Disponible then transmettreConsigneDrone2;
    if not drone2Disponible then mergeAnalyse;

    succession transmettreConsigneDrone2 then drone2VerifierZone;
    then mergeAnalyse;
    then mettreAJourRapportInspection;
    then done;
}
