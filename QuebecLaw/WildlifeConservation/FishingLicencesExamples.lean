import QuebecLaw.WildlifeConservation.FishingLicences

open QuebecLaw.WildlifeConservation.FishingLicences

example : sevenDayArea 25 ∧ ¬ sevenDayArea 24 := by
  unfold sevenDayArea
  decide

example : licenceTerm .otherNonresidentSevenDay = .consecutiveDays 7 := rfl

example : licenceTerm .burbotResident = .annualExpiresMarch31 := rfl

example : applicationResidencyAndAge .otherSenior true 65 ∧
    ¬ applicationResidencyAndAge .otherUnder65 true 65 := by
  unfold applicationResidencyAndAge
  decide

example : ¬ applicationResidencyAndAge .burbotNonresident true 40 := by
  unfold applicationResidencyAndAge
  decide

example : ¬ replacementGate True False False True False := by
  unfold replacementGate
  decide

example : residentOutfitterRequired 23 8 True True True False ∧
    ¬ residentOutfitterRequired 23 7 True True True False := by
  unfold residentOutfitterRequired
  decide

example : ¬ priorRegistrationComplies True True True True False := by
  unfold priorRegistrationComplies
  decide

example : ¬ releaseLicenceOutfitterRequired .salmonResidentRelease := by
  unfold releaseLicenceOutfitterRequired
  decide

example : contraventionIsOffence False False False False True False := by
  unfold contraventionIsOffence
  decide
