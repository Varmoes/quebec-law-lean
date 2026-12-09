import QuebecLaw.Obligations.LiabilityInsurance

namespace QuebecLaw.Obligations

example : article2498CivilLiabilityMayBeInsured .contractual = true := rfl
example : article2498CivilLiabilityMayBeInsured .extracontractual = true := rfl

example : (Article2499LiabilityPolicyParticulars.mk true true true true true true).complies =
    true := rfl
example : (Article2499LiabilityPolicyParticulars.mk true true true false true true).complies =
    false := rfl
example : (Article2499LiabilityPolicyParticulars.mk true true true true true false).complies =
    false := rfl

example : article2500ProceedsExclusivelyForInjuredThirdPersons false = true := rfl
example : article2500ProceedsExclusivelyForInjuredThirdPersons true = false := rfl
example : article2501AvailableDirectActionTargets true = [.insured, .insurer, .both] := rfl
example : article2501AvailableDirectActionTargets false = [] := rfl
example : article2501TargetSelectionWaivesOtherRecourses .insurer = false := rfl

example : Article2502DefenceGround.availableAgainstInsuredAtTimeOfLoss.effect =
    ⟨true, false⟩ := rfl
example : Article2502DefenceGround.pertainingToFactsAfterLoss.effect = ⟨false, true⟩ := rfl
example : Article2502DefenceGround.other.effect = ⟨false, false⟩ := rfl

example : Article2503DepartureFacts.authorized (rule := .exclusiveProceeds) ⟨true, true, true, true⟩ =
    true := rfl
example : Article2503DepartureFacts.authorized (rule := .insurerAssumesDefence) ⟨false, true, true, true⟩ =
    false := rfl
example : Article2503DepartureFacts.authorized (rule := .insurerAssumesDefence) ⟨true, false, true, true⟩ =
    false := rfl
example : Article2503DepartureFacts.authorized (rule := .insurerAssumesDefence) ⟨true, true, false, true⟩ =
    false := rfl
example : Article2503DepartureFacts.authorized (rule := .supplementaryCostsExpensesAndInterest)
    ⟨true, true, true, false⟩ = false := rfl

example : article2503InsurerMustAssumeDefence true true false = true := rfl
example : article2503InsurerMustAssumeDefence true true true = false := rfl
example : article2503InsurerMustAssumeDefence true false false = false := rfl
example : article2503InsurerMustAssumeDefence false true false = false := rfl
example : article2503InsurerBearsSupplementaryCostsExpensesAndInterest false = true := rfl
example : article2503InsurerBearsSupplementaryCostsExpensesAndInterest true = false := rfl
example : article2504SettlementBarredAgainstInsurer false = true := rfl
example : article2504SettlementBarredAgainstInsurer true = false := rfl

end QuebecLaw.Obligations
