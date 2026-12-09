import QuebecLaw.LabourCode.PopulationWellBeingServices

namespace QuebecLaw.LabourCode

example : section111_22_2ChapterApplies (.governmentDepartmentAgencyOrBody true) = false := rfl
example : section111_22_2ChapterApplies .institutionUnderSection111_2Paragraph2 = false := rfl
example : section111_22_3QualifyingService .environmental false = false := rfl
example : section111_22_4GovernmentMayDesignate true true false = false := rfl
example : section111_22_4OrderEffective true true = false := rfl
example : section111_22_4OrderNotificationComplete true false = false := rfl
example : section111_22_5RequestAvailable true true false = false := rfl
example : section111_22_5TribunalMayOrderMaintenance true false = false := rfl
example : section111_22_6DecisionApplies true false = false := rfl
example : section111_22_7NegotiationWithinWindow true 7 = true := by decide
example : section111_22_7NegotiationWithinWindow true 8 = false := by decide
example : section111_22_7NegotiationParametersMayBeUsed .college true true false = false := rfl
example : section111_22_7AgreementForApprovalComplies true true = true := rfl
example : section111_22_8SufficiencyAssessmentRequired true = true := rfl
example : section111_22_8TribunalMustDetermineServicesAndManner true false = false := rfl
example : section111_22_8TribunalMustDetermineServicesAndManner true true = true := rfl

end QuebecLaw.LabourCode
