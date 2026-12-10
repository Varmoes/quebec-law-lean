import QuebecLaw.NursesAct.Regulation1

namespace QuebecLaw.NursesAct.Regulation1

example : authorizedClinicActivity ⟨fun n => n = 2⟩ True True True True True :=
  ⟨rfl, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ authorizedClinicActivity ⟨fun n => n = 2⟩ True True True True False :=
  fun h => h.2.2.2.2.2

end QuebecLaw.NursesAct.Regulation1
