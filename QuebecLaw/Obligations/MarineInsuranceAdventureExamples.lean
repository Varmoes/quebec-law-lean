import QuebecLaw.Obligations.MarineInsuranceAdventure

namespace QuebecLaw.Obligations

example : Article2505MarineInsuranceRisk.incidentalLandRisk.mayCover = true := by decide
example : Article2505MarineInsuranceRisk.shipConstructionRepairOrLaunch.mayCover = true :=
  by decide
example : Article2505MarineInsuranceRisk.other.mayCover = false := by decide

example : (Article2506MarineAdventureFacts.mk true false false).meetsListedCase = true := rfl
example : (Article2506MarineAdventureFacts.mk false true false).meetsListedCase = true := rfl
example : (Article2506MarineAdventureFacts.mk false false true).meetsListedCase = true := rfl
example : (Article2506MarineAdventureFacts.mk false false false).meetsListedCase = false := rfl
example : Article2507MaritimePeril.governmentCaptureRestraintSeizureOrDetainment.qualifies =
    true := by decide

example : Article2508ShipItem.hull.coveredByShipInsurance = true := rfl
example : (Article2508ShipItem.bunkersOrEngineStores false).coveredByShipInsurance =
    false := rfl
example : (Article2508ShipItem.bunkersOrEngineStores true).coveredByShipInsurance =
    true := rfl
example : (Article2508ShipItem.ordinaryFittingForSpecialTrade false).coveredByShipInsurance =
    false := rfl
example : Article2509FreightInterest.passageMoney.coveredByFreightInsurance = false := rfl
example : Article2509FreightInterest.freightPayableByThirdPerson.coveredByFreightInsurance =
    true := rfl
example : article2510MovablesInsuranceCovers true true = false := rfl
example : article2510MovablesInsuranceCovers true false = true := rfl

example : article2511InterestRequirementMet .existedAtLoss false false = true := rfl
example : article2511InterestRequirementMet .acquiredOnlyAfterLoss false false = false := rfl
example : article2511InterestRequirementMet .acquiredOnlyAfterLoss true false = true := rfl
example : article2511InterestRequirementMet .acquiredOnlyAfterLoss true true = false := rfl
example : article2511InterestRequirementMet .notEstablished true false = false := rfl

example : (Article2512WageringFacts.mk false false false false false false).absolutelyNull =
    true := rfl
example : (Article2512WageringFacts.mk false true false false false false).absolutelyNull =
    false := rfl
example : (Article2512WageringFacts.mk true true true false false false).absolutelyNull =
    true := rfl
example : (Article2512WageringFacts.mk true true false true false false).absolutelyNull =
    true := rfl
example : (Article2512WageringFacts.mk true true false false true true).absolutelyNull =
    true := rfl
example : (Article2512WageringFacts.mk true true false false true false).absolutelyNull =
    false := rfl

example : Article2513Connection.benefitFromSafetyOrDueArrival.establishesInsurableInterest =
    true := by decide
example : Article2513Connection.none.establishesInsurableInterest = false := by decide
example : Article2514InsurableInterestKind.contingent.mayBeInsured = true := rfl
example : Article2514InsurableInterestKind.partialInterest.mayBeInsured = true := rfl

end QuebecLaw.Obligations
