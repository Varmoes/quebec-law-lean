import QuebecLaw.WildlifeConservation.FurTradeAndLeaseTransfers

open QuebecLaw.WildlifeConservation.FurTradeAndLeaseTransfers

example : ¬ transferPartyComplies ⟨True, True, True, False, True, True, True, True⟩ := by
  unfold transferPartyComplies
  decide

example : compensationAverageNumerator ⟨10, 15, 20, 25, 30⟩ = 100 ∧
    compensationAverageDenominator = 5 := by
  decide

example : ¬ importDocumentationComplies True True True True False := by
  unfold importDocumentationComplies
  decide

example : polarBearPossessionComplies True False True True True False := by
  unfold polarBearPossessionComplies
  decide

example : contraventionConstitutesOffence 31 True ∧ ¬ contraventionConstitutesOffence 25 True := by
  unfold contraventionConstitutesOffence offenceProvision
  decide

example : formerRulesContinue 19990914 True True ∧ ¬ formerRulesContinue 19990915 True True := by
  unfold formerRulesContinue
  decide
