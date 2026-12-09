import QuebecLaw.CivilProcedure.ClassActionRecoveryAndAppeal

namespace QuebecLaw.CivilProcedure

example : article593ReviewOfCostsAndFeeRequirements true true false true = false := rfl
example : article593CourtMaySetFee true = true := rfl
example : article594ForeignClassActionSafeguards .recognizeJudgment
    ⟨true, true, true, true, false, false⟩ = true := rfl
example : article594ForeignClassActionSafeguards .recognizeJudgment
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : article595CollectiveRecoveryRequired true = true := rfl
example : article595CourtMayOrderDeposit true false = false := rfl
example : article596BalanceDestination true = .accessToJusticeFund := rfl
example : article597ThirdPartyRemittanceAppropriate false false true = true := rfl
example : article597RemittanceRequiredSteps true true true false true = false := rfl
example : article598AllocateRecoveredAmount 100 25 90 10 = ⟨25, 75, 0, 0⟩ := by decide
example : article598AllocateRecoveredAmount 100 25 30 15 = ⟨25, 30, 15, 30⟩ := by decide
example : article599IndividualClaimFiledAsRequired true false = false := rfl
example : article600IndividualClaimDeciderAuthorized (.specialClerk false) = false := rfl
example : article601PreliminaryExceptionAvailable true false = false := rfl
example : article602AppealAsOfRight true = true := rfl
example : article602MemberMaySeekSubstitution true true false = false := rfl
example : article603AppealNoticeContentRequestComplete true = true := rfl
example : article604CourtOfAppealMayReturnRecord .collectiveRecovery true = true := rfl

end QuebecLaw.CivilProcedure
