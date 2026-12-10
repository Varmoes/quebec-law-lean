import QuebecLaw.HighwaySafety.RoadUsersAndVisibility

namespace QuebecLaw.HighwaySafety.RoadUsersAndVisibility

example : emergencyVehicleYieldRequired True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ moveOverDutyApplies ⟨True, True, False, True, True⟩ := by
  unfold moveOverDutyApplies
  decide

example : ¬ mustYieldToReenteringBus True True True False 70 := by
  unfold mustYieldToReenteringBus
  decide

example : crosswalkDuty true .roadVehicleDriver = .stopToAllowCrossing := rfl
example : crosswalkDuty true .cyclist = .givePriority := rfl

example : ¬ railStopDistanceConforms 4 := by
  unfold railStopDistanceConforms
  decide

example : ¬ reversingProhibitedOnLimitedAccess True True True := by
  unfold reversingProhibitedOnLimitedAccess
  decide

example : ¬ busShoulderTravelAuthorized True True True 50 := by
  unfold busShoulderTravelAuthorized
  decide

example : ¬ busShoulderSpeedConforms 60 39 True := by
  unfold busShoulderSpeedConforms
  decide

example : busShoulderSpeedConforms 55 39 True := by
  unfold busShoulderSpeedConforms
  decide

example : ¬ restrictedRegistrationVehicleMayCross True True False True True := by
  unfold restrictedRegistrationVehicleMayCross
  decide

example : ¬ racingOrWageringProhibited True True False True := by
  unfold racingOrWageringProhibited
  decide

end QuebecLaw.HighwaySafety.RoadUsersAndVisibility
