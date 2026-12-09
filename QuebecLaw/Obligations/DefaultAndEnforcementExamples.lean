import QuebecLaw.Obligations.DefaultAndEnforcement

namespace QuebecLaw.Obligations

example : article1593RetentionOpposableToAnyone true = true := rfl
example : article1593MayRevendicate true true true = true := rfl
example : article1593MayRevendicate true true false = false := rfl

example : Article1594DefaultSource.establishesDefault (.contractualLapse true true) = true := rfl
example : Article1594DefaultSource.establishesDefault (.contractualLapse true false) = false := rfl
example : Article1594DefaultSource.establishesDefault (.contractualLapse false true) = false := rfl
example : Article1594DefaultSource.qualifyingJudicialApplication.establishesDefault = true := rfl

example : article1595ExtrajudicialDemandEffect false true = .writingRequired := rfl
example : article1595ExtrajudicialDemandEffect true true = .sufficientTimeAllowedByDemand := rfl
example : article1595ExtrajudicialDemandEffect true false =
    .debtorMayPerformWithinReasonableTimeFromDemand := rfl

example : article1596ReasonableTimeToPerform true = false := rfl
example : article1596CreditorBearsApplicationCosts false true = true := rfl
example : article1596CreditorBearsApplicationCosts false false = false := rfl

example : article1598EstablishesDefault (some .violatedObligationNotToDo) = true := rfl
example : article1598EstablishesDefault (some .repeatedlyRefusedOrNeglectedSuccessivePerformance) =
    true := rfl
example : article1598EstablishesDefault none = false := rfl

example : Article1599DemandFacts.effectiveTowardOtherDebtors ⟨true, true, false⟩ = true := rfl
example : Article1599DemandFacts.effectiveForOtherCreditors ⟨true, false, true⟩ = true := rfl
example : Article1599DemandFacts.effectiveForOtherCreditors ⟨false, false, true⟩ = false := rfl

example : article1600LiableForDelayInjury true true true = true := rfl
example : article1600LiableForDelayInjury true false true = false := rfl
example : article1600LiableForSuperiorForceLoss true true true false = true := rfl
example : article1600LiableForSuperiorForceLoss true true true true = false := rfl

example : article1601MayDemandSpecificPerformance true = true := rfl
example : article1601MayDemandSpecificPerformance false = false := rfl

example : article1602MayArrangePerformanceAtDebtorsExpense .qualifyingExtrajudicialDemand
    false = false := rfl
example : article1602MayArrangePerformanceAtDebtorsExpense .qualifyingJudicialApplication
    true = true := rfl
example : article1602MayArrangePerformanceAtDebtorsExpense .operationOfLaw false = true := rfl
example : article1602MayArrangePerformanceAtDebtorsExpense (.contractualLapse true true)
    false = true := rfl
example : article1602MayArrangePerformanceAtDebtorsExpense (.contractualLapse true false)
    true = false := rfl

example : article1603AuthorizedRemovalAtDebtorsExpense true true = true := rfl
example : article1603AuthorizedRemovalAtDebtorsExpense true false = false := rfl

example : Article1603_1NotarialEnforcementFacts.qualifies ⟨true, true, false⟩ = true := rfl
example : Article1603_1NotarialEnforcementFacts.qualifies ⟨true, false, false⟩ = false := rfl
example : Article1603_1NotarialEnforcementFacts.qualifies ⟨true, true, true⟩ = false := rfl

example : Article1604ContractualDefaultFacts.remedy ⟨false, false, false, false, false, true⟩ =
    .unresolvedUnderArticle1604 := rfl
example : Article1604ContractualDefaultFacts.remedy ⟨true, true, true, true, true, true⟩ =
    .unresolvedUnderArticle1604 := rfl
example : Article1604ContractualDefaultFacts.remedy ⟨true, false, false, false, false, false⟩ =
    .resolution := rfl
example : Article1604ContractualDefaultFacts.remedy ⟨true, false, true, true, true, false⟩ =
    .resiliation := rfl
example : Article1604ContractualDefaultFacts.remedy ⟨true, false, true, true, false, true⟩ =
    .proportionalReduction := rfl
example : Article1604ContractualDefaultFacts.remedy ⟨true, false, false, true, false, false⟩ =
    .damagesOnly := rfl

end QuebecLaw.Obligations
