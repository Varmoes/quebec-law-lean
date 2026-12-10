import QuebecLaw.MunicipalTaxation.Schedules

namespace QuebecLaw.MunicipalTaxation.Schedules

example : scheduleASelectedRepeal .actonValeCharter1908C102 (.wholeSection 16) = true := rfl
example : scheduleASelectedRepeal .arthabaskaCharter1903C70 (.wholeSection 24) = false := rfl
example : scheduleASelectedRepeal .arthabaskaCharter1903C70 (.letteredParagraph 24 'd') = true :=
  rfl
example : scheduleASelectedRepeal .arthabaskaCharter1903C70 (.letteredParagraph 24 'e') = false :=
  rfl
example : initialPredecessorVersionDate = 19801101 := rfl
example : updatePredecessorVersionDate = 19840101 := rfl
example : initialRepealException (.sectionOtherThan463 295) = true := rfl
example : initialRepealException (.paragraphOfSection463 3) = true := rfl
example : initialRepealException (.paragraphOfSection463 4) = false := rfl
example : initialPredecessorRepealed (.paragraphOfSection463 4) True := ⟨trivial, rfl⟩
example : updatePredecessorSectionRepealed 301 True := ⟨trivial, rfl⟩
example : ¬ updatePredecessorSectionRepealed 397 True := fun h => Bool.noConfusion h.2

end QuebecLaw.MunicipalTaxation.Schedules
