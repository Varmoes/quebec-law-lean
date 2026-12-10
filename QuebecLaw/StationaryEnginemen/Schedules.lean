import QuebecLaw.StationaryEnginemen.Provisions001To026

namespace QuebecLaw.StationaryEnginemen.Schedules

open Provisions001To026 (Context)

/-- First clause. Chapter 157 as at December 31, 1977 is repealed on M-6 commencement. -/
def predecessorChapterRepealed (c : Context)
    (within1964Chapter157AsAt1977 chapterM6Commenced : Prop) : Prop :=
  c.applicableEditionVerified ∧ within1964Chapter157AsAt1977 ∧ chapterM6Commenced

inductive HistoricalProvision where
  | section1a | section6SecondParagraph | section9a | section9b | section9c | section9d
  | section12FirstParagraphH | section12FirstParagraphI | section12FirstParagraphJ
  | section12a | section12b | section17 | other
  deriving DecidableEq

/-- Second clause. Enumerated portions of chapter 157 as at December 31, 1981
are repealed when the corresponding M-6 update comes into force. -/
def predecessorProvisionRepealed (c : Context) (provision : HistoricalProvision)
    (within1964Chapter157AsAt1981 chapterM6UpdateCommenced : Prop) : Prop :=
  c.applicableEditionVerified ∧ within1964Chapter157AsAt1981 ∧ chapterM6UpdateCommenced ∧
    provision ∈ [.section1a, .section6SecondParagraph, .section9a, .section9b, .section9c,
      .section9d, .section12FirstParagraphH, .section12FirstParagraphI,
      .section12FirstParagraphJ, .section12a, .section12b, .section17]

end QuebecLaw.StationaryEnginemen.Schedules
