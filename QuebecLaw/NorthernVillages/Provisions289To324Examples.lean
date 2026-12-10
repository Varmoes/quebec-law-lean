import QuebecLaw.NorthernVillages.Provisions289To324

namespace QuebecLaw.NorthernVillages.Provisions289To324

example : RegionalRepresentativeDesignated True True False False := by
  simp [RegionalRepresentativeDesignated]

example : ¬ RegionalRecordingProhibitionAvailable True True True True 4 := by
  simp [RegionalRecordingProhibitionAvailable]

example : ¬ RegionalRegularRemoteParticipationPermitted True True False True True True := by
  simp [RegionalRegularRemoteParticipationPermitted]

example : RegionalSpecialRemoteParticipationPermitted True True True True True True 3 := by
  simp [RegionalSpecialRemoteParticipationPermitted]

example : RegionalMunicipalRepresentativeVotes 500 = 1 := rfl

example : RegionalMunicipalRepresentativeVotes 501 = 2 := rfl

example : ¬ RegionalExecutiveDesignationEndsRegionalCouncillorOffice True True := by
  simp [RegionalExecutiveDesignationEndsRegionalCouncillorOffice]

end QuebecLaw.NorthernVillages.Provisions289To324
