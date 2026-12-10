import QuebecLaw.MunicipalTerritory.Provisions041To080

namespace QuebecLaw.MunicipalTerritory.Provisions041To080

example : representativeResponseTimely 30 True False := by
  simp [representativeResponseTimely]

example : ¬ interestedPersonsDeemedToApprove 5 10 45 True := by
  simp [interestedPersonsDeemedToApprove]

example : interestedPersonsDeemedToApprove 6 10 45 True := by
  simp [interestedPersonsDeemedToApprove]

example : ¬ conciliatorAppointmentRequired True True True False := by
  simp [conciliatorAppointmentRequired]

example : agreementEffectiveYear 2026 = 2027 := by decide

example : ¬ formerCountyInstrumentContinues True True False False False False := by
  simp [formerCountyInstrumentContinues]

end QuebecLaw.MunicipalTerritory.Provisions041To080
