import QuebecLaw.Obligations.MarineInsuranceIndemnityAndSubrogation

namespace QuebecLaw.Obligations

example : article2611ApportionedInsuredValue 120 30 90 = some ⟨3600, 90⟩ := rfl
example : article2611ApportionedInsuredValue 120 30 0 = none := rfl
example : article2611MayUseNetArrivedSoundValues true false = false := rfl
example : article2612ContributionIndemnity 60 100 120 0 = some ⟨6000, 100⟩ := rfl
example : article2612ContributionIndemnity 60 100 70 10 = some ⟨3600, 100⟩ := rfl
example : article2613CivilLiabilityIndemnity 120 100 = 100 := rfl
example : article2614UseSubsectionByAnalogy true = true := rfl
example : article2615MayRecoverForLossOfPart .totalLossOfApportionablePart = true := rfl
example : article2615MayRecoverForLossOfPart .other = false := rfl
example : article2616ExpenseRecoverableDespiteWarranty .salvage = true := rfl
example : article2616CountsTowardParticularAveragePercentage .generalAverageLoss = false := rfl
example : article2616CountsTowardParticularAveragePercentage .lossAscertainmentExpense = false := rfl
example : article2617SuccessiveLossIndemnity 30 100 false = 130 := rfl
example : article2617SuccessiveLossIndemnity 30 100 true = 100 := rfl
example : article2618ExpenseRecoverableUnderClause .properlyIncurredUnderClauseForCoveredLoss =
    true := rfl
example : article2618ExpenseRecoverableUnderClause .salvage = false := rfl
example : article2619MitigationDutyMet false = false := rfl
example : article2620SubrogationEffect .totalApportionablePartOfGoods =
    .acquiresInterestInRemainderAndSubrogated := rfl
example : article2620SubrogationEffect (.particularAverage 70) =
    .subrogatedToAmountPaidWithoutInterestInProperty 70 := rfl

end QuebecLaw.Obligations
