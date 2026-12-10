import QuebecLaw.LandUsePlanning.Provisions046To090

namespace QuebecLaw.LandUsePlanning.Provisions046To090

example : ¬ MunicipalityMaySeekCommissionAssessment True False 16 := by
  simp [MunicipalityMaySeekCommissionAssessment]

example : ¬ PartnerOpinionWindowSatisfied true 19 18 := by
  simp [PartnerOpinionWindowSatisfied]

example : PartnerOpinionWindowSatisfied true 20 20 := by
  simp [PartnerOpinionWindowSatisfied]

example : ¬ DraftPlanPublicMeetingDutySatisfied True True False False False := by
  simp [DraftPlanPublicMeetingDutySatisfied]

end QuebecLaw.LandUsePlanning.Provisions046To090
