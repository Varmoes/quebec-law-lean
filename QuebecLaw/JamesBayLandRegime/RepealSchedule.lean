namespace QuebecLaw.JamesBayLandRegime.RepealSchedule

/-- Applies to the June 1, 1979 version of S.Q. 1978, c. 93. -/
def historicalTextRepealed
    (partOfRecognizedJune1979Version revisedChapterCommenced : Prop) : Prop :=
  partOfRecognizedJune1979Version ∧ revisedChapterCommenced

end QuebecLaw.JamesBayLandRegime.RepealSchedule
