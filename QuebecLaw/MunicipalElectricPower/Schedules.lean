import QuebecLaw.MunicipalElectricPower.Provisions001To023

namespace QuebecLaw.MunicipalElectricPower.Schedules

open Provisions001To023 (Context)

/-- Repeal schedule. Chapter M-38 as in force on 1 March 1989 is repealed
from the coming into force of chapter S-41, under chapter R-3, section 9. -/
def formerChapterRepealed (c : Context) (historicalChapter : String)
    (versionInForceOn1March1989 chapterS41Commenced : Prop) : Prop :=
  c.applicableEditionVerified ∧ historicalChapter = "M-38" ∧
    versionInForceOn1March1989 ∧ chapterS41Commenced

end QuebecLaw.MunicipalElectricPower.Schedules
