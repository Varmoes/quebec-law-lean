import QuebecLaw.CorrectionalPeaceOfficersPension.Schedules

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Schedules

example : instalmentAgeCap 30 = some 32 := rfl
example : instalmentAgeCap 51 = some 20 := rfl
example : instalmentPeriodAllowed True 51 3 15 :=
  ⟨trivial, 20, rfl, by decide, by decide⟩
example : fundReturnRateOn 20140531 = some 858 := by decide
example : fundReturnRateOn 20140601 = some 871 := by decide
example : fundReturnRateOn 20260601 = some 766 := by decide
example : externalIndexRateOn 20260601 = some 277 := by decide

end QuebecLaw.CorrectionalPeaceOfficersPension.Schedules
