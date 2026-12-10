import QuebecLaw.MunicipalRegrouping.Schedules

namespace QuebecLaw.MunicipalRegrouping.Schedules

example (commencement : Nat) :
    Statutes1971Chapter53ProvisionRepealed True False 24 True commencement commencement := by
  simp [Statutes1971Chapter53ProvisionRepealed]

example (commencement : Nat) :
    ¬ Statutes1971Chapter53ProvisionRepealed True False 28 True commencement commencement := by
  simp [Statutes1971Chapter53ProvisionRepealed]

example (commencement : Nat) :
    ¬ Statutes1971Chapter53ProvisionRepealed True True 25 True commencement commencement := by
  simp [Statutes1971Chapter53ProvisionRepealed]

end QuebecLaw.MunicipalRegrouping.Schedules
