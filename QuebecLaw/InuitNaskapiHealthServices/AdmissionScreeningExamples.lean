import QuebecLaw.InuitNaskapiHealthServices.AdmissionScreening

namespace QuebecLaw.InuitNaskapiHealthServices.AdmissionScreening

private def applies : Context := ⟨True⟩
private def inapplicable : Context := ⟨False⟩

example : bylawRequired applies True False True := by
  simp [bylawRequired, applies]

example : bylawRequired applies False True True := by
  simp [bylawRequired, applies]

example : ¬ bylawRequired applies False False True := by
  simp [bylawRequired, applies]

example : ¬ bylawRequired applies True False False := by
  simp [bylawRequired, applies]

example : ¬ bylawRequired inapplicable True False True := by
  simp [bylawRequired, inapplicable]

example : bylawComplies applies True False True True True True := by
  simp [bylawComplies, bylawRequired, applies]

example : ¬ bylawComplies applies True False True True True False := by
  simp [bylawComplies, bylawRequired, applies]

end QuebecLaw.InuitNaskapiHealthServices.AdmissionScreening
