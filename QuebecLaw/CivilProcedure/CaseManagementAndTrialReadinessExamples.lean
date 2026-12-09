import QuebecLaw.CivilProcedure.CaseManagementAndTrialReadiness

namespace QuebecLaw.CivilProcedure

example : article157SpecialManagementAvailable (.seizedJudge false) true = false := rfl
example : article158MeasureWithinScope (.safeguardOrder 6) = true := by decide
example : article158MeasureWithinScope (.safeguardOrder 7) = false := by decide
example : article158JointExpertEvidenceMayBeImposed true true true true false = false := rfl
example : article159DecisionGoverns true true = false := rfl
example : article160AdultNoticeTargetQualifies (.publicCurator false) = false := rfl
example : article161SettlementConferenceAssignmentAvailable false true false true = true := rfl
example : article162SettlementConferencePurpose true true = true := rfl
example : article163ConferenceStaysProceeding = false := rfl
example : article164SettlementAuthorityAvailable false true = true := rfl
example : article165ConferenceMayBeConverted true false = false := rfl
example : article166TimingSatisfied true (.beforeConferenceOnProtocol 9) = false := by decide
example : article166TimingSatisfied false (.beforeConferenceOnProtocol 3) = true := by decide
example : article167WrongCourtDisposition false = .dismiss := rfl
example : article168DismissalAfterCurePeriod true false = true := rfl
example : article169ConsequenceAvailable .strikingOfAllegations false true = false := rfl
example : article170FactMayBeAlleged true true = true := rfl
example : article171DefencePresumptivelyOral false false = true := rfl
example : article172CrossApplicationDefenceForm false = .oral := rfl
example : article173ReadinessStartDay false 12 1 = 1 := rfl
example : article173OrdinaryReadinessPeriodMonths true = 12 := rfl
example : article173ExtensionGroundAvailable false false (.atConference true) = false := rfl
example : article173ExtensionGroundAvailable true false (.afterConference false true) = false := rfl
example : article174DeclarationDeemedConfirmed (some 15) 16 = false := by decide
example : article174DeclarationDeemedConfirmed none 16 = true := by decide
example : article175ClerkSetsDown false true = false := rfl
example : article175CourtOrderSetsDown true true = true := rfl

end QuebecLaw.CivilProcedure
