import QuebecLaw.Obligations.VoyageCharters

namespace QuebecLaw.Obligations

example : (Article2021VoyageCharterFacts.mk true true true true).isVoyageCharter = true := rfl
example : (Article2021VoyageCharterFacts.mk true true true false).isVoyageCharter = false := rfl
example : (Article2021ContractParticulars.mk true true true).complies = true := rfl
example : (Article2021ContractParticulars.mk true true false).complies = false := rfl

example : (Article2022LessorConduct.mk true true true true true).complies = true := rfl
example : (Article2022LessorConduct.mk true true true false true).complies = false := rfl
example : (Article2022LessorConduct.mk true true true true false).complies = false := rfl

example : article2023LessorLiable true false = true := rfl
example : article2023LessorLiable true true = false := rfl
example : article2023LessorLiable false false = false := rfl
example : article2023LossWithinStipulatedLimit 100 (some 80) = 80 := rfl
example : article2023LossWithinStipulatedLimit 100 none = 100 := rfl

example : article2024CargoLoadingComplies true true = true := rfl
example : article2024CargoLoadingComplies true false = false := rfl
example : article2024FailureToLoadExcusesStipulatedFreight = false := rfl
example : article2024ResiliationIndemnity true 100 80 = some 80 := rfl
example : article2024ResiliationIndemnity true 60 80 = some 60 := rfl
example : article2024ResiliationIndemnity false 100 80 = none := rfl

example : article2025OperationTimeSource true = .contract := rfl
example : article2025OperationTimeSource false = .reasonableTimeOrPortCustom := rfl
example : article2025MustCountOperationsSeparately true = true := rfl
example : article2026OperationTimeStartsAt true (some 42) = some 42 := rfl
example : article2026OperationTimeStartsAt false (some 42) = none := rfl
example : article2026OperationTimeStartsAt (Time := Nat) true none = none := rfl

example : article2027DemurrageDuration 10 14 false = 4 := rfl
example : article2027DemurrageDuration 10 14 true = 0 := rfl
example : article2027DemurrageDuration 10 8 false = 0 := rfl
example : article2027DemurrageRate (some 3) (some 7) 9 = 3 := rfl
example : article2027DemurrageRate none (some 7) 9 = 7 := rfl
example : article2027DemurrageRate none none 9 = 9 := rfl

example : article2028FreightConsequence .inProgress = .notYetDueUnderOrdinaryRule := rfl
example : article2028FreightConsequence .completed = .ordinaryFreightDue := rfl
example : article2028FreightConsequence (.completionImpossible true) =
    .noneDueUnderImpossibilityRule := rfl
example : article2028FreightConsequence (.completionImpossible false) =
    .dueProportionatelyToDistanceTravelled := rfl

example : article2029SuperiorForceEffect .voyageImpossibleBeforeCommencement =
    .resolvedByLawWithoutDamagesToEitherParty := rfl
example : article2029SuperiorForceEffect .temporarilyPreventsSailingOrContinuingVoyage =
    .continuesWithoutFreightReductionOrDelayDamages := rfl

end QuebecLaw.Obligations
