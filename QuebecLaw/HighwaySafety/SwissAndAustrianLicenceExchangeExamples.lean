import QuebecLaw.HighwaySafety.SwissAndAustrianLicenceExchange

namespace QuebecLaw.HighwaySafety.SwissAndAustrianLicenceExchange

example : ¬ endsByNotice True 89 := by
  simp [endsByNotice]

example : endsByNotice True 90 := by
  simp [endsByNotice]

example : outboundClass .swiss .class6C = some .categoryA1 := rfl

example : outboundClass .austrian .class6C = none := rfl

example : ¬ requiresProbationaryClass5 24 24 := by
  simp [requiresProbationaryClass5]

example : ¬ applies ⟨True, True, True⟩ := by
  simp [applies]

example : ¬ outboundSpecialRequirement .austrian 17 True True := by
  simp [outboundSpecialRequirement]

end QuebecLaw.HighwaySafety.SwissAndAustrianLicenceExchange
