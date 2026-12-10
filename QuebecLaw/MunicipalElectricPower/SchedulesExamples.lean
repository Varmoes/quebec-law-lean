import QuebecLaw.MunicipalElectricPower.Schedules

namespace QuebecLaw.MunicipalElectricPower.Schedules

example : formerChapterRepealed ⟨True⟩ "M-38" True True := by
  simp [formerChapterRepealed]

example : ¬ formerChapterRepealed ⟨True⟩ "M-38" True False := by
  simp [formerChapterRepealed]

end QuebecLaw.MunicipalElectricPower.Schedules
