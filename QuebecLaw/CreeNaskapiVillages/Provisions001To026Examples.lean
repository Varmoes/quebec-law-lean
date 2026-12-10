import QuebecLaw.CreeNaskapiVillages.Provisions001To026

namespace QuebecLaw.CreeNaskapiVillages.Provisions001To026

example : chisasibiConstituent .fortGeorgeInuit := by
  simp [chisasibiConstituent, constituentCommunities]

example : territoryCategories .kawawachikamach = [.categoryIBN] := rfl

example : .specialCategoryIB ∉ territoryCategories .wemindji := by
  simp [territoryCategories]

example : ¬ priorMunicipalActAppliesToAddedTerritory True True False := by
  simp [priorMunicipalActAppliesToAddedTerritory]

example : ¬ municipalNameChangeRequestCompliant True False True := by
  simp [municipalNameChangeRequestCompliant]

example : ¬ chisasibiAdditionalCouncillorCompliant False True True 1 := by
  simp [chisasibiAdditionalCouncillorCompliant]

example : ¬ ordinaryBandCouncillorSeats True True False := by
  simp [ordinaryBandCouncillorSeats]

example : publicBodyAgreementAuthorized True False True True True True := by
  simp [publicBodyAgreementAuthorized]

example : ¬ publicBodyAgreementAuthorized True False True False True True := by
  simp [publicBodyAgreementAuthorized]

example : ¬ environmentalBylawApprovalGate True True False := by
  simp [environmentalBylawApprovalGate]

example : ¬ municipalOrderCancellationMotionTimely 10 := by
  simp [municipalOrderCancellationMotionTimely]

example : municipalOrderCommencementGate True False 15 := by
  simp [municipalOrderCommencementGate]

end QuebecLaw.CreeNaskapiVillages.Provisions001To026
