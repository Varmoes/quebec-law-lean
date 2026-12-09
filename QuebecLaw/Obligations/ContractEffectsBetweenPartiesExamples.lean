import QuebecLaw.Obligations.ContractEffectsBetweenParties

namespace QuebecLaw.Obligations

example : ContractEffectKind.createObligation.mayResultUnderArticle1433 false = true := rfl
example : ContractEffectKind.extinguishObligation.mayResultUnderArticle1433 false = false := rfl
example : ContractEffectKind.transferRealRight.mayResultUnderArticle1433 true = true := rfl

example : Article1434BindingTermFacts.bindsParties ⟨true, true, false, false, false, false⟩ =
    true := rfl
example : Article1434BindingTermFacts.bindsParties ⟨true, false, true, false, true, false⟩ =
    true := rfl
example : Article1434BindingTermFacts.bindsParties ⟨true, false, true, false, false, false⟩ =
    false := rfl
example : Article1434BindingTermFacts.bindsParties ⟨false, true, true, true, true, true⟩ =
    false := rfl

example : Article1435ExternalClauseFacts.effect ⟨false, false, false, false⟩ =
    .noIncorporationByReference := rfl
example : Article1435ExternalClauseFacts.effect ⟨true, false, false, false⟩ =
    .bindingUnderArticle1435 := rfl
example : Article1435ExternalClauseFacts.effect ⟨true, true, false, false⟩ =
    .nullUnderArticle1435 := rfl
example : Article1435ExternalClauseFacts.effect ⟨true, true, true, false⟩ =
    .bindingUnderArticle1435 := rfl
example : Article1435ExternalClauseFacts.effect ⟨true, true, false, true⟩ =
    .bindingUnderArticle1435 := rfl

example : Article1436ClauseFacts.isNull ⟨true, true, false, true, false⟩ = true := rfl
example : Article1436ClauseFacts.isNull ⟨true, false, true, true, false⟩ = true := rfl
example : Article1436ClauseFacts.isNull ⟨true, false, true, false, false⟩ = false := rfl
example : Article1436ClauseFacts.isNull ⟨true, true, false, true, true⟩ = false := rfl
example : Article1436ClauseFacts.isNull ⟨false, true, false, true, false⟩ = false := rfl

example : Article1437ClauseFacts.isAbusive ⟨true, true, true, false⟩ = true := rfl
example : Article1437ClauseFacts.isAbusive ⟨true, false, false, true⟩ = true := rfl
example : Article1437ClauseFacts.isAbusive ⟨true, true, false, false⟩ = false := rfl
example : Article1437ClauseFacts.isAbusive ⟨false, true, true, true⟩ = false := rfl

example : article1438SeverabilityEffect .null false = .seversAffectedClause := rfl
example : article1438SeverabilityEffect .withoutEffect true = .indivisibleWholeException := rfl
example : article1438SeverabilityEffect .deemedUnwritten false = .seversAffectedClause := rfl
example : article1438SeverabilityEffect .other false = .ruleNotTriggered := rfl

example : article1439HasRecognizedBasis true false = true := rfl
example : article1439HasRecognizedBasis false true = true := rfl
example : article1439HasRecognizedBasis false false = false := rfl

example : article1440CanAffect true false = true := rfl
example : article1440CanAffect false false = false := rfl
example : article1440CanAffect false true = true := rfl

end QuebecLaw.Obligations
