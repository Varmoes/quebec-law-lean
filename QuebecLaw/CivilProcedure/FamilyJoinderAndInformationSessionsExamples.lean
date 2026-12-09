import QuebecLaw.CivilProcedure.FamilyJoinderAndInformationSessions

open QuebecLaw.CivilProcedure

example : article412PatrimonialClaimMayBeJoined true true true true true = false := rfl
example : article412_1ContributionClaimMayBeJoined true true true = true := rfl
example : article412_1DeprivationApplicationMayBeJoined true false true = false := rfl
example : article413PropertyStatementRequired true = true := rfl
example : article413ClaimantsFinancialFilingRequirementsMet true true 9 = false := rfl
example : article413ClaimantsFinancialFilingRequirementsMet true true 10 = true := rfl
example : article413DefendantsFinancialFilingRequirementsMet false true 5 = true := rfl
example : article414AffidavitCountAllowed true true false 2 = true := rfl
example : article414AffidavitCountAllowed false true false 2 = false := rfl
example : article415AgreementReviewConditionsMet true false = false := rfl
example : article416CourtMayOrderProvisionForCosts true = true := rfl
example : article417ExemptionCertificateQualifies true .recognizedDomesticViolenceAssistance =
    true := rfl
example : article417TrialRoute true false true true false false =
    .sessionRequiredBeforeTrial := rfl
example : article417TrialRoute true false false false true false =
    .mayProceedWithThreeMonthParticipationOrder := rfl
example : article418RequiredTopicsCovered ⟨true, true, true, true, false⟩ = false := rfl
example : article419GroupSessionCompliant .exactlyOneLegalProfessional true true true 2 1 = true := rfl
example : article419GroupSessionCompliant .exactlyOneLegalProfessional true true true 2 2 = false := rfl
example : article419GroupSessionCompliant .atLeastOneLegalProfessional true true true 2 2 =
    true := rfl
