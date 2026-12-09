import QuebecLaw.Obligations.MarineInsuranceValuation

namespace QuebecLaw.Obligations

example : article2515ListedInterestRecognized (.freightAdvancer true) = false := rfl
example : article2515HypothecaryCreditorInterestLimit 25 = 25 := rfl
example : article2516MayInsureForThirdPerson true false = false := rfl
example : article2517OwnerInterest 31 = 31 := rfl
example : article2518InsurableValue 100 5 = 105 := rfl
example : article2519ValueAtRisk (.ship 100 7 13) = 120 := rfl
example : article2518InsurableValue (article2519ValueAtRisk (.goods 100 20)) 5 = 125 := rfl
example : article2520SubscriberContracts [1, 2] "insured" =
    [⟨1, "insured"⟩, ⟨2, "insured"⟩] := rfl
example : MarineInsuranceTerm.voyageAndTimeInOnePolicy ≠ .time := by decide
example : article2522VoyageCoverage false .atDeparture = false := rfl
example : article2522VoyageCoverage true .atDeparture = true := rfl
example : article2522TimeCoverage true = true := rfl
example : article2523AgreedValueConclusive false .partialLossValue = true := rfl
example : article2523AgreedValueConclusive false .determineWhetherConstructiveTotalLossOccurred =
    false := rfl
example : article2524TreatAsUnvalued false true false = true := rfl
example : article2524TreatAsUnvalued false true true = false := rfl
example : article2524UnvaluedAmountWithinCoverage 120 100 = 100 := rfl
example : article2525MeetsFloatingDefinition true false = false := rfl
example : MarineGoodsDeclarationFacts.article2526MeetsModeledRequirements
    ⟨true, true, false, true, true, false⟩ = false := rfl
example : MarineGoodsDeclarationFacts.article2526MeetsModeledRequirements
    ⟨true, true, true, true, true, false⟩ = true := rfl
example : article2526MayRectify true true = true := rfl

end QuebecLaw.Obligations
