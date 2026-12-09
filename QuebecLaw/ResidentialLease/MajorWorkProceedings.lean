namespace QuebecLaw.ResidentialLease

structure Article1926ApplicationFacts where
  temporaryVacancyRequired : Bool
  lesseeAgreedToVacate : Bool
  daysSinceNoticeReceipt : Nat
  seeksToModifyOrSuppressConditionAsAbusive : Bool
  deriving Repr

/-- The lessee's opportunity to challenge an allegedly abusive condition under art. 1926. -/
def Article1926ApplicationFacts.mayApply (facts : Article1926ApplicationFacts) : Bool :=
  (!facts.temporaryVacancyRequired || facts.lesseeAgreedToVacate) &&
    decide (facts.daysSinceNoticeReceipt ≤ 10) &&
    facts.seeksToModifyOrSuppressConditionAsAbusive

/--
Effects of a qualifying pending application by either party under art. 1927.
The court may impose conditions it considers just and reasonable.
-/
structure Article1927ApplicationEffects where
  priorityHearingAndDecision : Bool
  workSuspended : Bool
  courtMayImposeJustAndReasonableConditions : Bool
  deriving Repr, DecidableEq

def article1927ApplicationEffects (qualifyingApplicationPending
    courtOrdersWorkToProceed : Bool) : Article1927ApplicationEffects :=
  ⟨qualifyingApplicationPending, qualifyingApplicationPending && !courtOrdersWorkToProceed,
    qualifyingApplicationPending⟩

theorem article1927_workSuspended_iff (pending courtOrdersWorkToProceed : Bool) :
    (article1927ApplicationEffects pending courtOrdersWorkToProceed).workSuspended = true ↔
      pending = true ∧ courtOrdersWorkToProceed = false := by
  simp [article1927ApplicationEffects]

structure Article1928LessorProof where
  lessorProvesWorkReasonable : Bool
  lessorProvesConditionsReasonable : Bool
  plannedWorkRequiresTemporaryVacancy : Bool
  lessorProvesTemporaryVacancyNecessary : Bool
  deriving Repr

/-- The lessor bears the art. 1928 burden on a work-conditions application. -/
def Article1928LessorProof.satisfiesBurden (proof : Article1928LessorProof) : Bool :=
  proof.lessorProvesWorkReasonable && proof.lessorProvesConditionsReasonable &&
    (!proof.plannedWorkRequiresTemporaryVacancy || proof.lessorProvesTemporaryVacancyNecessary)

/-- A qualifying agreement under art. 1929 removes the notice requirement and right to contest. -/
def article1929ExemptsNoticeAndContestation (lessorAndLesseeAgreedToAlterations
    withinPublicHousingPreservationAndRestorationProgram : Bool) : Bool :=
  lessorAndLesseeAgreedToAlterations && withinPublicHousingPreservationAndRestorationProgram

end QuebecLaw.ResidentialLease
