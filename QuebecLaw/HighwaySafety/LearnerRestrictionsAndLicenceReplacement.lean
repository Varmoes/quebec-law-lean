namespace QuebecLaw.HighwaySafety.LearnerRestrictionsAndLicenceReplacement

structure AccompanyingDriver where
  validAppropriateClass : Bool
  yearsHeld : Nat
  seatedBeside : Bool
  ableToAssist : Bool

def qualifiedCompanion (driver : AccompanyingDriver) : Bool :=
  driver.validAppropriateClass && driver.yearsHeld ≥ 2 && driver.seatedBeside && driver.ableToAssist

inductive AssistanceRegime
  | statutory | exempt | alternate (satisfied : Bool)

def learnerAssistanceComplies (ordinaryVehicle : Bool) (regime : AssistanceRegime)
    (companion : AccompanyingDriver) (licenceCarried requiredEndorsementsPresent : Bool) : Bool :=
  !ordinaryVehicle || match regime with
    | .exempt => true
    | .alternate satisfied => satisfied
    | .statutory => qualifiedCompanion companion && licenceCarried && requiredEndorsementsPresent

/-- Section 99 includes midnight and excludes 5 a.m. Minutes are counted from midnight. -/
def learnerNightDrivingProhibited (coveredClassAndVehicle : Bool) (minute : Nat) : Bool :=
  coveredClassAndVehicle && minute < 300

def learnerMotorcyclePassengerProhibited (learnerOnMotorcycle carryingPassenger : Bool) : Bool :=
  learnerOnMotorcycle && carryingPassenger

inductive MotorcycleLicence
  | learnerOrProbationary | addedToDriverLicence (eligibleMonths : Nat) | other

/-- Section 99.1 uses active time, excluding suspension or the section 93.1 prohibition. -/
def listedMotorcycleProhibited (listed : Bool) (licence : MotorcycleLicence) : Bool :=
  listed && match licence with
    | .learnerOrProbationary => true
    | .addedToDriverLicence eligibleMonths => eligibleMonths < 24
    | .other => false

structure Passenger where
  age : Nat
  immediateFamily : Bool

def probationaryPassengerLimit (class5 : Bool) (age monthsSinceIssue minute : Nat)
    (qualifiedCompanionPresent : Bool) : Option Nat :=
  if class5 && age ≤ 19 && monthsSinceIssue < 12 && minute < 300 && !qualifiedCompanionPresent then
    some (if monthsSinceIssue < 6 then 1 else 3)
  else none

def countedYoungPassengers (passengers : List Passenger) : Nat :=
  (passengers.filter fun passenger => passenger.age ≤ 19 && !passenger.immediateFamily).length

def passengerIdentificationRequired (reasonablySuspected requested : Bool) : Bool :=
  reasonablySuspected && requested

def surrenderForInspectionRequired (coveredPerson peaceOfficerRequested : Bool) : Bool :=
  coveredPerson && peaceOfficerRequested

def returnAfterInspectionRequired (inspectionComplete : Bool) : Bool := inspectionComplete

inductive Defect
  | illegible | damaged | destroyed | lost | stolen | inaccurate
  deriving DecidableEq

def requestReplacementRequired (defect : Defect) : Bool :=
  [.illegible, .damaged, .inaccurate].contains defect

def replacementRequired (qualifyingDefectProven feePaid : Bool) : Bool :=
  qualifyingDefectProven && feePaid

inductive Sanction
  | licenceCancelled | licenceSuspended | classCancelled | classSuspended
  | rightToObtainLicenceSuspended | rightToObtainClassSuspended
  deriving DecidableEq

def drivingDespiteSanctionPermitted (underSanction restrictedLicence compliesSection195_1
    principalLivelihood : Bool) : Bool :=
  !underSanction || (restrictedLicence && compliesSection195_1 && principalLivelihood)

def controllerMayAllowDriving (appropriateClass underSanction restrictedLicence
    compliesSection195_1 principalLivelihood : Bool) : Bool :=
  appropriateClass &&
    drivingDespiteSanctionPermitted underSanction restrictedLicence compliesSection195_1
      principalLivelihood

def statutorySanction (decision : Option Sanction) : Bool := decision.isSome

def surrenderOnSocieteRequestRequired (licenceOrClassSuspendedOrCancelled
    requestMade dueDateReached : Bool) : Bool :=
  licenceOrClassSuspendedOrCancelled && requestMade && dueDateReached

def immediateSurrenderToOfficerRequired (societeDirected officerRequested reasonsGiven : Bool) :
    Bool :=
  societeDirected && officerRequested && reasonsGiven

def noticeOfReplacementRequired (incorrectClassOrConditions : Bool) : Bool :=
  incorrectClassOrConditions

def replacementFeeDue (incorrectClassOrConditions regulatedFeeCase : Bool) : Bool :=
  incorrectClassOrConditions && regulatedFeeCase

def examinationMayBeRequired (age yearsSinceLastExam yearsWithoutAuthorization : Nat)
    (designatedVehicleAuthorized reasonableEvaluationGrounds : Bool) : Bool :=
  age ≥ 70 || designatedVehicleAuthorized || yearsSinceLastExam ≥ 10 ||
    reasonableEvaluationGrounds || yearsWithoutAuthorization ≥ 3

end QuebecLaw.HighwaySafety.LearnerRestrictionsAndLicenceReplacement
