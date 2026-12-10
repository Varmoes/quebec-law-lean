import QuebecLaw.AutomobileInsurance.LifetimeIncomeReplacement

namespace QuebecLaw.AutomobileInsurance.LifetimeIncomeReplacement

example : timingForAgeAtAccident 63 = some ⟨.birthday 67, .birthday 68⟩ := by decide
example : timingForAgeAtAccident 64 = some ⟨.accidentAnniversary 3, .accidentAnniversary 4⟩ :=
  by decide
example : timingForAgeAtAccident 65 = none := by decide
example : eligibleDay .distinctEligibleCategories ⟨20000101, true, false, true, false⟩ =
    true := by decide
example : eligibleDay .literalEnglishConjunction ⟨20000101, true, false, true, false⟩ =
    false := by decide
example : eligibleDay .distinctEligibleCategories ⟨20000101, true, true, true, true⟩ =
    false := by decide
example : qualifyingDayCount .distinctEligibleCategories
    [⟨20000101, true, true, false, false⟩, ⟨20000101, true, true, false, false⟩] = 1 := by decide
example : computedIndemnityCents 100 14611 = 40 := by decide
example : computedIndemnityCents 1 14610 = 0 := by decide
example : computedIndemnityCents 2 14610 = 1 := by decide
example : computedIndemnityCents 5 3653 = 1 := by decide
example : computeEachIndemnity [⟨1, 14610⟩, ⟨1, 14610⟩] = [0, 0] := by decide

end QuebecLaw.AutomobileInsurance.LifetimeIncomeReplacement
