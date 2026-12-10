import QuebecLaw.GuidedLandTransportSafety.Provisions001To046

namespace QuebecLaw.GuidedLandTransportSafety.Provisions001To046

example : constructionDivisionExcluded False False False True 1999 := by
  simp [constructionDivisionExcluded]
example : ¬ constructionDivisionExcluded False False False True 2000 := by
  simp [constructionDivisionExcluded]
example : ¬ constructionCommencementGate True False False False := by
  simp [constructionCommencementGate]
example : ¬ objectionStageConstructionGate True True False := by
  simp [objectionStageConstructionGate]
example : reasonedApprovalDecisionTimely True True True 60 := by
  simp [reasonedApprovalDecisionTimely]
example : ¬ reasonedApprovalDecisionTimely True True True 61 := by
  simp [reasonedApprovalDecisionTimely]
example : orderedWorkGuidewayOwnerShare 2000 500 100 := by
  unfold orderedWorkGuidewayOwnerShare
  decide
example : orderedWorkGuidewayOwnerShare 2000 30 30 := by
  unfold orderedWorkGuidewayOwnerShare
  decide
example : ¬ municipalSubsidyCeiling 100 81 := by simp [municipalSubsidyCeiling]
example : ¬ accidentReportRequired True True False True := by simp [accidentReportRequired]

end QuebecLaw.GuidedLandTransportSafety.Provisions001To046
