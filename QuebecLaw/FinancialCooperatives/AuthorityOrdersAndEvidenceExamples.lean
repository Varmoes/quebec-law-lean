import QuebecLaw.FinancialCooperatives.AuthorityOrdersAndEvidence

open QuebecLaw.FinancialCooperatives.AuthorityOrdersAndEvidence

example : groupGuidelineIssuerAllowed .french True False True := ⟨trivial, trivial⟩

example : ¬ groupGuidelineIssuerAllowed .english True False True := fun h => h.2

example : ordinaryOrderFormAndEffect 10 11 True True True :=
  ⟨trivial, trivial, Or.inr ⟨by decide, trivial⟩⟩

example : provisionalOrderAvailable 15 True True True :=
  ⟨by decide, trivial, trivial, trivial⟩

example : ¬ provisionalOrderObservationsTimely 7 := by
  simp [provisionalOrderObservationsTimely]

example : ¬ contractReliefApplicationAvailable True True False True := fun h => h.2.2.1

example : correctedCertificateIssueDate 42 (some 41) = 41 := rfl
