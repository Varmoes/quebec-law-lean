import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions481To540

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions481To540

example : confessionalFirstCommissionerElection True True True 19851209 := by
  simp [confessionalFirstCommissionerElection]

example : ¬ confessionalFirstCommissionerElection False True True 19851209 := by
  simp [confessionalFirstCommissionerElection]

example : provisionalCouncilComposition True 8 4 := by
  simp [provisionalCouncilComposition]

example : ¬ provisionalCouncilComposition True 8 3 := by
  simp [provisionalCouncilComposition]

example : employerIdentificationNotice True True True 19860630 := by
  simp [employerIdentificationNotice]

example : ¬ employerIdentificationNotice True False True 19860301 := by
  simp [employerIdentificationNotice]

example : supportCertificationFiling True True True True 19860331 := by
  simp [supportCertificationFiling]

example : ¬ supportCertificationFiling True True True True 19860401 := by
  simp [supportCertificationFiling]

example : ¬ successorBoardRightsObligations True True True 19860630 := by
  simp [successorBoardRightsObligations]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions481To540
