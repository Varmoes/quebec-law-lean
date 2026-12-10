import QuebecLaw.HighwaySafety.HistoricalLowSpeedAccess

namespace QuebecLaw.HighwaySafety.HistoricalLowSpeedAccess

private def verifiedPilot : VehicleContext := ⟨⟨20130717, True⟩, True, True, True⟩

example : verifiedPilot.specialRulesApply :=
  ⟨⟨trivial, by decide, by decide⟩, trivial, trivial, trivial⟩

example : ¬ HistoricalContext.applies ⟨20140113, True⟩ :=
  fun applies => (by decide : ¬ 20140113 < revocationDate) applies.2.2

example : ¬ HistoricalContext.applies ⟨20130801, False⟩ := fun applies => applies.1

example : ¬ publicRoadAccessBar verifiedPilot := fun blocked => blocked.2.2 ⟨trivial, trivial⟩

example : inclineBar verifiedPilot 1500 :=
  ⟨⟨⟨trivial, by decide, by decide⟩, trivial, trivial, trivial⟩, by decide⟩

example : ¬ classFiveFineAmount 299 := fun h => (by decide : ¬ 300 ≤ 299) h.1

example : informationNoticeCompliant True True 13 18 := ⟨trivial, trivial, rfl, rfl⟩

example : ¬ signAuthorized ⟨20130717, True⟩ True True True True False
    .requireIndicatedDirection := fun h => h.2.2.2.2

end QuebecLaw.HighwaySafety.HistoricalLowSpeedAccess
