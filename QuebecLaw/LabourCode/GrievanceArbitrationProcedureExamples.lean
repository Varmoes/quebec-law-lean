import QuebecLaw.LabourCode.GrievanceArbitrationProcedure

namespace QuebecLaw.LabourCode

example : section100_1ProceedingsBarred true false = false := rfl
example : section100_1_1AssessorsRequired true 15 = true := rfl
example : section100_1_1DesignationTimely 16 = false := rfl
example : section100_1_1MayProceedWithoutAssessor false true = true := rfl
example : section100_1_2ReplacementProcedure false = .designationByOriginallyDesignatingParty :=
  rfl
example : section100_1_2MayContinueWithoutReplacement true = true := rfl
example : section100_2InquiryComplies true true false true = false := rfl
example : section100_2PrehearingConferenceRequired true = true := rfl
example : section100_2_1RejectionOnFormOrProcedureBarred true = true := rfl
example : section100_3AcknowledgmentAndFilingRequired true true = true := rfl
example : section100_3_1DefaultTimingComplies 29 = false := rfl
example : section100_3_1TimingComplies true false false false 40 = false := rfl
example : section100_3_1TimingComplies false false true false 1 = true := rfl
example : section100_3_1DisclosureComplies true true false true true = false := rfl
example : section100_4SittingMustBePublic true = false := rfl
example : section100_5HearingOpportunityComplies true true false = false := rfl
example : section100_5MayProceedWithoutInterestedParty true true 4 = false := rfl
example : section100_5MayProceedWithoutInterestedParty true true 5 = true := rfl
example : section100_6SummonsPermitted true true = false := rfl
example : section100_6SummonsServiceTimely 5 = true := rfl
example : section100_6CompulsionAvailable true true = true := rfl
example : section100_6SuperiorCourtWitnessIndemnityPayable true true = false := rfl
example : section100_6TravelAndLivingExpensesPayable true = true := rfl
example : section100_6WitnessExpenseAllocation true = .equalSharesByParties := rfl
example : section100_7WitnessQuestionPermitted true = true := rfl
example : section100_8RefusalOnIncriminationOrExposureGroundPermitted = false := rfl
example : section100_8AnswerUseBarred true true false = false := rfl
example : section100_9PartiesMustBeInvited true = true := rfl
example : section100_9PropertyExaminationPermitted .french true false true = true := rfl
example : section100_9PropertyExaminationPermitted .english true false true = false := rfl
example : section100_9_1IrrelevancePresumed true (.reportingDelay true) = false := rfl
example : section100_9_1IrrelevancePresumed true (.sexualBehaviour false true) = true := rfl
example : section100_9_1IrrelevancePresumed true (.sexualBehaviour true true) = false := rfl
example : section100_9_1InCameraArticle209DebateRequired true = true := rfl
example : section100_10ArbitrationReferralRequired true = true := rfl
example : section100_11AwardComplies false = false := rfl
example : section100_12PowerAvailable (.fixAwardAmount false) = false := rfl
example : section100_12AdditionalInterestIndemnityRate 8 5 = 3 := rfl
example : section100_12DisciplinaryDecisionPermitted true (.amend false true) = false := rfl
example : section100_12DisciplinaryDecisionPermitted true (.amend true false) = true := rfl
example : section100_12DisciplinaryDecisionPermitted true (.substitute true) = false := rfl
example : section100_16ArbitratorMayReopenInquiryOnOwnMotion = true := rfl

end QuebecLaw.LabourCode
