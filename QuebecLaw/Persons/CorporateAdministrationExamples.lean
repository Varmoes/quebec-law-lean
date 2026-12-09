import QuebecLaw.Persons.CorporateAdministration

namespace QuebecLaw.Persons

example : boardMayExerciseEnumeratedPower .delegateSelectedPower = true := rfl
example : managementBylawRequiresApprovalAtNextGeneralMeeting = true := rfl
example : boardDecisionHasMajority 4 8 = false := by decide
example : directorDecisionResponsibility true false = .presumedNotToHaveApproved := rfl
example : directorDecisionResponsibility false true = .dissentException := rfl
example : directorDesignationMeetsArticle338 true false = false := rfl
example : ordinaryDirectorTermYears = 1 := rfl
example : directorTermContinuesAtExpiry false = true := rfl
example : remainingDirectorsMayConveneDespiteVacancies 2 3 = true := by decide
example : remainingDirectorsMayActAlone true .conservatory false = true := rfl
example : remainingDirectorsMayActAlone true .requiringImmediateAction false = false := rfl
example : courtMayGrantBlockedBoardRelief .grantCastingVote true true true = true := rfl
example : CorporateBoardRecord.memberMayAccess .necessaryRegister = true := rfl
example : custodianCopyProvesContents true true true = false := rfl
example : boardMayParticipateThroughCommunicationMeans false true = false := rfl
example : annualGeneralMeetingConvocationMeetsArticle345 true true = true := rfl
example : firstGeneralMeetingTimingMeetsArticle345 false = false := rfl
example : CorporateAnnualMeetingNotice.meetsArticle346 ⟨true, true, true, 10⟩ = true := by decide
example : CorporateAnnualMeetingNotice.meetsArticle346 ⟨true, true, true, 46⟩ = false := by decide
example : annualGeneralMeetingNoticeHasRequiredFinancialStatements true true false = false := rfl
example : generalMeetingMayDeliberateOnBusiness false true false = false := rfl
example : memberMayRaiseQuestionOfInterestAtAnnualMeeting true true = true := rfl
example : quorumMeetsBothArticle349Formulations 5 3 10 5 = false := by decide
example : quorumMeetsBothArticle349Formulations 5 3 10 6 = true := by decide
example : memberMayBeRepresentedAtMeeting false = false := rfl
example : generalMeetingDecisionHasMajority 3 5 = true := by decide
example : generalMeetingVoteMethod true = .secretBallot := rfl
example : membersMayRequireGeneralMeeting 2 20 true = true := by decide
example : membersMayRequireGeneralMeeting 2 21 true = false := by decide
example : signatoryMayConveneRequestedGeneralMeeting true false true = false := rfl
example : legalPersonMustReimburseMeetingExpense true true = false := rfl
example : corporateMeetingNoticeWaived false true true = false := rfl
example : corporateWrittenResolutionEquivalentToMeetingResolution true false = false := rfl
example : corporateWrittenResolutionCopyMustBeKeptWithMinutes = true := rfl

end QuebecLaw.Persons
