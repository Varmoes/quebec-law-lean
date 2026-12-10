namespace QuebecLaw.HigherEducationMinistry.Provisions149To185

/-- Section 173 transfers chapters of P-5.1. The source is Schedule C, and the destination is
    Schedule D. An article number is represented by chapter and suffix,
    so 3.1 means chapter 3 and suffix 1. -/
def scheduleDChapterForTransferredArticle (sourceChapter suffix : Nat) : Option Nat :=
  if suffix = 0 then none
  else
    match sourceChapter with
    | 3 => if suffix ≤ 5 then some 4 else none
    | 4 => if suffix ≤ 6 then some 5 else none
    | 6 => if suffix ≤ 5 then some 6 else none
    | 7 => if suffix ≤ 5 then some 7 else none
    | _ => none

/-- M-15.1.0.1, s. 173. Verify the amending provision's temporal applicability. -/
def fiscalScheduleArticleTransferred (section173Applies : Prop)
    (sourceChapter sourceSuffix destinationChapter destinationSuffix : Nat) : Prop :=
  section173Applies ∧ destinationSuffix = sourceSuffix ∧
    scheduleDChapterForTransferredArticle sourceChapter sourceSuffix = some destinationChapter

end QuebecLaw.HigherEducationMinistry.Provisions149To185
