namespace QuebecLaw.ConsumerProtection.RemediesAndAdministrativePenalties

def holiday (saturday january2 december26 otherwiseHoliday : Bool) : Bool :=
  saturday || january2 || december26 || otherwiseHoliday

/-- Section 269. A bounded calendar supplies the first working day at or after the nominal end. -/
def deadline (start period additionalDaysAvailable : Nat) (isHoliday : Nat → Bool) :
    Option Nat :=
  let nominalEnd := start + period
  ((List.range (additionalDaysAvailable + 1)).map (nominalEnd + ·)).find?
    (fun day => !isHoliday day)

def preservesOtherStatutoryRights (otherActGrantsConsumerRightOrRecourse : Bool) : Bool :=
  otherActGrantsConsumerRightOrRecourse

inductive Section271Demand
  | nullity | cancellationAndRestorationOfCreditCharges

def section271DemandAvailable (demand : Section271Demand)
    (formationOrContractNoncompliance creditContract specifiedCreditTermNoncompliance : Bool) :
    Bool :=
  let creditGround := creditContract && specifiedCreditTermNoncompliance
  match demand with
  | .nullity => formationOrContractNoncompliance || creditGround
  | .cancellationAndRestorationOfCreditCharges => creditGround

def courtMustGrantSection271Demand (eligibleDemand merchantProvedNoPrejudice : Bool) : Bool :=
  eligibleDemand && !merchantProvedNoPrejudice

inductive Section272Remedy
  | specificPerformance | performanceAtBusinessesExpense | reduction | rescission
  | setAside | annulment | damages | punitiveDamages
  deriving DecidableEq

def section272DemandGrounds (merchantOrManufacturer breachOfCoveredObligation : Bool) : Bool :=
  merchantOrManufacturer && breachOfCoveredObligation

def section272Remedies (grounds : Bool) : List Section272Remedy :=
  if grounds then [.specificPerformance, .performanceAtBusinessesExpense, .reduction,
    .rescission, .setAside, .annulment, .damages, .punitiveDamages] else []

/-- Section 272.1 ties restitution to the prohibited charge and the consumer's reduction demand. -/
def restitutionForProhibitedCharge (section272_1Applies coveredMerchantBreach reductionDemanded :
    Bool) (chargedAmount : Nat) : Option Nat :=
  if section272_1Applies && coveredMerchantBreach && reductionDemanded then
    some chargedAmount
  else none

def defenceOrCrossDemandAvailable (actProvidesException rebutsActionOrJustifiesRight : Bool) :
    Bool :=
  actProvidesException && rebutsActionOrJustifiesRight

def maximumAdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1750 else 3500

def administrativePenaltyMayApply (objectivelyObservable designatedByRegulation
    regulatoryConditionsMet : Bool) (naturalPerson : Bool) (amountDollars : Nat) : Bool :=
  objectivelyObservable && designatedByRegulation && regulatoryConditionsMet &&
    amountDollars ≤ maximumAdministrativePenaltyDollars naturalPerson

def continuingFailures (penaltyEligibleFailure : Bool) (daysContinued : Nat) : Nat :=
  if penaltyEligibleFailure then daysContinued else 0

def noticeOfNonComplianceMayBeSent (penaltyEligibleFailure : Bool) : Bool :=
  penaltyEligibleFailure

def noticeOfNonComplianceContents (urgesImmediateRemedy possiblePenalty
    opportunityForObservations opportunityForApplicableDocuments timeLimit : Bool) : Bool :=
  urgesImmediateRemedy && possiblePenalty && opportunityForObservations &&
    opportunityForApplicableDocuments && timeLimit

end QuebecLaw.ConsumerProtection.RemediesAndAdministrativePenalties
