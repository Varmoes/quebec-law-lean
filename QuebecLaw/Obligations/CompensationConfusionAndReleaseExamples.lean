import QuebecLaw.Obligations.CompensationConfusionAndRelease

namespace QuebecLaw.Obligations

private def eligibleDebtA : Article1572Debt Nat := ⟨1, true, 1, 3⟩
private def eligibleDebtB : Article1572Debt Nat := ⟨2, true, 2, 5⟩

example : article1677DefaultPriorityDebts [eligibleDebtA] = none := rfl
example : article1677DefaultPriorityDebts [eligibleDebtA, eligibleDebtB] = some [2] := rfl
example : article1678CompensationWithinShare 120 80 = 80 := rfl
example : article1678CompensationWithinShare 60 80 = 60 := rfl

example : Article1679SuretyCompensationDirection.permitted
    .suretyInvokesCreditorsDebtToPrincipalDebtor = true := rfl
example : Article1679SuretyCompensationDirection.permitted
    .principalDebtorInvokesCreditorsDebtToSurety = false := rfl

example : (Article1680ClaimTransferStatus.unconditionalAcquiescence true).barsCompensation =
    true := rfl
example : (Article1680ClaimTransferStatus.unconditionalAcquiescence false).barsCompensation =
    false := rfl
example : (Article1680ClaimTransferStatus.noAcquiescenceButOpposable true).barsCompensation =
    true := rfl
example : (Article1680ClaimTransferStatus.noAcquiescenceButOpposable false).barsCompensation =
    false := rfl

example : article1681BarsEffectOrRenunciation true = true := rfl
example : article1681BarsEffectOrRenunciation false = false := rfl
example : article1682BarsPriorityOrHypothec true true true = true := rfl
example : article1682BarsPriorityOrHypothec false true true = false := rfl
example : article1682BarsPriorityOrHypothec true false true = false := rfl
example : article1682BarsPriorityOrHypothec true true false = false := rfl

example : article1683ObligationExtinguishedByConfusion true = true := rfl
example : article1683EffectsOfConfusionCease true true = true := rfl
example : article1683EffectsOfConfusionCease true false = false := rfl
example : article1683EffectsOfConfusionCease false true = false := rfl

example : article1684ConfusionEffect .creditorAndDebtor =
    .principalExtinguishedAndAvailsSureties := rfl
example : article1684ConfusionEffect .suretyAndCreditor = .principalSurvivesConfusion := rfl
example : article1684ConfusionEffect .suretyAndPrincipalDebtor = .principalSurvivesConfusion := rfl
example : article1685AmountExtinguished 120 40 = 40 := rfl
example : article1685AmountExtinguished 30 40 = 30 := rfl

example : article1686HypothecExtinguishedByConfusion true = true := rfl
example : article1686HypothecRevives true true false = true := rfl
example : article1686HypothecRevives false true false = false := rfl
example : article1686HypothecRevives true true true = false := rfl

example : article1687ReleaseScope true false = some .complete := rfl
example : article1687ReleaseScope true true = some .partialRelease := rfl
example : article1687ReleaseScope false true = none := rfl
example : article1688ClassifyRelease (some .express) .onerous = some ⟨.express, .onerous⟩ := rfl
example : article1688ClassifyRelease (some .tacit) .gratuitous = some ⟨.tacit, .gratuitous⟩ := rfl
example : article1688ClassifyRelease none .gratuitous = none := rfl

end QuebecLaw.Obligations
