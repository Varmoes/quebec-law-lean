import QuebecLaw.HistoricalPublicBargaining.Schedules

namespace QuebecLaw.HistoricalPublicBargaining.Schedules

example : ¬ collegeTeacherLocalUnionRelease True True True True :=
  fun h => h.2.2.2 trivial

example : socialAffairsLocalMatter True True .probation := ⟨trivial, trivial⟩

example : collegeSupportUnionSecurityArrangement True True True :=
  ⟨trivial, trivial, trivial⟩

example : selectedGovernmentAgencyListed True .centreDeLaFrancophonieDesAmeriques := trivial

example : ¬ consolidationRepeals True True True 101 := fun h => h.2.2.2 rfl

end QuebecLaw.HistoricalPublicBargaining.Schedules
