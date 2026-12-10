namespace QuebecLaw.JamesBayBeneficiaries.RepealSchedule

/-- The schedule applies to S.Q. 1978, c. 97 as in force on June 1, 1979. -/
def historicalTextRepealed (withinJune1979Version revisedChapterCommenced : Prop) : Prop :=
  withinJune1979Version ∧ revisedChapterCommenced

end QuebecLaw.JamesBayBeneficiaries.RepealSchedule
