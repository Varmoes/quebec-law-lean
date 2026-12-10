import QuebecLaw.FinancialSector.RecognizedOrganizationsAndTribunal

namespace QuebecLaw.FinancialSector.RecognizedOrganizationsAndTribunal

example : subdelegatedDecisionReviewAvailable True True True 30 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ organizationDecisionTribunalReviewAvailable True True True 31 :=
  fun available => (by decide : ¬ 31 ≤ 30) available.2.2.2

example : ¬ ownInitiativeReviewAvailable True True True True 14 :=
  fun available => (by decide : ¬ 15 ≤ 14) available.2.2.2.2

example : provisionalOrderProcedureMet True True True True 15 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ provisionalOrderProcedureMet True True True True 16 :=
  fun compliant => (by decide : ¬ 16 ≤ 15) compliant.2.2.2.2

example : recognizedOrganizationCosts 1000 850 = 1000 := rfl

example : recognizedOrganizationCosts 1000 1200 = 1200 := rfl

example : publicInterestSubstitutionBar True True True := ⟨trivial, trivial, trivial⟩

example : ¬ timeReliefAvailable True False := fun available => available.2

example : ¬ executionStayed False True False := by
  intro stayed
  rcases stayed with statute | order
  · exact statute
  · exact order.2

end QuebecLaw.FinancialSector.RecognizedOrganizationsAndTribunal
