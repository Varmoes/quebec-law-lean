import QuebecLaw.TransportAct.ForestTransportContracts

open QuebecLaw.TransportAct.ForestTransportContracts

example : regulationApplies True False := by simp [regulationApplies]
example : ¬ regulationApplies True True := by simp [regulationApplies]
example : contractMeetsFormalRequirements True True True := by
  simp [contractMeetsFormalRequirements]
example : ¬ contractMeetsFormalRequirements True True False := by
  simp [contractMeetsFormalRequirements]

private def bill : BillOfLading :=
  ⟨True, True, True, True, True, False, False, True, True, False⟩

example : meetsBillOfLadingRequirements bill := by simp [bill, meetsBillOfLadingRequirements]
example : ¬ meetsBillOfLadingRequirements { bill with materialHazardous := True } := by
  simp [bill, meetsBillOfLadingRequirements]
example : ¬ meetsBillOfLadingRequirements { bill with statesMaterialValue := True } := by
  simp [bill, meetsBillOfLadingRequirements]
