import QuebecLaw.PenalProcedure.Schedules

namespace QuebecLaw.PenalProcedure.Schedules

example : compensatoryTimeUnits 0 = 0 := by decide
example : compensatoryTimeUnits 500 = 50 * 201600 := by decide
example : compensatoryTimeUnits 501 = 50 * 201600 + 10080 := by decide
example : compensatoryTimeUnits 50001 = compensatoryTimeUnits 50000 + 630 := by decide
example : repeal1994.contains (.paragraph 262 1) = true := by decide
example : repeal1994.contains (.wholeArticle 262) = false := by decide
example : repeal1997.contains (.sentence 244 2 2) = true := by decide
example : repeal1997.contains (.paragraph 244 2) = false := by decide
example : originalChapterRepealed true true 386 = false := by decide
example : originalChapterRepealed true false 385 = false := by decide

end QuebecLaw.PenalProcedure.Schedules
