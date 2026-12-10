import QuebecLaw.PublicWorkforceManagement.Provisions001To040

namespace QuebecLaw.PublicWorkforceManagement.Provisions001To040

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : threeYearPlan verified 3 3 True True True := by
  simp [threeYearPlan, Applicability.verified, verified]
example : ¬ threeYearPlan verified 3 3 True True False := by
  simp [threeYearPlan, Applicability.verified, verified]
example : ¬ threeYearPlan unknownVersion 3 3 True True True := by
  simp [threeYearPlan, Applicability.verified, unknownVersion]
example : serviceContractAuthorization verified False True True True False False False := by
  simp [serviceContractAuthorization, Applicability.verified, verified]
example : ¬ serviceContractAuthorization verified False True True True True False False := by
  simp [serviceContractAuthorization, Applicability.verified, verified]
example : serviceContractAuthorization verified False False False False True False True := by
  simp [serviceContractAuthorization, Applicability.verified, verified]
example : ¬ notifyBoardOfServiceContract verified 2500000 True False False := by
  simp [notifyBoardOfServiceContract, Applicability.verified, verified]
example : notifyBoardOfServiceContract verified 2499999 True False False := by
  simp [notifyBoardOfServiceContract, Applicability.verified, verified]
example : firstSpecifiedPeriod verified 20160331 := by
  simp [firstSpecifiedPeriod, Applicability.verified, verified]
example : ¬ firstSpecifiedPeriod verified 20160401 := by
  simp [firstSpecifiedPeriod, Applicability.verified, verified]

end QuebecLaw.PublicWorkforceManagement.Provisions001To040
