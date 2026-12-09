import QuebecLaw.ProfessionalCode.FormerPhysiotherapyOrderGovernance

namespace QuebecLaw.ProfessionalCode.FormerPhysiotherapyOrderGovernance

example : boardSize ⟨True⟩ 16 true := by simp [boardSize]

example : ¬ boardSize ⟨True⟩ 16 false := by simp [boardSize]

example : representationRegion ⟨True⟩ true 0 6 := by
  simp [representationRegion, physiotherapistRegions]

example : representationRegion ⟨True⟩ false 0 13 := by
  simp [representationRegion, technologistRegions]

example : ¬ generalMeetingQuorum ⟨True⟩ 49 := by simp [generalMeetingQuorum]

example : generalMeetingQuorum ⟨True⟩ 50 := by simp [generalMeetingQuorum]

example : ¬ generalMeetingQuorum ⟨False⟩ 50 := by simp [generalMeetingQuorum]

end QuebecLaw.ProfessionalCode.FormerPhysiotherapyOrderGovernance
