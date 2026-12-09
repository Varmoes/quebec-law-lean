namespace QuebecLaw.CollectiveAgreementDecrees.RepealSchedule

/-- The version date identifies the text repealed. The operative date is the
commencement of the revised chapter D-2 under section 17 of chapter R-3. -/
def repeals1964ChapterVersion (chapterNumber versionDate : Nat)
    (revisedChapterD2InForce : Bool) : Bool :=
  chapterNumber == 143 && versionDate == 19771231 && revisedChapterD2InForce

end QuebecLaw.CollectiveAgreementDecrees.RepealSchedule
