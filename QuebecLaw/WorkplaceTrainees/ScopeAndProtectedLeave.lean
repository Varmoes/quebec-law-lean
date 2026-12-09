import QuebecLaw.LabourStandards.OvertimeAndGeneralHolidays

namespace QuebecLaw.WorkplaceTrainees.ScopeAndProtectedLeave

/-- Section 1. Salary does not control trainee status. -/
def qualifyingTraining (observesWorkOrDevelopsOrAppliesSkills
    requiredForProfessionalPermit partOfRecognizedEducationalProgram : Bool) : Bool :=
  observesWorkOrDevelopsOrAppliesSkills &&
    (requiredForProfessionalPermit || partOfRecognizedEducationalProgram)

def traineeStatus (qualifyingActivity withAnEmployer : Bool) : Bool :=
  qualifyingActivity && withAnEmployer

structure SpouseFacts where
  marriedOrCivilUnion : Bool
  deFactoUnion : Bool
  sharedChild : Bool
  completedYearInDeFactoUnion : Bool
  actuallyCohabiting : Bool
  temporarilyAbsent : Bool
  permanentlyAwayForHealthOrImprisonment : Bool
  traineeCohabitsWithAnotherSpouse : Bool

def spouseStatus (facts : SpouseFacts) : Bool :=
  let cohabiting := facts.actuallyCohabiting || facts.temporarilyAbsent ||
    (facts.permanentlyAwayForHealthOrImprisonment && !facts.traineeCohabitsWithAnotherSpouse)
  cohabiting && (facts.marriedOrCivilUnion ||
    (facts.deFactoUnion && (facts.sharedChild || facts.completedYearInDeFactoUnion)))

/-- Section 2's two explicit routes for trainees who train outside Québec. -/
def crossBorderTrainingCovered (employerHasQuebecConnection partlyInQuebec
    traineeDomiciledOrResidentInQuebec : Bool) : Bool :=
  employerHasQuebecConnection && (partlyInQuebec || traineeDomiciledOrResidentInQuebec)

/-- Section 3. State entities may be bound under the Act. -/
def bindingOnState : Bool := true

/-- Section 4. Both duties concern reasonable measures available to the actor. -/
def mustProtectTrainingOutcome (duringTraining exercisedRightUnderAct : Bool) : Bool :=
  duringTraining && exercisedRightUnderAct

def accommodationDutyApplies (traineeMustBeAbsent referencedGround withinReferencedPeriod :
    Bool) : Bool :=
  traineeMustBeAbsent && referencedGround && withinReferencedPeriod

inductive DutyHolder where
  | employer | educationalInstitution | professionalOrder
  deriving DecidableEq

/-- Section 5. Each applicable actor must inform the trainee of rights. -/
def rightsInformationDutyHolders : List DutyHolder :=
  [.employer, .educationalInstitution, .professionalOrder]

/-- Section 6. An agreement or decree derogation is absolutely null unless more advantageous. -/
def trainingTermAbsolutelyNull (fromAgreementOrDecree derogates moreAdvantageous : Bool) :
    Bool :=
  fromAgreementOrDecree && derogates && !moreAdvantageous

inductive CommissionFunction where
  | informPublic | informAffectedActors | superviseAndRecommend | receiveComplaints
  | attemptAgreement

/-- Sections 7 and 8. The Commission may designate persons from its staff. -/
def commissionFunctions : List CommissionFunction :=
  [.informPublic, .informAffectedActors, .superviseAndRecommend, .receiveComplaints, .attemptAgreement]

def personMayBeDesignated (memberOfCommissionPersonnel : Bool) : Bool :=
  memberOfCommissionPersonnel

/-- Section 9 uses the same holiday dates as section 60 of the labour standards Act. -/
def generalHolidayAbsenceAvailable := LabourStandards.isStatutoryGeneralHoliday

def generalHolidaySubstituteAvailable (listedHoliday requiredToTrain : Bool) : Bool :=
  listedHoliday && requiredToTrain

/-- Section 10. A Sunday ordinarily off moves the National Holiday to June 25. -/
def nationalHolidayJuneDay (june24IsSunday june24NormallyTrainingDay : Bool) : Nat :=
  if june24IsSunday && !june24NormallyTrainingDay then 25 else 24

inductive NationalHolidayEntitlement where
  | absence | adjacentWorkingDay | duringTrainingWithSameEmployer
  deriving DecidableEq

def nationalHolidayEntitlement (trainingNormallyScheduled requiredToTrain continuousOperation :
    Bool) : NationalHolidayEntitlement :=
  if requiredToTrain && continuousOperation then .adjacentWorkingDay
  else if !trainingNormallyScheduled then .duringTrainingWithSameEmployer else .absence

/-- Section 11. Qualifying reasons and, where applicable, attestations are supplied as facts. -/
def remainingAnnualLeaveDays (qualifyingGround : Bool) (daysAlreadyTaken : Nat) : Nat :=
  if qualifyingGround then 10 - daysAlreadyTaken else 0

def partialDayLeavePermitted (employerConsents : Bool) : Bool := employerConsents

inductive BereavementRelationship where
  | spouse | child | spousesChild | parent | sibling | childInLaw
  | grandparent | grandchild | spousesParent | spousesSibling | other

/-- Sections 12 and 13. The listed relationships carry distinct entitlements. -/
def bereavementLeaveDays : BereavementRelationship → Nat
  | .spouse | .child | .spousesChild | .parent | .sibling => 5
  | .childInLaw | .grandparent | .grandchild | .spousesParent | .spousesSibling => 1
  | .other => 0

/-- Section 14. The eligible union event is supplied as a case fact. -/
def weddingLeaveDays (ownOrListedFamilyWeddingOrCivilUnion : Bool) : Nat :=
  if ownOrListedFamilyWeddingOrCivilUnion then 1 else 0

inductive ParentalLeaveEvent where
  | birth | adoption | pregnancyTermination (week : Nat)
  | surrogacyBirth | surrogacyChildEntrusted

/-- Section 15. For ordinary birth or adoption the clock begins at arrival at
the parent's residence, and for surrogacy at birth or entrustment as applicable. -/
def parentalEventLeaveDays (event : ParentalLeaveEvent) (daysSinceApplicableEvent : Nat) : Nat :=
  let qualifies := match event with
    | .pregnancyTermination week => 20 ≤ week
    | _ => true
  if qualifies && daysSinceApplicableEvent ≤ 15 then 5 else 0

end QuebecLaw.WorkplaceTrainees.ScopeAndProtectedLeave
