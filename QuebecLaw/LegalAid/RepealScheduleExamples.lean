import QuebecLaw.LegalAid.RepealSchedule

namespace QuebecLaw.LegalAid.RepealSchedule

example : originalSectionRepealed true true 97 = true := by decide
example : originalSectionRepealed true true 98 = false := by decide
example : originalSectionRepealed true true 100 = false := by decide
example : originalSectionRepealed true false 97 = false := by decide

end QuebecLaw.LegalAid.RepealSchedule
