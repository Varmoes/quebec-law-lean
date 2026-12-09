import QuebecLaw.Obligations.CreditorsCommonPledge

namespace QuebecLaw.Obligations

example : article2644CommonPledgeBaseline true = true := rfl
example : article2644CommonPledgeBaseline false = false := rfl

example : Article2645PropertyFacts.availableForPerformance
    ⟨true, true, false, false, .noLimitingAgreement⟩ = true := rfl
example : Article2645PropertyFacts.availableForPerformance
    ⟨true, true, true, false, .noLimitingAgreement⟩ = false := rfl
example : Article2645PropertyFacts.availableForPerformance
    ⟨true, true, false, true, .noLimitingAgreement⟩ = false := rfl
example : Article2645PropertyFacts.availableForPerformance
    ⟨true, true, false, false, .limitedToDesignatedProperty false⟩ = false := rfl
example : Article2645PropertyFacts.availableForPerformance
    ⟨true, true, false, false, .limitedToDesignatedProperty true⟩ = true := rfl

example : article2646MaySeekJudicialSeizureAndSale true false = false := rfl
example : article2646MaySeekJudicialSeizureAndSale true true = true := rfl
example : article2646ProportionalDistribution true false 300 40 [20, 140] =
    some ⟨8000, 200⟩ := by decide
example : article2646ProportionalDistribution true false 100 40 [20, 140] =
    some ⟨4000, 200⟩ := by decide
example : article2646ProportionalDistribution true true 100 40 [20, 140] = none := by decide
example : article2646ProportionalDistribution true false 100 0 [0] = none := by decide

example : Article2647PreferenceBasis.priorClaim.isLegalCauseOfPreference = true := rfl
example : Article2647PreferenceBasis.hypothec.isLegalCauseOfPreference = true := rfl
example : Article2647PreferenceBasis.other.isLegalCauseOfPreference = false := rfl

example : article2648BarsSeizure .exemptUnderCode true = true := rfl
example : article2648BarsSeizure .validlyExcludedFromSeizureUnderCode true = true := rfl
example : article2648BarsSeizure .validlyExcludedFromSeizureUnderCode false = false := rfl
example : article2648BarsSeizure .none true = false := rfl

private def qualifyingPublishedStipulation : Article2649StipulationFacts :=
  ⟨true, true, true, true⟩

example : qualifyingPublishedStipulation.conditionsForEffectMet = true := rfl
example : qualifyingPublishedStipulation.blocksSeizure true false = true := rfl
example : qualifyingPublishedStipulation.blocksSeizure true true = false := rfl
example : Article2649StipulationFacts.opposableToThirdPersons
    { qualifyingPublishedStipulation with publishedInAppropriateRegister := false } = false := rfl
example : Article2649StipulationFacts.blocksSeizure
    { qualifyingPublishedStipulation with publishedInAppropriateRegister := false } false false =
    true := rfl
example : Article2649StipulationFacts.opposableToThirdPersons
    { qualifyingPublishedStipulation with temporary := false } = false := rfl

end QuebecLaw.Obligations
