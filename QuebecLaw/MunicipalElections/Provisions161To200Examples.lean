import QuebecLaw.MunicipalElections.Provisions161To200

namespace QuebecLaw.MunicipalElections.Provisions161To200

example : ¬ proxyRevisionApplicationPermitted True True := by
  simp [proxyRevisionApplicationPermitted]

example : ¬ advanceRevisionNoticeRequired True True False False := by
  simp [advanceRevisionNoticeRequired]

example : nominationFiledInStatutoryWindow 30 True := by
  simp [nominationFiledInStatutoryWindow]

example : ¬ nominationFiledInStatutoryWindow 29 True := by
  simp [nominationFiledInStatutoryWindow]

example : supportingSignatureMinimum false 20000 = 25 := by decide

example : supportingSignatureMinimum true 100000 = 200 := by decide

end QuebecLaw.MunicipalElections.Provisions161To200
