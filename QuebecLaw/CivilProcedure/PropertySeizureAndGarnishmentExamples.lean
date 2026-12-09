import QuebecLaw.CivilProcedure.PropertySeizureAndGarnishment

namespace QuebecLaw.CivilProcedure

example : article705ImmovableSeizureEffected true true false = false := rfl
example : article706SeparateSeizurePermitted true false true = false := rfl
example : article706SeparateSeizurePermitted true true true = true := rfl
example : article707SeizureMinutesComplete ⟨true, true, true, true, true, true, true, true, false⟩
    = false := rfl
example : article708MovableRegistryCheckRequired .roadVehicle = true := rfl
example : article709DebtorSaleMayConclude true true true true = false := rfl
example : article710ReplacementAvailable true true true true = false := rfl
example : article711DeclarationComplies ⟨true, true, true⟩ 11 = false := by decide
example : article712GarnisheeMustDeliverProperty true false = false := rfl
example : article713IncomeRemittanceTimely true 10 = true := by decide
example : article713IncomeSeizureRemainsBinding true true = false := rfl
example : article714NoticeSufficient true 4 = false := by decide
example : article715ConditionalSeizureBinding true false = true := rfl
example : article716ReleaseAndSeizingCreditorCostLiability true false true = false := rfl
example : article717LateDeclarationOrDepositAuthorizationAvailable true true = true := rfl
example : article718BailiffMustAdviseParties .supportAward true false true = false := rfl
example : article719SupportSeizureMayBeReleased true false false true = false := rfl
example : article720SupportSeizureStayAvailable true false true true true false = false := rfl
example : article721SeizureBecomesEnforceableAgain false true = true := rfl
example : article721ResumedRemittanceComplies true true 11 = false := by decide
example : article722SearchAuthorityRequirements true false true true = false := rfl

end QuebecLaw.CivilProcedure
