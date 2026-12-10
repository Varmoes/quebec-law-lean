import QuebecLaw.HighwaySafety.VehicleRestrictions

namespace QuebecLaw.HighwaySafety.VehicleRestrictions

example : weighingDestinationGate 15 True := by simp [weighingDestinationGate]

example : ¬ weighingDestinationGate 16 True := by simp [weighingDestinationGate]

example : ¬ loadDimensionsRestriction 100 200 False := by simp [loadDimensionsRestriction]

example : loadDimensionsRestriction 101 200 False := by simp [loadDimensionsRestriction]

example : ¬ rearProjectionSignalThreshold 100 False := by simp [rearProjectionSignalThreshold]

example : rearProjectionSignalThreshold 101 False := by simp [rearProjectionSignalThreshold]

example : youngMopedDriverPassengerBar 15 True := by simp [youngMopedDriverPassengerBar]

example : ¬ youngMopedDriverPassengerBar 16 True := by simp [youngMopedDriverPassengerBar]

end QuebecLaw.HighwaySafety.VehicleRestrictions
