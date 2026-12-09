import QuebecLaw.IndustrialAccidents.CommissionDecisionsAndTribunalReview

namespace QuebecLaw.IndustrialAccidents

example : section349CommissionHasExclusiveJurisdiction true true = false := rfl
example : section350InterventionBarred .provisionalRemedy true true = false := rfl
example : section351InquiryMeansPermitted true false true = false := rfl
example : section352CommissionMustExtendOrRelieve true true = true := rfl
example : section353DismissalForDefectBarred true true = true := rfl
example : section354EmployerDeemedToHaveReceivedDecision false true = false := rfl
example : section355DecisionIdentificationComplies true false = true := rfl
example : section357_1OtherGroupEmployerMayNotSeekReviewOrContest true true = true := rfl
example : section358ReviewApplicationAvailable .other true 30 = true := by decide
example : section358ReviewApplicationAvailable .chapterSevenDivisionThree true 10 = false := by decide
example : section358_1ReviewApplicationFormComplies true true false = false := rfl
example : section358_2CommissionMayExtendOrRelieve true = true := rfl
example : section358_3ReviewDispositionRequirements .quash false true true = false := rfl
example : section358_4DecisionMakerAuthorized .personDesignatedByPresidentAndChiefExecutiveOfficer =
    true := rfl
example : section358_5ReviewDecisionRequirements true true true true false = false := rfl
example : section359ReviewDecisionMayBeContested true 61 = false := by decide
example : section359TribunalMayPreserveInitialIndemnity true false = false := rfl
example : section359ReviewClockStart
    (.presentationOfObservationsOrProductionOfDocumentsAfterRequestedExtraTime 28) = 28 := rfl
example : section359HearingAndDecisionPriority .actualOrDeemedWorkerStatus = .priority := rfl
example : section359HearingAndDecisionPriority .reductionOrSuspensionUnderSection142Paragraph2SubparagraphE =
    .preferential := rfl
example : section359PriorityDecisionWithinBothLimits 90 61 = false := by decide
example : section359PriorityDecisionWithinBothLimits 90 60 = true := by decide
example : section359_1ChapterSevenDivisionThreeDecisionMayBeContested true 60 = true := by decide

end QuebecLaw.IndustrialAccidents
