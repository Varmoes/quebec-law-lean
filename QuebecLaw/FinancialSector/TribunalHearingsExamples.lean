import QuebecLaw.FinancialSector.TribunalHearings

namespace QuebecLaw.FinancialSector.TribunalHearings

example : joinderMayBeOrdered False True True := by simp [joinderMayBeOrdered]
example : ¬ hearingCompositionCompliant 4 True True := by simp [hearingCompositionCompliant]
example : expeditedHearingDesignationPermitted True True .fr True False False := by
  simp [expeditedHearingDesignationPermitted, Edition.expeditedMode]
example : ¬ expeditedHearingDesignationPermitted True True .en True False False := by
  simp [expeditedHearingDesignationPermitted, Edition.expeditedMode]
example : ¬ mayRejectEvidence False True False := by simp [mayRejectEvidence]
example : ¬ contestationFiledInTime True 16 := by simp [contestationFiledInTime]
example : ¬ decisionTimely 7 none := by simp [decisionTimely]
example : timingAloneLeavesDecisionValid True True := by simp [timingAloneLeavesDecisionValid]

end QuebecLaw.FinancialSector.TribunalHearings
