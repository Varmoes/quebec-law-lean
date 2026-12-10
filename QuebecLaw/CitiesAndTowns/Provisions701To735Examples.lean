import QuebecLaw.CitiesAndTowns.Provisions701To735

namespace QuebecLaw.CitiesAndTowns.Provisions701To735

example : CityAssociationOrdinaryMemberVotes 3 = 3 := rfl

example : CityAssociationBoardSeatAllocation 6 1 2 := by
  simp [CityAssociationBoardSeatAllocation]

example : ¬ CityAssociationDistrictApplicationPassesMemberFloor True 49 := by
  simp [CityAssociationDistrictApplicationPassesMemberFloor]

example : CityAssociationDistrictApplicationPassesMemberFloor True 50 := by
  simp [CityAssociationDistrictApplicationPassesMemberFloor]

example : ¬ CityAssociationRepeatSpecialMeetingBarApplies True True True True := by
  simp [CityAssociationRepeatSpecialMeetingBarApplies]

end QuebecLaw.CitiesAndTowns.Provisions701To735
