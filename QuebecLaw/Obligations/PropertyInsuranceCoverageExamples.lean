import QuebecLaw.Obligations.PropertyInsuranceCoverage

namespace QuebecLaw.Obligations

example : (Article2480PolicyFacts.mk true true true true true).checkParticulars = true := rfl
example : (Article2480PolicyFacts.mk true true false true true).checkParticulars = false := rfl

example : article2481InsurableInterestAtLoss true true = true := rfl
example : article2481InsurableInterestAtLoss true false = false := rfl
example : Article2482PropertyKind.future.eligibilityExpresslyRecognized = true := rfl
example : Article2482PropertyKind.incorporeal.eligibilityExpresslyRecognized = true := rfl

example : article2483ClauseEffect .policyholder = .insuranceForPolicyholderBenefit := rfl
example : article2483ClauseEffect .potentialOtherBeneficiary = .stipulationForAnother := rfl
example : Article2483BeneficiaryClass.knownOtherBeneficiary.owesPremium = false := by decide
example : Article2483BeneficiaryClass.policyholder.owesPremium = true := by decide
example : article2483DefenseOpposableToBeneficiary true = true := rfl

example : article2484PropertyInsuranceNullForLackOfInterest true = false := rfl
example : article2484PropertyInsuranceNullForLackOfInterest false = true := rfl

example : article2485CoverageEffect .immediateConsequenceOfFireOrCombustion false =
    .insurerMustRepairImmediateFireDamage := rfl
example : article2485CoverageEffect .removalDamageAsImmediateFireConsequence true =
    .noCoverageEstablishedUnderArticle2485 := rfl
example : article2485CoverageEffect .damageFromMeansToExtinguishFire false =
    .insurerMustRepairImmediateFireDamage := rfl
example : article2485CoverageEffect (.disappearanceOfInsuredThingDuringFire false) false =
    .insurerCoversDisappearance := rfl
example : article2485CoverageEffect (.disappearanceOfInsuredThingDuringFire true) false =
    .noCoverageEstablishedUnderArticle2485 := rfl
example : article2485CoverageEffect .solelyHeatWithoutFireOrCommencement false =
    .noCoverageEstablishedUnderArticle2485 := rfl
example : article2485CoverageEffect .lightning false = .insurerMustRepairEvenAbsentFire := rfl
example : article2485CoverageEffect .fuelExplosion false = .insurerMustRepairEvenAbsentFire := rfl

example : article2486ExcludedUnderFireRule true .earthquake = true := by decide
example : article2486ExcludedUnderFireRule false .earthquake = false := rfl
example : article2486ExcludedUnderFireRule true .other = false := by decide

example : article2487InsurerMustRepairRescueDamage true true = true := rfl
example : article2487InsurerMustRepairRescueDamage false true = false := rfl

example : article2488CoveredByGeneralDescription true true true = true := rfl
example : article2488CoveredByGeneralDescription true true false = false := rfl

example : article2489ClassCoverage true .none = some .coveredUnderGeneralDescription := rfl
example : article2489ClassCoverage true .expresslyExcluded = some .notCovered := rfl
example : article2489ClassCoverage true (.insuredOnlyForLimitedAmount 100000) =
    some (.coveredUpToAmount 100000) := rfl
example : article2489ClassCoverage false .none = none := rfl

end QuebecLaw.Obligations
