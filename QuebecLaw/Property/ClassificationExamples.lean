import QuebecLaw.Property.Classification

open QuebecLaw.Property

example : article898_1AnimalLegalStatus.subject = .animal := rfl
example : article898_1AnimalLegalStatus.propertyRulesApply = true := rfl
example : (PropertyClassification.mk .incorporeal .immovable).kind = .immovable := rfl
example : article900Classification .unseparatedPlantOrMineral = some .immovable := rfl
example : article900MayTreatAsMovable .soilProductSubjectToDisposition = true := rfl
example : article901IntegralPart true false true = false := rfl
example : article902RetainsImmovableCharacter true true false = false := rfl
example : article903AttachedMovableTreatedAsImmovable true true true true true = false := rfl
example : article903AttachedMovableTreatedAsImmovable true true true true false = true := rfl
example : article904ClassifiedAsImmovable .actionToObtainPossession = true := rfl
example : article905MovableByTransportability true = true := rfl
example : article906DeemedCorporealMovable true false = false := rfl
example : article907Classification none = .movable := rfl
example : article907Classification (some .immovable) = .immovable := rfl
example : article909Capital .rightTendingToIncreaseCapital = true := rfl
example : article909Capital .proceedsWithoutAlienatingIntellectualOrIndustrialRight = false := rfl
example : article910FruitsOrRevenues false true false = true := rfl
example : article910ClassifyYield .animalIncreaseOrProduce = .fruits := rfl
example : article910ClassifyYield (.dividend false) = .revenues := rfl
example : article910ClassifyYield (.dividend true) = .capital := rfl
