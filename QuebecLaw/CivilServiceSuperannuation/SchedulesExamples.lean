import QuebecLaw.CivilServiceSuperannuation.Schedules

namespace QuebecLaw.CivilServiceSuperannuation.Schedules

example : instalmentAgeCap 25 = some 35 := rfl
example : instalmentAgeCap 60 = some 14 := rfl
example : instalmentAgeCap 80 = some 10 := rfl

example : instalmentPeriodAllowed True 60 2 10 :=
  ⟨trivial, 14, rfl, by decide, by decide⟩

example : additionalPensionCents 18 .women = some 45692 := rfl
example : additionalPensionCents 60 .women = none := rfl
example : additionalPensionCents 64 .men = some 9246 := rfl
example : additionalPensionCents 17 .men = none := rfl

example : ¬ consolidationRepeals True True True .section86bFirstFive :=
  fun h => (by decide : PredecessorUnit.section86bFirstFive ≠ .otherUnit) h.2.2.2

end QuebecLaw.CivilServiceSuperannuation.Schedules
