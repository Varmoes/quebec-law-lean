import QuebecLaw.PublicEducation.StudentTransportationRegulation001To020

namespace QuebecLaw.PublicEducation.StudentTransportationRegulation001To020

private def applicable : Context := ⟨fun _ => True⟩

example : committeeQuorum applicable 10 4 := by
  simp [committeeQuorum, applicable]

example : ¬ committeeQuorum applicable 10 3 := by
  simp [committeeQuorum, applicable]

example : committeeOpinionDeadline applicable True True 15 none := by
  exact ⟨trivial, fun _ => ⟨trivial, by decide⟩⟩

example : ¬ publicTransitPriorOffer applicable True True True 9 := by
  simp [publicTransitPriorOffer, applicable]

example : ¬ ordinaryNegotiatedFleetLimit applicable 10 12 False True := by
  simp [ordinaryNegotiatedFleetLimit, applicable]

example : unanticipatedNeedsFleetContract applicable True True True True False True False False
    10 12 40 := by
  simp [unanticipatedNeedsFleetContract, applicable]

example : ¬ unanticipatedNeedsFleetContract applicable True True True True False False False False
    10 12 40 := by
  simp [unanticipatedNeedsFleetContract, applicable]

end QuebecLaw.PublicEducation.StudentTransportationRegulation001To020
