import QuebecLaw.CivilProcedure.QuebecDistrictCivilPractice

namespace QuebecLaw.CivilProcedure.QuebecDistrictCivilPractice

example : ¬ lengthyCase 5 := by simp [lengthyCase]
example : ¬ incidentalApplicationNotice False True False := by simp [incidentalApplicationNotice]
example : jointSettlementTiming 20 True := by simp [jointSettlementTiming]
example : ¬ videoOriginatingWitnesses 4 True True := by simp [videoOriginatingWitnesses]
example : ¬ lexiusConfidentiality True True False False True := by simp [lexiusConfidentiality]
example : lexiusJointDecisionWithoutTrial False True := by simp [lexiusJointDecisionWithoutTrial]
example : lexiusCommercialProceeding False True := by simp [lexiusCommercialProceeding]
example : ¬ section18Applies True := by simp [section18Applies]
example : lexiusCommercialMarkings True False False := by simp [lexiusCommercialMarkings]
example : lexiusSchedulePublicationOffset 100 = 115 := rfl

end QuebecLaw.CivilProcedure.QuebecDistrictCivilPractice
