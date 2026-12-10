import QuebecLaw.PublicHealth.Provisions049To096

namespace QuebecLaw.PublicHealth.Provisions049To096

private def verifiedEdition : Applicability := ⟨True, True⟩

example : registryRegulationExternalReview verifiedEdition True True True :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr trivial⟩

example : ¬ registryRegulationExternalReview verifiedEdition True True False := by
  intro review
  rcases review.2.2 with favourable | approved
  · exact favourable trivial
  · exact approved

example : ¬ multiRegionalThreatInformationRule verifiedEdition 2 True False :=
  fun h => h.2.2.2

example : vaccinationRegistryGeographicScope verifiedEdition False True True True :=
  ⟨⟨trivial, trivial⟩, Or.inr ⟨trivial, trivial, trivial⟩⟩

example : vaccinationCompensationContestDeadline verifiedEdition 300 360 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide, by decide⟩

example : ¬ vaccinationCompensationContestDeadline verifiedEdition 300 361 True True :=
  fun h => (by decide : ¬ 361 ≤ 300 + 60) h.2.2.2.2

example : regulatoryIsolationMaximum verifiedEdition 30 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : ¬ regulatoryIsolationMaximum verifiedEdition 31 True True :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2.2

end QuebecLaw.PublicHealth.Provisions049To096
