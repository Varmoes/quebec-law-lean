import QuebecLaw.MunicipalCode.Provisions451To495

namespace QuebecLaw.MunicipalCode.Provisions451To495

example : municipalNoticeFormalitiesRequired False True False := by
  simp [municipalNoticeFormalitiesRequired]

example : ¬ ministerialMunicipalAppointmentPermitted True False := by
  simp [ministerialMunicipalAppointmentPermitted]

example : ¬ lateMunicipalAppointmentPermitted True True False := by
  simp [lateMunicipalAppointmentPermitted]

example : ministerMaySetMunicipalRemuneration True False True := by
  simp [ministerMaySetMunicipalRemuneration]

example : ¬ writtenMunicipalNoticeContents True False True True True True True True := by
  simp [writtenMunicipalNoticeContents]

example : writtenMunicipalNoticeContents False False True True True True False False := by
  simp [writtenMunicipalNoticeContents]

end QuebecLaw.MunicipalCode.Provisions451To495
