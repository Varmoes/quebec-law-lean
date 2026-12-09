import QuebecLaw.PayEquity.RepealSchedules

namespace QuebecLaw.PayEquity.RepealSchedules

example : repealAtInitialCommencement true 134 = false := by decide
example : repealAtInitialCommencement true 133 = true := by decide
example : repealAtApril1998Update 76 = true := by decide
example : repealAtApril1998Update 77 = false := by decide
example : repealAtApril1998Update 95 = false := by decide
example : repealAtApril1998Update 96 = true := by decide
example : repealAtApril1998Update 133 = true := by decide
example : repealAtApril1998Update 134 = false := by decide

end QuebecLaw.PayEquity.RepealSchedules
