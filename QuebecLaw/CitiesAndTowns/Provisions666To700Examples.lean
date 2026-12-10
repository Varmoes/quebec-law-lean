import QuebecLaw.CitiesAndTowns.Provisions666To700

namespace QuebecLaw.CitiesAndTowns.Provisions666To700

example : minimumAssociationApplicationSignatures 99 = 10 := rfl
example : minimumAssociationApplicationSignatures 100 = 20 := rfl
example : minimumAssociationApplicationSignatures 250 = 30 := rfl
example : minimumAssociationApplicationSignatures 500 = 40 := rfl
example : ¬ commercialDistrictFormationThreshold 50 100 := by
  unfold commercialDistrictFormationThreshold
  decide
example : associationRegisterLocationEligible False 2000 := Or.inr (by decide)
example : ¬ associationPollThresholdMet 4 8 := by unfold associationPollThresholdMet; decide
example : associationDissolutionPetitionDeemedDisapproved 20 19 := by
  unfold associationDissolutionPetitionDeemedDisapproved
  decide

end QuebecLaw.CitiesAndTowns.Provisions666To700
