import QuebecLaw.MunicipalCode.Provisions811To855

namespace QuebecLaw.MunicipalCode.Provisions811To855

example : minimumAssociationApplicationSignatures 99 = 10 := rfl
example : minimumAssociationApplicationSignatures 500 = 40 := rfl
example : ¬ associationPollThresholdMet 5 10 := by
  unfold associationPollThresholdMet QuebecLaw.CitiesAndTowns.Provisions666To700.associationPollThresholdMet
  decide
example : associationOrganizationFilingTimely True 15 := ⟨trivial, by decide⟩
example : associationBoardCompositionCounts = (6, 1, 2) := rfl
example : ¬ associationMemberMayVoteOrBeElected True False := fun h => h trivial
example : associationDistrictChangeResolutionFilingComplies 3 := rfl

end QuebecLaw.MunicipalCode.Provisions811To855
