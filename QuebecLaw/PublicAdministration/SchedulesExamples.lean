import QuebecLaw.PublicAdministration.Schedules

open QuebecLaw.PublicAdministration.Schedules

example : april2001VersionRepealed True True 227 := by simp [april2001VersionRepealed]
example : ¬ april2001VersionRepealed True True 231 := by simp [april2001VersionRepealed]
example : ¬ april2001VersionRepealed True True 255 := by simp [april2001VersionRepealed]
example : april2002VersionRepealed True True 218 := by
  exact ⟨trivial, trivial, by decide⟩
example : ¬ april2002VersionRepealed True True 219 := by
  have absent : april2002RepealSections.contains 219 = false := by decide
  intro repealed
  have present := repealed.2.2
  rw [absent] at present
  contradiction
