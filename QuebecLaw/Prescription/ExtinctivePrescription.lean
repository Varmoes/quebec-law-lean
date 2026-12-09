namespace QuebecLaw.Prescription

/-- The two effects named in article 2921, subject to applicable prescription conditions. -/
inductive ExtinctivePrescriptionEffect where
  | extinguishRightForNonUse
  | peremptoryExceptionToAction
  deriving Repr, DecidableEq

def article2922DefaultPeriodYears (periodOtherwiseSetByLaw : Option Nat) : Nat :=
  periodOtherwiseSetByLaw.getD 10

inductive ImmovableActionPrescription where
  | realRightEnforcement
  | retainOrObtainPossession
  deriving Repr, DecidableEq

/-- The possessory period runs from the disturbance or dispossession. -/
def article2923PeriodYears : ImmovableActionPrescription → Nat
  | .realRightEnforcement => 10
  | .retainOrObtainPossession => 1

inductive JudgmentRightPrescription where
  | tenYearsIfUnexercised
  | imprescriptibleRightWithThreeYearExecutionPeriodAfterResponsiblePersonsDeath
  deriving Repr, DecidableEq

def article2924JudgmentTreatment (judgmentAgainstPersonLiableForQualifyingCriminalInjury : Bool) :
    JudgmentRightPrescription :=
  if judgmentAgainstPersonLiableForQualifyingCriminalInjury then
    .imprescriptibleRightWithThreeYearExecutionPeriodAfterResponsiblePersonsDeath
  else
    .tenYearsIfUnexercised

def article2925PeriodYears (enforcesPersonalOrMovableRealRight periodOtherwiseSet : Bool) :
    Option Nat :=
  if enforcesPersonalOrMovableRealRight && !periodOtherwiseSet then some 3 else none

/-- Applies to an action based on moral, bodily or material injury. -/
def article2926RunsFromFirstManifestation (injuryAppearsProgressivelyOrTardily : Bool) : Bool :=
  injuryAppearsProgressivelyOrTardily

inductive CriminalBodilyInjuryCategory where
  | childhoodViolence
  | sexualViolence
  | spousalViolence
  | statutorilyDefinedConversionTherapy
  | other
  deriving Repr, DecidableEq

inductive CriminalBodilyInjuryPrescription where
  | outsideModeledArticle
  | tenYearsFromVictimsAwarenessOfAttribution
  | imprescriptible
  deriving Repr, DecidableEq

/-- Death-based forfeiture is assessed separately from prescription. -/
def article2926_1Prescription (bodilyInjuryFromPotentialCriminalOffence : Bool)
    (category : CriminalBodilyInjuryCategory) : CriminalBodilyInjuryPrescription :=
  if !bodilyInjuryFromPotentialCriminalOffence then .outsideModeledArticle
  else if category == .other then .tenYearsFromVictimsAwarenessOfAttribution
  else .imprescriptible

inductive CriminalBodilyInjuryDeathEndpoint where
  | authorsDeath
  | victimsDeath
  deriving Repr, DecidableEq

/-- Conditions for the distinct three-year forfeiture periods, each from the specified death. -/
def article2926_1ForfeiturePeriodYears (bodilyInjuryFromPotentialCriminalOffence : Bool)
    (endpoint : CriminalBodilyInjuryDeathEndpoint)
    (suesAuthorsQualifyingSuccessorOrLiquidator suesDefendantForOwnFaultOrAsPrincipal : Bool) :
    Option Nat :=
  if !bodilyInjuryFromPotentialCriminalOffence then none
  else
    match endpoint with
    | .authorsDeath =>
        if suesAuthorsQualifyingSuccessorOrLiquidator && !suesDefendantForOwnFaultOrAsPrincipal
        then some 3 else none
    | .victimsDeath => some 3

inductive ContractNullityPrescriptionAnchor where
  | invokingPartyLearnsCause
  | violenceOrFearCeases
  deriving Repr, DecidableEq

def article2927NullityPrescriptionAnchor (nullityBasedOnViolenceOrFear : Bool) :
    ContractNullityPrescriptionAnchor :=
  if nullityBasedOnViolenceOrFear then .violenceOrFearCeases else .invokingPartyLearnsCause

/-- Measured from the deceased spouse's death, for a qualifying surviving-spouse application. -/
def article2928CompensatoryAllowancePeriodYears : Nat := 1

/-- Measured from the defamed person's knowledge of the defamation. -/
def article2929DefamationPeriodYears : Nat := 1

inductive BodilyInjuryShorteningRequirement where
  | priorNotice
  | shorterFilingPeriod
  | other
  deriving Repr, DecidableEq

def article2930RequirementCannotDefeatBookDeadline
    (actionBasedOnReparationForBodilyInjuryToAnother : Bool)
    (requirement : BodilyInjuryShorteningRequirement) : Bool :=
  actionBasedOnReparationForBodilyInjuryToAnother && requirement != .other

/-- Ongoing performance of other contractual obligations does not prevent the rule applying. -/
def article2931PrescriptionRunsForPayment
    (contractOfSuccessivePerformance paymentDue : Bool) : Bool :=
  contractOfSuccessivePerformance && paymentDue

inductive SuccessiveObligationSource where
  | contract
  | law
  | judgment
  deriving Repr, DecidableEq

/-- Checks the event starting prescription of the action for reduction. -/
def article2932ReductionPrescriptionStarts
    (_source : SuccessiveObligationSource) (successiveObligationBecameDue : Bool) : Bool :=
  successiveObligationBecameDue

inductive DetentionPrestationPrescriptionSubject where
  | releaseFromAttachedPrestation
  | extentOfPrestation
  | arrears
  deriving Repr, DecidableEq

def article2933PrescriptionAvailable : DetentionPrestationPrescriptionSubject → Bool
  | .releaseFromAttachedPrestation => false
  | .extentOfPrestation | .arrears => true

end QuebecLaw.Prescription
