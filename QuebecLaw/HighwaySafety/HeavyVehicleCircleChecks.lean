namespace QuebecLaw.HighwaySafety.HeavyVehicleCircleChecks

/-- Section 519 limits multiple convictions involving outsized dimensions without a special permit. -/
def maximumOutsizeConvictionsUnderSection519 (coveredParty specialPermitIssued : Bool)
    (standardsContravened : Nat) : Option Nat :=
  if coveredParty && !specialPermitIssued && standardsContravened > 1 then some 1 else none

inductive Participant
  | owner | operator | driver | driverServicesSupplier | shipper | consignee

def heavyVehicleTitleAppliesTo (heavyVehicle specifiedShipmentCase : Bool)
    (party : Participant) : Bool :=
  heavyVehicle && match party with
    | .shipper | .consignee => specifiedShipmentCase
    | .owner | .operator | .driver | .driverServicesSupplier => true

def motorCoach (isBus meetsRegulatoryCharacteristics : Bool) : Bool :=
  isBus && meetsRegulatoryCharacteristics

inductive Inspector
  | driver | designated (operatorDesignated : Bool)

def circleCheckComplies (inspector : Inspector) (meetsStandards allObservationsRecorded
    reportCompletedAndSigned anyDefectsReportedAsRequired : Bool) : Bool :=
  meetsStandards && allObservationsRecorded && match inspector with
  | .driver => true
  | .designated authorized =>
    authorized && reportCompletedAndSigned && anyDefectsReportedAsRequired

def drivingBarForUntimelyCircleCheck (heavyVehicle checkWithinRegulatoryTime : Bool) : Bool :=
  heavyVehicle && !checkWithinRegulatoryTime

def drivingBarForUntimelyCoachInspection (isMotorCoach inspectionWithinRegulatoryTime : Bool) :
    Bool :=
  isMotorCoach && !inspectionWithinRegulatoryTime

structure ReportFacts where
  meetsStandards : Bool
  completed : Bool
  signed : Bool
  updated : Bool
  reportsPossessedForCheck : Nat
  checkedByAnother : Bool
  countersigned : Bool
  sentOriginalToOperatorOnTime : Bool

def driverReportComplies (facts : ReportFacts) : Bool :=
  facts.meetsStandards && facts.completed && facts.signed && facts.updated &&
    facts.reportsPossessedForCheck ≤ 1 && (!facts.checkedByAnother || facts.countersigned) &&
    facts.sentOriginalToOperatorOnTime

def requiredReportsOnBoard (circleCheckReport coachReportRequired coachReport : Bool) : Bool :=
  circleCheckReport && (!coachReportRequired || coachReport)

def onBoardDocumentsComply (applicableDefectList circleCheckReport coachReportRequired
    coachReport : Bool) : Bool :=
  applicableDefectList && requiredReportsOnBoard circleCheckReport coachReportRequired coachReport

def documentsMustBeSurrendered (peaceOfficerRequested : Bool) : Bool := peaceOfficerRequested

def documentsMustBeReturned (examinationComplete : Bool) : Bool := examinationComplete

inductive MechanicalDefect
  | listedMajor | listedMinor | other
  deriving DecidableEq

inductive ReportingDeadline
  | withoutDelay | beforeNextCircleCheck
  deriving DecidableEq

def defectReportingDeadline : MechanicalDefect → Option ReportingDeadline
  | .listedMajor => some .withoutDelay
  | .listedMinor => some .beforeNextCircleCheck
  | .other => none

def requiredDefectReportingComplies (notedInReport reportedToPrescribedPersons
    prescribedFormAndConditions metDeadline : Bool) : Bool :=
  notedInReport && reportedToPrescribedPersons && prescribedFormAndConditions && metDeadline

def drivingBarForMajorDefect (heavyVehicle : Bool) (defect : MechanicalDefect) : Bool :=
  heavyVehicle && defect == .listedMajor

end QuebecLaw.HighwaySafety.HeavyVehicleCircleChecks
