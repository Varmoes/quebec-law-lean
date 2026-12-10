import QuebecLaw.StationaryEnginemen.Schedules

namespace QuebecLaw.StationaryEnginemen.Schedules

example : predecessorChapterRepealed ⟨True⟩ True True := by
  simp [predecessorChapterRepealed]

example : predecessorProvisionRepealed ⟨True⟩ .section6SecondParagraph True True := by
  simp [predecessorProvisionRepealed]

example : ¬ predecessorProvisionRepealed ⟨True⟩ .other True True := by
  simp [predecessorProvisionRepealed]

end QuebecLaw.StationaryEnginemen.Schedules
