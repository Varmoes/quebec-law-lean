import QuebecLaw.RoadsAct.Provisions001To042

namespace QuebecLaw.RoadsAct.Provisions001To042

example : ¬ roadsActApplies True True False := by
  simp [roadsActApplies]

example : ¬ localMunicipalityOwnsGovernmentRoad True True True := by
  simp [localMunicipalityOwnsGovernmentRoad]

example : stateTitleOnAutorouteDeclaration True True := by
  simp [stateTitleOnAutorouteDeclaration]

example : roadPlanTimely 6 30 := by
  unfold roadPlanTimely
  decide

example : ¬ roadPlanTimely 7 1 := by
  unfold roadPlanTimely
  decide

example : ¬ lineServitudeEnforceableAfterTransfer True True True True True True := by
  simp [lineServitudeEnforceableAfterTransfer]

example : ¬ accessBetweenRoadsProhibited True True True := by
  simp [accessBetweenRoadsProhibited]

example : ¬ accessRestrictionMayBeLifted True True False := by
  simp [accessRestrictionMayBeLifted]

example : substituteWorksAtOwnerExpense 21 True := by
  simp [substituteWorksAtOwnerExpense]

example : ¬ substituteWorksAtOwnerExpense 19 True := by
  simp [substituteWorksAtOwnerExpense]

example : ¬ roadStateDamageLiabilityExcluded True False := by
  simp [roadStateDamageLiabilityExcluded]

example : ¬ removalAndRestorationAllowed True False True := by
  simp [removalAndRestorationAllowed]

end QuebecLaw.RoadsAct.Provisions001To042
