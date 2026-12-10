import QuebecLaw.LandSurveyors.MarkersAndMonuments

namespace QuebecLaw.LandSurveyors.MarkersAndMonuments

private def verified : Context := ⟨fun _ => True⟩

private def marker (length : Nat) : StakingMarker :=
  ⟨True, True, True, True, True, length, 15, .sleeve 30, True, True, False, True, False⟩

example : ordinaryStakingMarkerComplies verified (marker 600) := by
  simp [ordinaryStakingMarkerComplies, markerRequirementsApartFromLength, markerTopDimensionsMet,
    marker, verified]
example : ¬ ordinaryStakingMarkerComplies verified (marker 599) := by
  simp [ordinaryStakingMarkerComplies, marker]
example : shortenedStakingMarkerComplies verified (marker 150) True True := by
  simp [shortenedStakingMarkerComplies, markerRequirementsApartFromLength, markerTopDimensionsMet,
    marker, verified]
example : ¬ shortenedStakingMarkerComplies verified (marker 149) True True := by
  simp [shortenedStakingMarkerComplies, marker]
example : ¬ authorizedWoodenPostIsStakingMarker verified True True True := by
  simp [authorizedWoodenPostIsStakingMarker]
example : markerHasMonumentStatus verified True True False True := by
  simp [markerHasMonumentStatus, verified]
example : ¬ markerHasMonumentStatus verified True True False False := by
  simp [markerHasMonumentStatus]
example : ¬ markerHasMonumentStatus ⟨fun _ => False⟩ True True True False := by
  simp [markerHasMonumentStatus]

end QuebecLaw.LandSurveyors.MarkersAndMonuments
