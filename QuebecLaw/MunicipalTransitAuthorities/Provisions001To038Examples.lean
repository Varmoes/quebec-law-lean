import QuebecLaw.MunicipalTransitAuthorities.Provisions001To038

namespace QuebecLaw.MunicipalTransitAuthorities.Provisions001To038

example : intermunicipalRepresentativesPerMunicipality 20010301 True True True 9 2 := by
  simp [intermunicipalRepresentativesPerMunicipality, historicalApplicability]

example : intermunicipalRepresentativesPerMunicipality 20010301 True True True 10 1 := by
  simp [intermunicipalRepresentativesPerMunicipality, historicalApplicability]

example : ¬ intermunicipalRepresentativesPerMunicipality 20011231 True True True 10 1 := by
  simp [intermunicipalRepresentativesPerMunicipality, historicalApplicability]

example : ¬ directorsMeetingQuorum 20010301 True 5 9 True := by
  simp [directorsMeetingQuorum, historicalApplicability]

example : directorsMeetingQuorum 20010301 True 6 9 True := by
  simp [directorsMeetingQuorum, historicalApplicability]

example : intermunicipalDirectorVoteCount 20010301 True 1500 1 := by
  simp [intermunicipalDirectorVoteCount, historicalApplicability]

example : intermunicipalDirectorVoteCount 20010301 True 1501 2 := by
  simp [intermunicipalDirectorVoteCount, historicalApplicability]

example : ¬ boardDecisionVoteGate 20010301 True True 9 10 True 1 4 := by
  simp [boardDecisionVoteGate, historicalApplicability]

example : boardDecisionVoteGate 20010301 True True 9 10 True 2 4 := by
  simp [boardDecisionVoteGate, historicalApplicability]

end QuebecLaw.MunicipalTransitAuthorities.Provisions001To038
