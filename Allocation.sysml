package essaimDrones {
    private import essaimDrones::parts::*;

    part drone1 : DroneInspection;
    part drone2 : DroneInspection;
    part stationSol : StationSol;
    part serveurStation : ServeurStationSol;
    part tableauDeBord : TableauDeBord;

    part logicielEmbarque : LogicielEmbarque;
    part logicielDetection : LogicielDetection;
    part logicielCoordination : LogicielCoordination;
    part logicielSupervision : LogicielSupervision;
    part logicielDashboard : LogicielTableauDeBord;

    allocate logicielEmbarque to drone1;
    allocate logicielEmbarque to drone2;
    allocate logicielDetection to drone1;
    allocate logicielDetection to drone2;
    allocate logicielCoordination to serveurStation;
    allocate logicielSupervision to stationSol;
    allocate logicielDashboard to tableauDeBord;
}
