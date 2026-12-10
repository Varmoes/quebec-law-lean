import QuebecLaw.SupplementalPensions.Provisions346To460

namespace QuebecLaw.SupplementalPensions.Provisions346To460

example : prudencePresumed True True := by simp [prudencePresumed]

example : ¬ employerSecuritiesCap 11 100 := by simp [employerSecuritiesCap]

example : ordinaryOffsetCapTwelfths 100 1000 = 600 := rfl

example : ¬ ordinaryTerminationPaymentWindow 61 := by
  simp [ordinaryTerminationPaymentWindow]

example : pastServiceAmendmentReductionPercent 0 = 100 := rfl
example : pastServiceAmendmentReductionPercent 4 = 20 := rfl
example : pastServiceAmendmentReductionPercent 5 = 0 := rfl

example : multiEmployerAssetsForDistribution 870 130 = 1000 := rfl

example : ¬ requiredCommitteeGuarantees False True := by simp [requiredCommitteeGuarantees]

example : ¬ inApplicableEdition False (sufficientAssetException 100 80) := by
  simp [inApplicableEdition]

end QuebecLaw.SupplementalPensions.Provisions346To460
