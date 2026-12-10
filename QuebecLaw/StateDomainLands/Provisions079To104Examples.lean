import QuebecLaw.StateDomainLands.Provisions079To104

namespace QuebecLaw.StateDomainLands.Provisions079To104

example : ¬ stateRoadAuthorizationRequired True True True := fun h => h.2.2 trivial
example : evictionApplicationNoticeGate True True 6 := ⟨trivial, trivial, by decide⟩
example : stateDevolutionDayAfterExecutableJudgment = 10 := rfl
example : unlawfulBuildingTakingPossessionAvailable True True True True 7 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩
example : ¬ stateRightCancellationNoticeGate True True False 30 := fun h => h.2.1 trivial
example : accessContraventionFineBounds true = (100, 400) := rfl
example : ¬ historicalTransitionalOrderAvailable True False True := fun h => h.2.1

end QuebecLaw.StateDomainLands.Provisions079To104
