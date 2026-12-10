import QuebecLaw.HighwaySafety.EquipmentOrders

namespace QuebecLaw.HighwaySafety.EquipmentOrders

example : approvedBreathScreeners.length = 7 := by decide
example : breathScreenerApproved true "Dräger Alcotest 6000" "Draeger Safety AG & CO. KGaA" =
    true := by decide
example : breathScreenerApproved true "Dräger Alcotest 6000" "CMI inc." = false := by decide
example : priorBreathScreeningOrderReplaced true "C-24.2, r. 3" = true := by decide
example : historicalReferenceIncludesAmendments true true = false := by decide
example : historicalPreDepartureExempt true 20161119 (.combination [4499, 4400] false) =
    true := by decide
example : historicalPreDepartureExempt true 20161119 (.combination [4500, 4400] false) =
    false := by decide
example : historicalPreDepartureExempt true 20161120 .toolVehicle = false := by decide

private def exampleVehicle : AppearanceFeatures :=
  ⟨2, true, false, false, false, false, false, false, 33, 500⟩

example : formerAppearanceOrderProhibitsUse true true 20250125 exampleVehicle none = true := by decide
example : formerAppearanceOrderProhibitsUse true true 20250126 exampleVehicle none = false := by decide
example : formerAppearanceOrderProhibitsUse true true 20250125 exampleVehicle
    (some (.otherCountryCertifiedMotorcycleOrMoped 15)) = false := by decide
example : formerAppearanceOrderProhibitsUse true true 20250125
    { exampleVehicle with speedKph := 32 } none = false := by decide
example : appearanceOrderCommentWithinDeadline true 20241028 = false := by decide
example : appearanceOrderRevoked 20250126 = true := by decide

end QuebecLaw.HighwaySafety.EquipmentOrders
