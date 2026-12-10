import QuebecLaw.CreeInuitNaskapiEducation.Provisions451To500

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions451To500

example : referendumDateAndNotice True True True 90 15 := by
  simp [referendumDateAndNotice]

example : ¬ referendumDateAndNotice True True True 90 14 := by
  simp [referendumDateAndNotice]

example : referendumApprovedByCount True True 25 25 := by
  simp [referendumApprovedByCount]

example : ¬ referendumApprovedByCount True False 25 25 := by
  simp [referendumApprovedByCount]

example : regionalExecutiveCommissionerCount True 25 5 false := by
  simp [regionalExecutiveCommissionerCount]

example : regionalExecutiveCommissionerCount True 26 7 false := by
  simp [regionalExecutiveCommissionerCount]

example : regionalExecutiveCommissionerCount True 26 9 true := by
  simp [regionalExecutiveCommissionerCount]

example : ¬ regionalTransportContractValidity True True True none 4 := by
  simp [regionalTransportContractValidity]

example : regionalTransportContractValidity True True True (some 4) 4 := by
  simp [regionalTransportContractValidity]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions451To500
