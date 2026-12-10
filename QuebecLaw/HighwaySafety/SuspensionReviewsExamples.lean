import QuebecLaw.HighwaySafety.SuspensionReviews

namespace QuebecLaw.HighwaySafety.SuspensionReviews

example : fineFor170Or171 True 300 := by
  simp [fineFor170Or171]

example : ¬ consolidatesImpairedDrivingConvictions True True False := by
  simp [consolidatesImpairedDrivingConvictions]

example : demeritThresholdReached 12 12 := Nat.le_refl 12

example : ¬ mayAvoidOrLiftMedicalSuspension False True True := by
  simp [mayAvoidOrLiftMedicalSuspension]

example : mustLiftPenalNoticeMeasures True True := ⟨trivial, trivial⟩

example : ¬ remainingRightSuspension 10 10 := Nat.lt_irrefl 10

end QuebecLaw.HighwaySafety.SuspensionReviews
