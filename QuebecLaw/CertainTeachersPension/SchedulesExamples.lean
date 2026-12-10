import QuebecLaw.CertainTeachersPension.Schedules

namespace QuebecLaw.CertainTeachersPension.Schedules

example : listedPremium 17 .men = none := rfl
example : listedPremium 18 .women = some 3537 := rfl
example : listedPremium 50 .men = some 17424 := rfl
example : listedPremium 80 .women = some 28661 := rfl
example : ¬ originalConsolidationRepeals True True True 115 := fun h => h.2.2.2 rfl

end QuebecLaw.CertainTeachersPension.Schedules
