import QuebecLaw.MunicipalPowers.Provisions141To175

namespace QuebecLaw.MunicipalPowers.Provisions141To175

example : ¬ publicUtilityAlienationApprovalRequired True True := fun h => h.2 trivial

example : drainageDitchException True True 99 := ⟨trivial, trivial, by decide⟩

example : ¬ drainageDitchException True True 100 := fun h => (by decide : ¬ 100 < 100) h.2.2

example : ¬ watercourseBylawProsecutionTimely True False := fun h => h.2

example : watercourseWorkNoticeCompliant False True := .inr trivial

example : watercourseDelegateBoardDefault True True True := ⟨trivial, trivial, trivial⟩

example : regionalHydroVotingMinimum 50 100 := by
  unfold regionalHydroVotingMinimum
  decide

example : ¬ regionalHydroVotingMinimum 49 100 := by
  unfold regionalHydroVotingMinimum
  decide

example : mayBeginRegionalPowerOperation True True 45 := ⟨trivial, trivial, by decide⟩

example : ¬ powerParticipationAndSuretyWithinCap 60 45 100 := by
  unfold powerParticipationAndSuretyWithinCap
  decide

example : ¬ regionalParkRoadBylawAllowed True True := fun h => h.2 trivial

example : maySubsidizeOrGuaranteeParkOperator True True := ⟨trivial, trivial⟩

end QuebecLaw.MunicipalPowers.Provisions141To175
