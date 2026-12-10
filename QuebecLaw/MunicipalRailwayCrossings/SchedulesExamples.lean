import QuebecLaw.MunicipalRailwayCrossings.Schedules

namespace QuebecLaw.MunicipalRailwayCrossings.Schedules

example (commencement : Nat) : RevisedStatutes1964Chapter181Repealed True True commencement commencement := by
  simp [RevisedStatutes1964Chapter181Repealed]

example (commencement observation : Nat) :
    ¬ RevisedStatutes1964Chapter181Repealed True False commencement observation := by
  simp [RevisedStatutes1964Chapter181Repealed]

end QuebecLaw.MunicipalRailwayCrossings.Schedules
