action scenarioArretUrgenceEssaim {
    attribute missionEnCours : Boolean;
    attribute arretUrgenceRecu : Boolean;

    action recevoirDemandeArretUrgence;
    action transmettreArretAuxDrones;
    action appliquerProcedureArretSur;
    action recevoirEtatFinalDesDrones;
    action transmettreEtatFinalOperateur;

    first start;
    succession start if missionEnCours
        then recevoirDemandeArretUrgence;
    succession recevoirDemandeArretUrgence
        if arretUrgenceRecu
        then transmettreArretAuxDrones;
    then appliquerProcedureArretSur;
    then recevoirEtatFinalDesDrones;
    then transmettreEtatFinalOperateur;
    then done;
}
