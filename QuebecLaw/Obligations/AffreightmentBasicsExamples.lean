import QuebecLaw.Obligations.AffreightmentBasics

namespace QuebecLaw.Obligations

example : (Article2001AffreightmentFacts.mk true true true).isAffreightment = true := rfl
example : (Article2001AffreightmentFacts.mk true false true).isAffreightment = false := rfl
example : (Article2001CharterpartyFacts.mk true true true).checkContents = true := rfl
example : (Article2001CharterpartyFacts.mk true true false).checkContents = false := rfl

private def conclusion : AffreightmentConclusion Nat Nat := ⟨2, 5⟩

example : article2002FreightDue (some 9) conclusion (fun place time => place + time) = 9 := rfl
example : article2002FreightDue none conclusion (fun place time => place + time) = 7 := rfl
example : article2003MayRetainCargo true false = true := rfl
example : article2003MayRetainCargo true true = false := rfl
example : article2003MayRetainCargo false false = false := rfl
example : article2003AmountSecured 100 12 3 = 115 := rfl
example : article2004GeneralAverageRules conclusion (fun place time => (place, time)) =
    (2, 5) := rfl

example : Article2005ChartererUse.permitted (.subcharter true) = true := rfl
example : Article2005ChartererUse.permitted (.subcharter false) = false := rfl
example : Article2005ChartererUse.permitted .carriageUnderBillsOfLading = true := rfl
example : Article2005ChartererUse.chartererRemainsLiable (.subcharter true) = true := rfl
example : Article2005ChartererUse.chartererRemainsLiable .carriageUnderBillsOfLading = true := rfl
example : article2005DirectFreightClaim 120 80 = 80 := rfl
example : article2005DirectFreightClaim 60 80 = 60 := rfl
example : article2005SubcharterCreatesOtherDirectRelationship = false := rfl

example : article2006IsPrescriptionTrigger .bareboat .expiryOfContractTerm = true := rfl
example : article2006IsPrescriptionTrigger .time .permanentInterruptionOfPerformance =
    true := rfl
example : article2006IsPrescriptionTrigger .voyage .completionOfDischarge = true := rfl
example : article2006IsPrescriptionTrigger .voyage .eventEndingVoyage = true := rfl
example : article2006IsPrescriptionTrigger .voyage .expiryOfContractTerm = false := rfl
example : article2006IsPrescriptionTrigger .bareboat .completionOfDischarge = false := rfl

example : Article2007BareboatFacts.isBareboatCharter
    ⟨true, true, .unmannedAndUnequipped, true, true⟩ = true := rfl
example : Article2007BareboatFacts.isBareboatCharter
    ⟨true, true, .incompletelyMannedAndEquipped, true, true⟩ = true := rfl
example : Article2007BareboatFacts.isBareboatCharter
    ⟨true, true, .incompletelyMannedAndEquipped, false, true⟩ = false := rfl
example : (Article2007BareboatFacts.mk true true .other true true).isBareboatCharter =
    false := rfl

example : (Article2008DeliveryFacts.mk true true true true).complies = true := rfl
example : (Article2008DeliveryFacts.mk false true true true).complies = false := rfl
example : (Article2008DeliveryFacts.mk true true true false).complies = false := rfl
example : article2009BareboatUsePermitted true false = true := rfl
example : article2009BareboatUsePermitted true true = false := rfl
example : article2009BareboatUsePermitted false false = false := rfl

example : article2010ChartererMayUseShipsStoresAndEquipment = true := rfl
example : (Article2010ChartererFacts.mk true true true true).complies = true := rfl
example : (Article2010ChartererFacts.mk true true true false).complies = false := rfl

end QuebecLaw.Obligations
