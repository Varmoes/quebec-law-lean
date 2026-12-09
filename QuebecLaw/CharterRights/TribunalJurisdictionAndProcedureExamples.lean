import QuebecLaw.CharterRights.TribunalJurisdictionAndProcedure

namespace QuebecLaw.CharterRights

example : charterTribunalApplicationStanding .section91 false false true = true := rfl
example : charterTribunalApplicationStanding .section90 false false true = false := rfl
example : publicBodyEqualAccessApplicationStanding .section19 false true = true := rfl
example : tribunalHoldsInquiryCommissionerPower true true = false := rfl
example : tribunalMayUseCivilProcedureToFillRegulatoryGap true false = false := rfl
example : charterTribunalApplicationFormPermitted true false false = true := rfl
example : charterTribunalFilingVenue true true false true = false := rfl
example : charterTribunalResponseMeetsSection115 (.defence true) 45 true false = true := by decide
example : charterTribunalResponseMeetsSection115 (.defence true) 46 true false = false := by decide
example : tribunalPartyByLawMayIntervene .commission false = false := rfl
example : charterTribunalApplicationMayBeAmended true true true false = false := rfl
example : charterTribunalPartyMayRequestRecusation true true false true = true := rfl
example : tribunalHearingInDifferentDistrictAuthorized true true false = false := rfl
example : CharterTribunalHearingNotice.meetsSection120
    ⟨true, true, true, true, true⟩ false true 1 = true := by decide
example : CharterTribunalHearingNotice.meetsSection120
    ⟨true, true, true, true, true⟩ false false 1 = false := by decide
example : tribunalMayRestrictInformationDisclosure true false = false := rfl
example : tribunalMayProceedDespiteDefault true true true = false := rfl
example : charterTribunalEvidenceAdmissibilityConditionsMet true true true false = false := rfl
example : tribunalDepositionsMustBeRecorded true = false := rfl
example : tribunalDecisionCopyOrExtractAvailable true false = false := rfl
example : tribunalMayAwardOrApportionCosts false = false := rfl
example : tribunalMayInformallyCorrectClericalError true false true = false := rfl
example : tribunalMayReviseOrRevokeDecision (.substantiveOrProceduralDefect true true)
    false false = false := rfl
example : tribunalDecisionDeemedNotifiedWhenRendered true = true := rfl

end QuebecLaw.CharterRights
