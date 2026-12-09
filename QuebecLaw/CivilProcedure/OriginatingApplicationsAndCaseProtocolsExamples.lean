import QuebecLaw.CivilProcedure.OriginatingApplicationsAndCaseProtocols

namespace QuebecLaw.CivilProcedure

example : originatingApplicationServiceMeetsArticle140 true false = false := rfl
example : incorrectPleadingCopyMayBeReplaced true true false = false := rfl
example : ordinaryContentiousApplicationProcedureApplies true true = false := rfl
example : declaratoryApplicationMayResolveGenuineProblem .status true = true := rfl
example : plaintiffsMayJoinClaims false false true false = true := rfl
example : plaintiffsMayLimitApplicationToQuestionOfLaw true false = false := rfl
example : splittingDebtClaimProhibited true true = true := rfl
example : defendantAnswerWithinOrdinaryTimeLimit 15 = true := by decide
example : defendantAnswerWithinOrdinaryTimeLimit 16 = false := by decide
example : OriginatingSummonsContents.meetsArticle146
    ⟨true, true, true, true, true, true, false⟩ = false := rfl
example : AnswerToOriginatingSummons.meetsArticle147 ⟨true, true, true, false, true⟩ = false := rfl
example : plaintiffMustInformPartiesOfAnswersAndDefenceLawyers 2 = true := by decide
example : CaseProtocolPreparation.meetsArticle148
    ⟨true, true, true, true, true, fun _ => true⟩ = true := rfl
example : caseProtocolFiledWithinArticle149Deadline true true 80 = true := rfl
example : caseProtocolFiledWithinArticle149Deadline false true 46 = false := by decide
example : filedProtocolPresumedAccepted true true = false := rfl
example : caseProtocolAmendmentMeetsArticle150 false true true true = true := rfl
example : impleadedPersonPresumedToAcceptProtocol true false = true := rfl
example : newlyJoinedPartyTimelyProposesParticipationTerms 16 true = false := by decide
example : unopposedProposalServesAsCaseProtocol true true true false = true := rfl
example : unopposedProposalServesAsCaseProtocol true true true true = false := rfl
example : courtMayHearPresentPartyOnManagementMeasures true false = false := rfl
example : courtMayTryCaseImmediatelyAtConference false true = false := rfl
example : affidavitEvidenceRouteAppliesAtSameDayTrial true true = true := rfl
example : courtMayStayConservatoryProceeding true true true false = false := rfl
example : courtMayLiftConservatoryStay true true = true := rfl

end QuebecLaw.CivilProcedure
