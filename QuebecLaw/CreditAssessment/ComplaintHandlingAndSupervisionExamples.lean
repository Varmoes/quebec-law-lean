import QuebecLaw.CreditAssessment.ComplaintHandlingAndSupervision

namespace QuebecLaw.CreditAssessment.ComplaintHandlingAndSupervision

example : policyAndSummarySufficient37 true true true true false = false := by decide
example : complaintNoticeSufficient39 10 true true true = true := by decide
example : complaintNoticeSufficient39 11 true true true = false := by decide
example : examinationMayBeRequested40 true false true = true := by decide
example : examinationMayBeRequested40 false true true = false := by decide
example : disputeResolutionConditions42 61 true true = true := by decide
example : disputeResolutionConditions42 61 true false = false := by decide
example : sessionMaterialInadmissible43 true true true = false := by decide
example : intermediaryProtectedAgainstCompulsion43 true true true = true := by decide
example : disclosureBarred44 true false = true := by decide
example : onlineAccessSufficient46 true false = false := by decide
example : authorityRequestResponseSufficient51 true false = false := by decide
example : agentInstructionSufficient52 true true true false = false := by decide
example : guidelinePublicationSufficient53 true true true false true = false := by decide
example : communicationSubject54 .guideline =
    .measuresForMeetingAgentObligationsUnderChaptersIIIAndIV := rfl

end QuebecLaw.CreditAssessment.ComplaintHandlingAndSupervision
