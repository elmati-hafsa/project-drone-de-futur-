package essaimDrones {
    private import essaimDrones::parts::*;

    part architectureLogique {
        part logicielDrone : LogicielEmbarque {
            part detection : LogicielDetection;
        }

        part coordinationStation : LogicielCoordination;
        part supervision : LogicielSupervision;
        part tableauDeBord : LogicielTableauDeBord;
    }
}
