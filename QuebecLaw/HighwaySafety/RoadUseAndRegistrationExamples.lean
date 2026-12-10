import QuebecLaw.HighwaySafety.RoadUseAndRegistration

namespace QuebecLaw.HighwaySafety.RoadUseAndRegistration

example : ¬ longLeaseTransferException 11 := by simp [longLeaseTransferException]

example : longLeaseTransferException 12 := by simp [longLeaseTransferException]

example : privateTransferRegistration True True False False := by
  simp [privateTransferRegistration]

example : ownerRegistrationBreachFine 30 True := by simp [ownerRegistrationBreachFine]

example : ¬ ownerRegistrationBreachFine 61 True := by simp [ownerRegistrationBreachFine]

example : wrongClassUseOrPlateFine 300 True False True False := by
  simp [wrongClassUseOrPlateFine]

example : section202Point0Point1OperationFine 3000 true True True := by
  simp [section202Point0Point1OperationFine]

example : ¬ section202Point0Point1OperationFine 2999 true True True := by
  simp [section202Point0Point1OperationFine]

end QuebecLaw.HighwaySafety.RoadUseAndRegistration
