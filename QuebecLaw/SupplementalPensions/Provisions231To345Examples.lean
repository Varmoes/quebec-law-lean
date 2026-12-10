import QuebecLaw.SupplementalPensions.Provisions231To345

namespace QuebecLaw.SupplementalPensions.Provisions231To345

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : surplusFiscalYearCap verified 160 100 10 10 := by
  simp [surplusFiscalYearCap, Applicability.verified, verified]
example : ¬ surplusFiscalYearCap verified 160 100 10 11 := by
  simp [surplusFiscalYearCap, Applicability.verified, verified]
example : ¬ surplusFiscalYearCap unknownVersion 160 100 10 10 := by
  simp [surplusFiscalYearCap, Applicability.verified, unknownVersion]
example : nonActiveSurplusShare verified 10 20 50 100 True := by
  simp [nonActiveSurplusShare, Applicability.verified, verified]
example : ¬ nonActiveSurplusShare verified 11 20 50 100 True := by
  simp [nonActiveSurplusShare, Applicability.verified, verified]
example : adoptRecoveryPlanAfterConsultation verified 29 100 True := by
  simp [adoptRecoveryPlanAfterConsultation, Applicability.verified, verified]
example : ¬ adoptRecoveryPlanAfterConsultation verified 30 100 True := by
  simp [adoptRecoveryPlanAfterConsultation, Applicability.verified, verified]
example : restoreTargetBenefitsFundingGate verified 106 100 10 := by
  simp [restoreTargetBenefitsFundingGate, Applicability.verified, verified]
example : ¬ restoreTargetBenefitsFundingGate verified 105 100 10 := by
  simp [restoreTargetBenefitsFundingGate, Applicability.verified, verified]
example : municipalOrUniversityContributionCap verified 55 45 True := by
  simp [municipalOrUniversityContributionCap, Applicability.verified, verified]
example : ¬ municipalOrUniversityContributionCap verified 56 44 True := by
  simp [municipalOrUniversityContributionCap, Applicability.verified, verified]

end QuebecLaw.SupplementalPensions.Provisions231To345
