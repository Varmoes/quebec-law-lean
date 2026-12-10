import QuebecLaw.AutomobileInsurance.Schedules

namespace QuebecLaw.AutomobileInsurance.Schedules

example : dependantLumpSumDollars 0 = 35000 := by decide
example : dependantLumpSumDollars 15 = 20000 := by decide
example : dependantLumpSumDollars 16 = 19000 := by decide
example : dependantLumpSumDollars 75 = 19000 := by decide
example : initialConsolidationRepeal true true (.wholeSection 200) = false := by decide
example : initialConsolidationRepeal true true (.wholeSection 215) = true := by decide
example : selectedForJune1979Repeal (.letteredParagraph 195 'm') = true := by decide
example : selectedForJune1979Repeal (.letteredParagraph 195 'n') = false := by decide
example : selectedForJune1979Repeal (.letteredParagraph 195 'o') = true := by decide
example : selectedForJune1979Repeal (.wholeSection 195) = false := by decide
example : selectedForJune1979Repeal (.letteredParagraph 196 'f') = true := by decide
example : june1979Repeal true false (.wholeSection 198) = false := by decide

end QuebecLaw.AutomobileInsurance.Schedules
