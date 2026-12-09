import QuebecLaw.CollectiveAgreementDecrees.RepealSchedule

namespace QuebecLaw.CollectiveAgreementDecrees.RepealSchedule

example : repeals1964ChapterVersion 143 19771231 true = true := by decide
example : repeals1964ChapterVersion 143 19771231 false = false := by decide
example : repeals1964ChapterVersion 143 19780101 true = false := by decide
example : repeals1964ChapterVersion 144 19771231 true = false := by decide

end QuebecLaw.CollectiveAgreementDecrees.RepealSchedule
