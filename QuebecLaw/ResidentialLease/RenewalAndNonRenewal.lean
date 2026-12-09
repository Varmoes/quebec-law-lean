import QuebecLaw.ResidentialLease.Notice

namespace QuebecLaw.ResidentialLease

/-- Article 1941 uses a strict cutoff: an initial term of exactly 12 months belongs here. -/
inductive InitialFixedTerm where
  | atMostTwelveMonths
  | overTwelveMonths
  deriving Repr, DecidableEq

inductive RenewalTerm where
  | sameTerm
  | twelveMonths
  | agreedTerm
  deriving Repr, DecidableEq

/--
Default renewal term at expiry of a fixed-term lease. Assumes the lessee
is entitled to maintain occupancy and no effective step prevents renewal.
-/
def article1941RenewalTerm (initialTerm : InitialFixedTerm)
    (agreedDifferentTerm : Bool) : RenewalTerm :=
  if agreedDifferentTerm then .agreedTerm
  else
    match initialTerm with
    | .atMostTwelveMonths => .sameTerm
    | .overTwelveMonths => .twelveMonths

theorem article1941_twelveMonths_iff (initialTerm : InitialFixedTerm) (agreed : Bool) :
    article1941RenewalTerm initialTerm agreed = .twelveMonths ↔
      initialTerm = .overTwelveMonths ∧ agreed = false := by
  cases initialTerm <;> cases agreed <;> decide

/-- Classified facts for the sublease branch of art. 1944. -/
structure SubleaseNonRenewalFacts where
  subleaseExceedsTwelveMonths : Bool
  intentionToTerminateGivenToLesseeInTime : Bool
  intentionToTerminateGivenToSublesseeInTime : Bool
  deriving Repr

def SubleaseNonRenewalFacts.checkArticle1944 (facts : SubleaseNonRenewalFacts) : Bool :=
  facts.subleaseExceedsTwelveMonths && facts.intentionToTerminateGivenToLesseeInTime &&
    facts.intentionToTerminateGivenToSublesseeInTime

theorem SubleaseNonRenewalFacts.checkArticle1944_eq_true_iff (facts : SubleaseNonRenewalFacts) :
    facts.checkArticle1944 = true ↔ facts.subleaseExceedsTwelveMonths = true ∧
      facts.intentionToTerminateGivenToLesseeInTime = true ∧
      facts.intentionToTerminateGivenToSublesseeInTime = true := by
  simp [checkArticle1944, and_assoc]

/-- Classified facts for the deceased-lessee branch of art. 1944. -/
structure DeceasedLesseeNonRenewalFacts where
  lesseeDied : Bool
  someoneLivedWithLesseeAtDeath : Bool
  effectiveNoticeGivenToHeir : Bool
  effectiveNoticeGivenToLiquidator : Bool
  deriving Repr

def DeceasedLesseeNonRenewalFacts.checkArticle1944
    (facts : DeceasedLesseeNonRenewalFacts) : Bool :=
  facts.lesseeDied && !facts.someoneLivedWithLesseeAtDeath &&
    (facts.effectiveNoticeGivenToHeir || facts.effectiveNoticeGivenToLiquidator)

theorem DeceasedLesseeNonRenewalFacts.checkArticle1944_eq_true_iff
    (facts : DeceasedLesseeNonRenewalFacts) :
    facts.checkArticle1944 = true ↔ facts.lesseeDied = true ∧
      facts.someoneLivedWithLesseeAtDeath = false ∧
      (facts.effectiveNoticeGivenToHeir = true ∨ facts.effectiveNoticeGivenToLiquidator = true) := by
  simp [checkArticle1944, and_assoc]

inductive LesseeNonRenewalEffect where
  | fixedTermNonRenewal
  | indeterminateTermResiliation
  deriving Repr, DecidableEq

/--
Effect under art. 1946. The caller assesses whether notice of the relevant
non-renewal or resiliation was given to the lessor in the applicable period.
-/
def article1946Effect (term : LeaseTerm) (lessorModificationNoticeReceived
    lesseeNoticeGivenInTime : Bool) : Option LesseeNonRenewalEffect :=
  if lessorModificationNoticeReceived || !lesseeNoticeGivenInTime then none
  else
    match term with
    | .indeterminate => some .indeterminateTermResiliation
    | .fixedAtLeastTwelveMonths | .fixedUnderTwelveMonths => some .fixedTermNonRenewal

theorem article1946_effect_exists_iff (term : LeaseTerm) (received given : Bool) :
    (article1946Effect term received given).isSome = true ↔ received = false ∧ given = true := by
  cases term <;> cases received <;> cases given <;> decide

end QuebecLaw.ResidentialLease
