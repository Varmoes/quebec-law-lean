import QuebecLaw.LandUsePlanning.Provisions001To045

open QuebecLaw.LandUsePlanning.Provisions001To045

example : ¬ alienation True True False False := by simp [alienation]

example : strategicVisionMaintenanceCompliant True True False := fun h => h.2 trivial

example : ¬ partnerOpinionCompliant 121 True True := by simp [partnerOpinionCompliant]

example : ¬ strategicVisionAdoptionTimely True 12 10 12 := by simp [strategicVisionAdoptionTimely]

example : metropolitanStrategicVisionVotePassed 12 8 True 4 3 5 3 :=
  ⟨by decide, by decide, by decide, fun _ => ⟨by decide, by decide, by decide, by decide⟩⟩

example : ¬ metropolitanStrategicVisionVotePassed 12 8 True 4 2 5 3 := by
  simp [metropolitanStrategicVisionVotePassed]

example : ¬ regionalReportTransmissionCompliant 7 True True := by
  simp [regionalReportTransmissionCompliant]
