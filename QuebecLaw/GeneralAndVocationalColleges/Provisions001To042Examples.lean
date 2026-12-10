import QuebecLaw.GeneralAndVocationalColleges.Provisions001To042

namespace QuebecLaw.GeneralAndVocationalColleges.Provisions001To042

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : supplementaryPatentPublicationGate applicable True False True True True 45 := by
  simp [supplementaryPatentPublicationGate, applicable]

example : ¬ supplementaryPatentPublicationGate applicable True False True True True 44 := by
  simp [supplementaryPatentPublicationGate, applicable]

example : multisiteBoardChangeGate applicable 2 16 24 25 12 13 True := by
  simp [multisiteBoardChangeGate, applicable]

example : ¬ multisiteBoardChangeGate applicable 2 16 24 26 12 14 True := by
  simp [multisiteBoardChangeGate, applicable]

example : initialExecutiveAppointment applicable 3 True False := by
  simp [initialExecutiveAppointment, applicable]

example : ¬ initialExecutiveAppointment applicable 3 False False := by
  simp [initialExecutiveAppointment, applicable]

example : ¬ executiveInterestForfeiture applicable True True True := by
  simp [executiveInterestForfeiture, applicable]

example : executiveRemovalThreshold applicable 12 18 := by
  simp [executiveRemovalThreshold, applicable]

example : collegeTuitionProhibition applicable 3 180 False True True False := by
  simp [collegeTuitionProhibition, applicable]

example : ¬ collegeTuitionProhibition inapplicable 4 180 False True True False := by
  simp [collegeTuitionProhibition, inapplicable]

end QuebecLaw.GeneralAndVocationalColleges.Provisions001To042
