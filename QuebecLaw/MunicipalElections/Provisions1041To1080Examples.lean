import QuebecLaw.MunicipalElections.Provisions1041To1080

namespace QuebecLaw.MunicipalElections.Provisions1041To1080

example : municipalLegislationRepealedToScheduledExtent True := trivial
example : ¬ pre1988InstrumentInoperativeToExtentOfConflict True False := fun h => h.2
example : ¬ referenceRedirectedToCorrespondingProvision True True False := fun h => h.2.2
example : staggeredElectionBylawTimingGate True True 19870930 19870930 19871231 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩
example : ¬ staggeredElectionBylawTimingGate True True 19870930 19871001 19871231 :=
  fun h => (by decide : ¬ 19871001 ≤ 19870930) h.2.2.2.1
example : ¬ section44DeferredUntilFirstRegularElection True 6 False :=
  fun h => (by decide : ¬ 6 < 6) h.2.1
example : ¬ legacyDisqualifiedTermEndsAtJudgmentFinality True True True := fun h => h.2.2 trivial
example : discontinuedDisqualificationGroundMayBeInvoked True 19871231 := ⟨trivial, by decide⟩
example : ¬ discontinuedDisqualificationGroundMayBeInvoked True 19880101 :=
  fun h => (by decide : ¬ 19880101 < 19880101) h.2
example : ¬ valuationRollScheduleSubstitutesForElectorList True True := fun h => h.2 trivial

end QuebecLaw.MunicipalElections.Provisions1041To1080
