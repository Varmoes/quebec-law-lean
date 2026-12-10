import QuebecLaw.LandUsePlanning.Provisions226To270

namespace QuebecLaw.LandUsePlanning.Provisions226To270

example : requiredPublicMeetingsHeld 1 := by unfold requiredPublicMeetingsHeld; decide
example : meetingNoticeTimingComplies True 15 := ⟨trivial, by decide⟩
example : floodBylawReplacementAvailable True 120 := ⟨trivial, by decide⟩
example : floodBylawCommencementDay 3 (some 5) = 5 := rfl
example : floodBylawCommencementDay 5 none = 5 := rfl
example : ¬ postAdoptionPolicyReviewException True True False := fun h => h.2.2
example : constraintBylawImmediateCommencementRoute True False False := ⟨trivial, id⟩
example : ¬ constraintBylawImmediateCommencementRoute True True False := fun h => h.2 trivial

end QuebecLaw.LandUsePlanning.Provisions226To270
