import QuebecLaw.ForestStandards2017.WoodenCulvertAndBridgeSchedules

namespace QuebecLaw.ForestStandards2017.WoodenCulvertAndBridgeSchedules

example : ¬ ordinaryWoodenCulvertScheduleApplies ⟨True⟩ True True := by
  simp [ordinaryWoodenCulvertScheduleApplies]

example : ¬ woodenCulvertScheduleSatisfied ⟨True⟩ ⟨True, True, True, True, False⟩ := by
  simp [woodenCulvertScheduleSatisfied]

example : ¬ bridgePreWorkDocumentsSatisfied ⟨True⟩ True True True False True := by
  simp [bridgePreWorkDocumentsSatisfied]

example : ordinaryBridgeFinalSubmissionSatisfied ⟨True⟩ 30 True True True False False := by
  simp [ordinaryBridgeFinalSubmissionSatisfied]

example : ¬ ordinaryBridgeFinalSubmissionSatisfied ⟨False⟩ 30 True True True False False := by
  simp [ordinaryBridgeFinalSubmissionSatisfied]

example : ¬ motorizedAtvTrailBridgeLoadNoticeSatisfied ⟨True⟩ True False True False False := by
  simp [motorizedAtvTrailBridgeLoadNoticeSatisfied]

end QuebecLaw.ForestStandards2017.WoodenCulvertAndBridgeSchedules
