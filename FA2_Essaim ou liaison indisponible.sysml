action scenarioEssaimIndisponible {
    attribute missionRecue : Boolean;
    attribute essaimIndisponible : Boolean;
    attribute liaisonIndisponible : Boolean;

    action recevoirPlanMission;
    action verifierDisponibiliteEssaim;
    action signalerIndisponibilite;
    action transmettreInformationOperateur;

    first start;
    succession start if missionRecue then recevoirPlanMission;
    then verifierDisponibiliteEssaim;
    succession verifierDisponibiliteEssaim
        if essaimIndisponible or liaisonIndisponible
        then signalerIndisponibilite;
    then transmettreInformationOperateur;
    then done;
}
