namespace QuebecLaw.HistoricalOffHighwayVehicles.TrailSigns

inductive ArrowMeaning
  | direction | placeOfApplication | lane | overheadClearance

inductive SignClass
  | regulatory | warning | information | roadwork
  deriving DecidableEq

/-- Section 4 requires a tab and its parent sign to have matching background colours. -/
def tabBackgroundComplies (parentBackground tabBackground : String) : Prop :=
  tabBackground = parentBackground

inductive DistanceUnit
  | metres | kilometres

/-- Sections 5–8 distinguish route guidance, approach distance, and length of application. -/
inductive TabMeaning
  | directions (firstRoute : String) (secondRoute : Option String)
  | directionAndDistance (route : String) (distance : Nat) (unit : DistanceUnit)
  | approachDistance (distance : Nat) (unit : DistanceUnit)
  | lengthOfApplication (distance : Nat) (unit : DistanceUnit)
  | endOfApplication

inductive VehicleClass
  | snowmobile | allTerrainOtherThanTrailBike | trailBike | other
  deriving DecidableEq

/-- Section 9. This describes the eligible targets of a vehicle-specific tab. -/
def eligibleTargetedVehicle (vehicle : VehicleClass) : Prop :=
  vehicle = .snowmobile ∨ vehicle = .allTerrainOtherThanTrailBike

/-- Section 10. The applicable penalty and procedure are separate questions. -/
def regulatorySignNonobservancePunishable (editionApplies signIsRegulatory messageDisobeyed :
    Prop) : Prop :=
  editionApplies ∧ signIsRegulatory ∧ messageDisobeyed

/-- Section 12. A tab accompanying a mandatory sign also carries a
    mandatory message, subject to verification of applicable exceptions. -/
def tabMessageMandatory (editionApplies tabAccompaniesParent parentMessageMandatory : Prop) :
    Prop :=
  editionApplies ∧ tabAccompaniesParent ∧ parentMessageMandatory

/-- Section 11. The legal classification of a sign and its location are inputs. -/
def restrictionAppliesAtLocation (editionApplies signAppliesOnlyAtInstallation
    atInstallation betweenOppositeSigns : Prop) : Prop :=
  editionApplies ∧
    ((signAppliesOnlyAtInstallation ∧ atInstallation) ∨
      (¬ signAppliesOnlyAtInstallation ∧ betweenOppositeSigns))

end QuebecLaw.HistoricalOffHighwayVehicles.TrailSigns
