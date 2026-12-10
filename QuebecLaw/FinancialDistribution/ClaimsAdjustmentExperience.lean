namespace QuebecLaw.FinancialDistribution.ClaimsAdjustmentExperience

/-- Completed years of qualifying employment inside the specified seven-year window. -/
def sufficientRecentEmployment (qualifyingYears : Nat) : Prop :=
  5 ≤ qualifyingYears ∧ qualifyingYears ≤ 7

def independentRegistrationMeetsExperience (qualifyingYearsBeforeApplication : Nat) : Prop :=
  sufficientRecentEmployment qualifyingYearsBeforeApplication

def partnershipMeetsExperience (qualifyingYearsBeforeJoining : Nat)
    (isPartnerOfExperiencedRepresentative : Prop) : Prop :=
  sufficientRecentEmployment qualifyingYearsBeforeJoining ∨ isPartnerOfExperiencedRepresentative

def partnerExperienceQualifies (yearsInClaimsAdjustment : Nat) : Prop :=
  5 ≤ yearsInClaimsAdjustment

end QuebecLaw.FinancialDistribution.ClaimsAdjustmentExperience
