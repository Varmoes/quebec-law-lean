import QuebecLaw.Obligations.UnjustEnrichmentAndConditions

namespace QuebecLaw.Obligations

example : (Article1493EnrichmentFacts.mk true 90 120 false).indemnity = 90 := rfl
example : (Article1493EnrichmentFacts.mk true 120 90 false).indemnity = 90 := rfl
example : (Article1493EnrichmentFacts.mk false 90 120 false).indemnity = 0 := rfl
example : (Article1493EnrichmentFacts.mk true 90 120 true).indemnity = 0 := rfl

example : article1494Justified (some .actAtImpoverishedPartysRiskAndPeril) = true := rfl
example : article1494Justified (some .performanceOfObligation) = true := rfl
example : article1494Justified none = false := rfl

example : article1495PersistenceRequirementMet true = true := rfl
example : article1495PersistenceRequirementMet false = false := rfl
example : article1495MayUseEnrichmentValuationDate .demand false = true := rfl
example : article1495MayUseEnrichmentValuationDate .whenEnrichedPartyBenefited false =
    false := rfl
example : article1495MayUseEnrichmentValuationDate .whenEnrichedPartyBenefited true = true := rfl

example : (Article1496ThirdPartyFacts.mk true false true).mayBringActionAgainstBeneficiary =
    true := rfl
example : (Article1496ThirdPartyFacts.mk true true true).mayBringActionAgainstBeneficiary =
    false := rfl
example : (Article1496ThirdPartyFacts.mk true false false).mayBringActionAgainstBeneficiary =
    false := rfl
example : (Article1496ThirdPartyFacts.mk false false true).mayBringActionAgainstBeneficiary =
    false := rfl

example : article1497ConditionalMode true true .suspendsBirth = some .suspendsBirth := rfl
example : article1497ConditionalMode true true .qualifiesExtinction =
    some .qualifiesExtinction := rfl
example : article1497ConditionalMode true false .suspendsBirth = none := rfl
example : article1497ConditionalMode false true .suspendsBirth = none := rfl
example : article1498ExcludesConditionalCharacter true true = true := rfl
example : article1498ExcludesConditionalCharacter true false = false := rfl
example : article1498ExcludesConditionalCharacter false true = false := rfl

example : (Article1499ConditionFacts.mk false false false).conditionAndDependentObligationNull =
    true := rfl
example : (Article1499ConditionFacts.mk true true false).conditionAndDependentObligationNull =
    true := rfl
example : (Article1499ConditionFacts.mk true false true).conditionAndDependentObligationNull =
    true := rfl
example : (Article1499ConditionFacts.mk true false false).conditionAndDependentObligationNull =
    false := rfl

example : article1500BirthDependentObligationNull true false = true := rfl
example : article1500BirthDependentObligationNull true true = false := rfl
example : article1500BirthDependentObligationNull false false = false := rfl
example : article1501NoDeadlineProgress .notYetFulfilled = .pending := rfl
example : article1501NoDeadlineProgress .fulfilled = .fulfilled := rfl
example : article1501NoDeadlineProgress .certainItWillNotBeFulfilled = .failed := rfl

example : article1502NonOccurrenceProgress (.fixedTime false) .hasNotOccurredInRelevantPeriod = .pending := rfl
example : article1502NonOccurrenceProgress (.fixedTime true) .hasNotOccurredInRelevantPeriod = .fulfilled := rfl
example : article1502NonOccurrenceProgress (.fixedTime false) .certainNotToOccurInRelevantPeriod =
    .fulfilled := rfl
example : article1502NonOccurrenceProgress (.fixedTime true) .occurredInRelevantPeriod =
    .failed := rfl
example : article1502NonOccurrenceProgress .noFixedTime .hasNotOccurredInRelevantPeriod = .pending := rfl
example : article1502NonOccurrenceProgress .noFixedTime .certainNotToOccurInRelevantPeriod =
    .fulfilled := rfl

example : (Article1493EnrichmentFacts.mk true 120 100 false).indemnityAfterArticle1495
    false true .whenEnrichedPartyBenefited = none := rfl

example : (Article1493EnrichmentFacts.mk true 120 100 false).indemnityAfterArticle1495
    true true .whenEnrichedPartyBenefited = some 100 := rfl

example : (Article1493EnrichmentFacts.mk true 120 100 false).indemnityAfterArticle1495
    true false .whenEnrichedPartyBenefited = none := rfl

end QuebecLaw.Obligations
