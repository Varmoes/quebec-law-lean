import QuebecLaw.FinancialDistribution.RepresentativeCertificateAmendments2026

open QuebecLaw.FinancialDistribution.RepresentativeCertificateAmendments2026

example : ¬ commenced 20260915 ∧ commenced 20260916 := by
  unfold commenced
  decide

example : ¬ workConditionComplies 20260916 True False := by
  unfold workConditionComplies commenced
  decide

example : itemFiveAttestation 20260916 .french .claimsAdjustment True True True :=
  ⟨by unfold commenced; decide, Or.inr rfl, trivial, trivial, trivial⟩

example : ¬ itemFiveField .english .claimsAdjustment := by
  unfold itemFiveField
  decide

example : ¬ certificateRecognitionConditions 20260916 True True True True False True True := by
  unfold certificateRecognitionConditions commenced
  decide

example : insurerClaimsAdjusterConditions 20260916 24 True True True True True True True := by
  unfold insurerClaimsAdjusterConditions commenced
  decide

example : ¬ insurerClaimsAdjusterConditions 20260916 23 True True True True True True True := by
  unfold insurerClaimsAdjusterConditions commenced
  decide

example : ¬ formerAuthorizationCandidateConditions 20260916 True True True False := by
  unfold formerAuthorizationCandidateConditions commenced
  decide

example : probityDocumentComplies 20260916 True True := by
  unfold probityDocumentComplies commenced
  decide

example : section57AuthorityOrRules 20260916 False True := by
  unfold section57AuthorityOrRules commenced
  decide

example : section65CrossReferenceApplies 20260916 True := by
  unfold section65CrossReferenceApplies commenced
  decide
