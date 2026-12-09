import QuebecLaw.ResidentialLease.Notice

namespace QuebecLaw.ResidentialLease

/-- Grounds for the lessor to seek resiliation under art. 1971. -/
def article1971RentDelayGround (daysLate : Nat)
    (frequentLatePayments seriousInjuryFromFrequentLateness : Bool) : Bool :=
  decide (21 < daysLate) || (frequentLatePayments && seriousInjuryFromFrequentLateness)

theorem article1971_rentDelayGround_iff (daysLate : Nat) (frequent injury : Bool) :
    article1971RentDelayGround daysLate frequent injury = true ↔
      21 < daysLate ∨ (frequent = true ∧ injury = true) := by
  simp [article1971RentDelayGround]

/-- Either party can apply under art. 1972 if the dwelling becomes unfit for habitation. -/
def article1972MayApply (dwellingBecameUnfitForHabitation : Bool) : Bool :=
  dwellingBecameUnfitForHabitation

/--
In a qualifying resiliation proceeding the court may allow time to perform
unless rent payment is more than three weeks late.
-/
def article1973MayAllowTimeToPerform (rentPaymentOverThreeWeeksLate : Bool) : Bool :=
  !rentPaymentOverThreeWeeksLate

def article1973ResiliationAfterNoncompliance (creditorApplied
    debtorFailedToComplyWithDecision : Bool) : Bool :=
  creditorApplied && debtorFailedToComplyWithDecision

inductive Article1974Ground where
  | lowRentalHousingAllocated
  | relocatedByCourtDecisionToEquivalentDwellingMeetingNeeds
  | disabilityPreventsOccupancy
  | seniorPermanentlyAdmittedToQualifyingFacility
  deriving Repr, DecidableEq

/-- The ground is classified separately from the documents accompanying the notice. -/
def Article1974Ground.checkNoticeDocuments (ground : Article1974Ground)
    (authorityAcknowledgement authorizedAdmissionCertificate : Bool) : Bool :=
  authorityAcknowledgement &&
    match ground with
    | .seniorPermanentlyAdmittedToQualifyingFacility => authorizedAdmissionCertificate
    | _ => true

/-- The ordinary period from sending notice in arts. 1974 and 1974.1. -/
def lesseeResiliationNoticeMonths (term : LeaseTerm) : Nat :=
  match term with
  | .fixedAtLeastTwelveMonths => 2
  | .fixedUnderTwelveMonths | .indeterminate => 1

/-- Either exception can make the resiliation effective before the ordinary period ends. -/
def lesseeResiliationMayTakeEffectEarlier
    (partiesAgreed dwellingVacatedAndReLeasedWithinPeriod : Bool) : Bool :=
  partiesAgreed || dwellingVacatedAndReLeasedWithinPeriod

inductive ViolenceUnderArticle1974_1 where
  | sexual
  | spousal
  | againstChildLivingInDwelling
  deriving Repr, DecidableEq

structure Article1974_1ResiliationFacts where
  qualifyingViolence : Option ViolenceUnderArticle1974_1
  qualifyingViolenceThreatensSafetyOfLesseeOrChild : Bool
  noticeAccompaniedByRequiredAttestation : Bool
  deriving Repr

/-- The designated official's required attestation is a classified input. -/
def Article1974_1ResiliationFacts.checkRequirements (facts : Article1974_1ResiliationFacts) :
    Bool :=
  facts.qualifyingViolence.isSome && facts.qualifyingViolenceThreatensSafetyOfLesseeOrChild &&
    facts.noticeAccompaniedByRequiredAttestation

theorem Article1974_1ResiliationFacts.checkRequirements_iff
    (facts : Article1974_1ResiliationFacts) :
    facts.checkRequirements = true ↔ facts.qualifyingViolence.isSome = true ∧
      facts.qualifyingViolenceThreatensSafetyOfLesseeOrChild = true ∧
      facts.noticeAccompaniedByRequiredAttestation = true := by
  simp [checkRequirements, and_assoc]

/-- The allocated amount owed for a qualifying personal service under either article. -/
def personalServiceChargeBeforeDeparture (amountInCents : Nat)
    (serviceProvidedBeforeDeparture : Bool) : Nat :=
  if serviceProvidedBeforeDeparture then amountInCents else 0

end QuebecLaw.ResidentialLease
