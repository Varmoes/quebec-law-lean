import QuebecLaw.WildlifeConservation.OutfittingAndControlledZones

open QuebecLaw.WildlifeConservation.OutfittingAndControlledZones

example : originDisclosureRequired True True := by
  simp [originDisclosureRequired]

example : ¬ outfittingTerritorialBar True True True True := by
  simp [outfittingTerritorialBar]

example : ¬ exclusiveLeaseTenderGate True True False := by
  simp [exclusiveLeaseTenderGate]

example : ¬ controlledZoneLandEligible False True False := by
  simp [controlledZoneLandEligible]

example : byLawRatificationAvailable True False True := by
  simp [byLawRatificationAvailable]

example : provisionalAdministrationWithinPower 90 True True := by
  simp [provisionalAdministrationWithinPower]

example : ¬ provisionalAdministrationWithinPower 91 True True := by
  simp [provisionalAdministrationWithinPower]
