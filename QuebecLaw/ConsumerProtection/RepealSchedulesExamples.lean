import QuebecLaw.ConsumerProtection.RepealSchedules

namespace QuebecLaw.ConsumerProtection.RepealSchedules

example : selectedForRepeal .initial (.wholeSection 355) = false := by decide
example : selectedForRepeal .initial (.paragraph 355 1) = false := by decide
example : selectedForRepeal .november1980 (.letteredParagraph 1 1 'l') = false := by decide
example : selectedForRepeal .november1980 (.letteredParagraph 6 1 'b') = true := by decide
example : selectedForRepeal .november1980 (.letteredParagraph 156 1 'i') = true := by decide
example : selectedForRepeal .november1980 (.paragraph 156 1) = false := by decide
example : selectedForRepeal .november1980 (.paragraph 156 2) = true := by decide
example : selectedForRepeal .november1980 (.paragraph 362 1) = true := by decide
example : selectedForRepeal .november1980 (.schedule 10) = true := by decide
example : selectedForRepeal .november1980 (.schedule 11) = false := by decide
example : selectedForRepeal .november1980 (.wholeSection 223) = false := by decide
example : selectedForRepeal .december1981 (.wholeSection 308) = true := by decide
example : selectedForRepeal .january1983 (.wholeSection 223) = true := by decide
example : repealTakesEffect .january1983 (.wholeSection 223) true false = false := by decide

end QuebecLaw.ConsumerProtection.RepealSchedules
