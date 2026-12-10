import QuebecLaw.MunicipalRoadContributions.Schedules

namespace QuebecLaw.MunicipalRoadContributions.Schedules

example (commencement : Nat) : RevisedStatutes1964Chapter180Repealed True True commencement commencement := by
  simp [RevisedStatutes1964Chapter180Repealed]

example (commencement observation : Nat) :
    ¬ RevisedStatutes1964Chapter180Repealed True False commencement observation := by
  simp [RevisedStatutes1964Chapter180Repealed]

end QuebecLaw.MunicipalRoadContributions.Schedules
