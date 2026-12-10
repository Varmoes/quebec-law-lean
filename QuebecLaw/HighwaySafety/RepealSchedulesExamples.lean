import QuebecLaw.HighwaySafety.RepealSchedules

namespace QuebecLaw.HighwaySafety.RepealSchedules

example : selectedForRepeal .initial (.wholeSection 671) = false := by decide
example : selectedForRepeal .initial (.paragraph 676 2) = false := by decide
example : selectedForRepeal .september1987 (.wholeSection 10) = true := by decide
example : selectedForRepeal .september1987 (.wholeSection 11) = false := by decide
example : selectedForRepeal .september1987 (.paragraph 521 11) = true := by decide
example : selectedForRepeal .september1987 (.wholeSection 189) = false := by decide
example : selectedForRepeal .march1988 (.wholeSection 11) = true := by decide
example : selectedForRepeal .march1988 (.paragraph 181 2) = false := by decide
example : selectedForRepeal .march1989 (.paragraph 181 2) = true := by decide
example : selectedForRepeal .march1989 (.paragraph 189 2) = true := by decide
example : selectedForRepeal .september1990 (.paragraph 521 5) = true := by decide
example : repealedByNotice .september1990 (.paragraph 521 5) true false = false := by decide

end QuebecLaw.HighwaySafety.RepealSchedules
