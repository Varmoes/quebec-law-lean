import QuebecLaw.MunicipalCode.Provisions046To090

namespace QuebecLaw.MunicipalCode.Provisions046To090

example : ¬ municipalStateLandPenalProceedingAuthorized True True False True := by
  simp [municipalStateLandPenalProceedingAuthorized]

example : ¬ stateLandFundDeductionAllowed True True := by
  simp [stateLandFundDeductionAllowed]

example : publicDomainRemovalRequired True True False := by
  simp [publicDomainRemovalRequired]

example : ¬ municipalSubdelegationAllowed True False True True := by
  simp [municipalSubdelegationAllowed]

example : municipalDefaultFineInRange 50 := by
  unfold municipalDefaultFineInRange
  decide

example : ¬ municipalFormalObjectionCanPrevail False False := by
  simp [municipalFormalObjectionCanPrevail]

example : ¬ municipalLandDescriptionComplies true False True True := by
  simp [municipalLandDescriptionComplies]

end QuebecLaw.MunicipalCode.Provisions046To090
