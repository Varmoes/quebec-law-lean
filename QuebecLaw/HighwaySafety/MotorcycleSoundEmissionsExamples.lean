import QuebecLaw.HighwaySafety.MotorcycleSoundEmissions

namespace QuebecLaw.HighwaySafety.MotorcycleSoundEmissions

example : soundLimit .motorcycle .constantSpeed = 100 := rfl

example : ¬ exceedsSoundLimit .moped .idle 82 := by
  unfold exceedsSoundLimit
  decide

example : selectMethod false true = .variableSpeed := rfl

example : neutralMotorcycleTargetRpm 5 = none := rfl

example : withinTargetTolerance 2500 2250 := by
  unfold withinTargetTolerance
  decide

example : ¬ calibrationChecksComply 90 61 True True True := by
  simp [calibrationChecksComply]

example : verificationIntervalMonths .calibrator (some 8) = 8 := rfl

example : ¬ laboratoryVerificationComplies .calibrator none 13 True := by
  simp [laboratoryVerificationComplies, verificationIntervalMonths]

end QuebecLaw.HighwaySafety.MotorcycleSoundEmissions
