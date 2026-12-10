import QuebecLaw.HighwaySafety.RoadSignsAndTrafficDuties

namespace QuebecLaw.HighwaySafety.RoadSignsAndTrafficDuties

example : ¬ highwayInstallationProhibited True True := by
  unfold highwayInstallationProhibited
  decide

example : ¬ privatePropertyRemovalAvailable True True True True 47 := by
  unfold privatePropertyRemovalAvailable
  decide

example : privatePropertyRemovalAvailable True True True True 48 := by
  unfold privatePropertyRemovalAvailable
  decide

example : systemAlterationProhibited True False False True := by
  unfold systemAlterationProhibited
  decide

example : bridgeLoadFine 5 = 1100 := rfl
example : bridgeLoadFine 10 = 1850 := rfl
example : bridgeLoadFine 11 = 2050 := rfl

example : bridgeLoadOwnerFineCorrect True True 11 2050 :=
  ⟨True.intro, True.intro, rfl⟩

end QuebecLaw.HighwaySafety.RoadSignsAndTrafficDuties
