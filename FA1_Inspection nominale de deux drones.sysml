action scenarioInspectionNominale {
    attribute missionRecue : Boolean;
    attribute essaimDisponible : Boolean;
    attribute liaisonDisponible : Boolean;
    attribute inspectionTerminee : Boolean;
    attribute inspectionAContinuer : Boolean;

    action recevoirPlanMission;
    action verifierDisponibiliteEssaim;
    action signalerIndisponibilite;
    action repartirZonesEntreDrones;
    action transmettreConsignesAuxDrones;
    action drone1InspecterSaZone;
    action drone2InspecterSaZone;
    action transmettreDonneesDrone1;
    action transmettreDonneesDrone2;
    action coordonnerEssaimDepuisStationSol;
    action transmettreRapportFinal;

    decide decideDisponibilite;
    decide decideFinInspection;
    merge mergeInspection;

    first start;
    succession start if missionRecue then recevoirPlanMission;
    then verifierDisponibiliteEssaim;
    then decideDisponibilite;

    if essaimDisponible and liaisonDisponible
        then repartirZonesEntreDrones;
    if not essaimDisponible or not liaisonDisponible
        then signalerIndisponibilite;

    succession signalerIndisponibilite then done;

    then transmettreConsignesAuxDrones;
    then drone1InspecterSaZone;
    then transmettreDonneesDrone1;
    then drone2InspecterSaZone;
    then transmettreDonneesDrone2;
    then coordonnerEssaimDepuisStationSol;
    then decideFinInspection;

    if inspectionTerminee then transmettreRapportFinal;
    if inspectionAContinuer then mergeInspection;

    succession mergeInspection then transmettreConsignesAuxDrones;
    succession transmettreRapportFinal then done;
}
