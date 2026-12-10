import QuebecLaw.MunicipalAgglomerations.RepealSchedule

namespace QuebecLaw.MunicipalAgglomerations.RepealSchedule

example : predecessorVersionDate = 20050301 := rfl
example : predecessorProvisionRepealed 154 True :=
  ⟨trivial, fun h => (by decide : ¬ 155 ≤ 154) h.1, by decide⟩
example : ¬ predecessorProvisionRepealed 155 True := fun h => h.2.1 ⟨by decide, by decide⟩
example : ¬ predecessorProvisionRepealed 185 True := fun h => h.2.2 rfl
example : ¬ predecessorProvisionRepealed 154 False := fun h => h.1

end QuebecLaw.MunicipalAgglomerations.RepealSchedule
