import QuebecLaw.ConstructionLabour.ConstructionTrainingStewardsAndBenefits

namespace QuebecLaw.ConstructionLabour

example : section84InterferenceFine .hinders true = some (2500, 25000) := rfl
example : section85AssociationRestrictionSatisfied false true = false := rfl
example : section85_0_1EligibleForAuthorization true true = false := rfl
example : section85_1ObjectiveExpressed true .promotesEmployment = true := rfl
example : section85_1ObjectiveExpressed false .promotesEmployment = false := rfl
example : section85_4_1AnnualStatementComplies 3 true true = false := by decide
example : section85_5GeneralCredentialRequirementMet (.occupation true) true = true := rfl
example : section85_6TradeCredentialRequirementMet (.apprentice true false true) true = false :=
  rfl
example : section85_7DocumentContentsComply ⟨true, false, false, true, true, false, false⟩ =
    true := rfl
example : section85_7DocumentContentsComply ⟨true, false, false, true, true, true, false⟩ =
    false := rfl
example : section86StewardsAllowed 6 = 0 := by decide
example : section86StewardsAllowed 56 = 1 := by decide
example : section86StewardsAllowed 57 = 2 := by decide
example : section86ElectionComplies true true 10 5 = false := by decide
example : section86LayoffIndemnityHours 6 3 0 = 12 := by decide
example : section86LayoffIndemnityHours 6 2 3 = 4 := by decide
example : section86LayoffIndemnityHours 5 0 0 = 0 := by decide
example : section87StewardClauseDeemedUnwritten true true = false := rfl
example : section88EmployeeRefusalProhibited true false false = false := rfl
example : section89CollectiveAgreementClauseDeemedUnwritten true true = false := rfl
example : section91OfficeVacant true true = true := rfl
example : section92CommissionContinuesManagingPlan true true = true := rfl

end QuebecLaw.ConstructionLabour
