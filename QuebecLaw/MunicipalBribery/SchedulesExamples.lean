import QuebecLaw.MunicipalBribery.Schedules

namespace QuebecLaw.MunicipalBribery.Schedules

example (commencementDate : Nat) :
    RevisedStatutes1964Chapter173Repealed True True commencementDate commencementDate := by
  simp [RevisedStatutes1964Chapter173Repealed]

example (commencementDate evaluationDate : Nat) :
    ¬ RevisedStatutes1964Chapter173Repealed True False commencementDate evaluationDate := by
  simp [RevisedStatutes1964Chapter173Repealed]

end QuebecLaw.MunicipalBribery.Schedules
