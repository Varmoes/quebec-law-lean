namespace QuebecLaw.MunicipalCommission.Schedules

/-- The rule concerns a provision of R.S.Q. 1964, c. 170, as in force on
    December 31, 1977. It takes effect on commencement of revised C-35. -/
def predecessorParagraphRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop)
    (sectionNumber paragraphNumber : Nat) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced ∧
    ¬ (sectionNumber = 90 ∧ paragraphNumber = 2)

end QuebecLaw.MunicipalCommission.Schedules
