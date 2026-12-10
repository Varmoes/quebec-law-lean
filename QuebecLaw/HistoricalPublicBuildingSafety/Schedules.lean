namespace QuebecLaw.HistoricalPublicBuildingSafety.Schedules

/-- The predecessor cited in the sole repeal schedule is chapter 149 of the Revised Statutes,
1964, in the version in force on December 31, 1977. -/
def predecessorRepealedAtConsolidatedChapterCommencement
    (verifiedHistoricalApplicability consolidationChapterS3Commenced
      isChapter149RevisedStatutes1964VersionInForceOn1977Dec31 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ consolidationChapterS3Commenced ∧
    isChapter149RevisedStatutes1964VersionInForceOn1977Dec31

end QuebecLaw.HistoricalPublicBuildingSafety.Schedules
