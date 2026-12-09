import QuebecLaw.Obligations.MarineInsurancePolicy

namespace QuebecLaw.Obligations

example : MarinePolicyParticulars.article2527RequirementsMet
    ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : MarinePolicyParticulars.article2527RequirementsMet
    ⟨true, true, true, true, true, false, true, true⟩ = false := rfl
example : MarinePolicyAssignmentForm.article2528Permitted .endorsement = true := rfl
example : MarinePolicyAssignmentForm.article2528Permitted .other = false := rfl
example : article2529LaterAssignmentBarred true false = true := rfl
example : article2529LaterAssignmentBarred true true = false := rfl
example : MarineInsuredPropertyTransmission.article2530AssignsInsurance .bySuccessionToHeir =
    true := rfl
example : MarineInsuredPropertyTransmission.article2530AssignsInsurance .otherAlienation =
    false := rfl
example : article2531AssigneeMayProceedDirectly true = true := rfl
example : article2531InsurerMayRaiseDefence true false = false := rfl
example : article2532ContractAdmissible false = false := rfl
example : article2532MemorandumAdmissible false true = false := rfl
example : article2532MemorandumAdmissible true true = true := rfl
example : article2533ThirdPersonMayRatify true true = true := rfl
example : article2533ThirdPersonMayRatify true false = false := rfl
example : article2534IssuanceNotRequiredForNonpayment false false = true := rfl
example : article2534IssuanceNotRequiredForNonpayment false true = false := rfl
example : article2535ReasonablePremiumPayable .initialPremiumToBeArranged false = true := rfl
example : article2535ReasonablePremiumPayable (.additionalPremiumToBeArranged false) false =
    false := rfl
example : article2535ReasonablePremiumPayable (.additionalPremiumToBeArranged true) false =
    true := rfl
example : article2536PremiumDebtor true = .broker := rfl
example : article2536PremiumDebtor false = .insured := rfl
example : article2537InsurerOwesAmountToInsured true = true := rfl

end QuebecLaw.Obligations
