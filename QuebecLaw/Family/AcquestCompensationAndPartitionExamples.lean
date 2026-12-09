import QuebecLaw.Family.AcquestCompensationAndPartition

namespace QuebecLaw.Family

example : article475MassesForAcceptedPartition true = [.privateProperty, .acquests] := rfl
example : article475CompensationStatement false 45 10 = none := rfl
example : article476ValuationDates true = ⟨.dissolution, .liquidation, .alienationDuringRegime⟩ :=
  rfl
example : article477NoCompensationForDisbursement true = true := rfl
example : article478CompensationAsIfPaidWithAcquests true false = false := rfl
example : article479FinePaymentGivesRiseToCompensation true true = true := rfl
example : AcquestCompensationStatement.article480Settlement ⟨45, 10⟩ =
    .returnToAcquestsByTakingLessInValueOrWithPrivateProperty 35 := rfl
example : AcquestCompensationStatement.article480Settlement ⟨10, 45⟩ =
    .removeAssetsFromAcquestsUpToAmount 35 := rfl
example : article481EachSpousesShare 21 = (21, 2) := rfl
example : article482SurvivingOrPresentSpouseMayRequireProperty true true false true = false := rfl
example : article482CourtFixesSecurityAndPayment true true = true := rfl
example : article483ValuationDecision false false = .expertsDesignatedByCourt := rfl
example : article484CreditorRecourse false false false 10 = .againstWholeDebtorsPatrimony := rfl
example : article484CreditorRecourse true false false 10 = .againstDebtorSpouseOnly := rfl
example : article484CreditorRecourse true false true 10 =
    .mayAlsoPursueOtherSpouseUpToAcquestsReceived 10 := rfl
example : article484InterspousalRemedyAmount true 5 = some 5 := rfl

end QuebecLaw.Family
