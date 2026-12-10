import QuebecLaw.InuitNaskapiHealthServices.Provisions841To950

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions841To950

example : provisionalAgencyAdministration True True True 180 := by
  simp [provisionalAgencyAdministration]

example : ¬ provisionalAgencyAdministration True True True 181 := by
  simp [provisionalAgencyAdministration]

example : ¬ provisionalAgencyAdministration False True True 180 := by
  simp [provisionalAgencyAdministration]

example : exemptionContestTime True True 10 70 := by
  unfold exemptionContestTime
  decide

example : ¬ exemptionContestTime True True 10 71 := by
  unfold exemptionContestTime
  decide

example : ¬ localAuthorityPowers True True True True := by
  simp [localAuthorityPowers]

end QuebecLaw.InuitNaskapiHealthServices.Provisions841To950
