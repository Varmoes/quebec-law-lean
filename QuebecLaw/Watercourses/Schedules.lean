namespace QuebecLaw.Watercourses.Schedules

/-- Form 2 describes the public notice under sections 35 and 60. The property
    description includes the affected water body, lots, registration division and municipality. -/
structure FormTwoNotice where
  applicantAndAddressIdentified : Prop
  affectedPropertyDescribed : Prop
  plannedWorkBrieflyDescribed : Prop
  statesPlansDepositedAndSentToBothMinisters : Prop
  section59InformationApplies : Prop
  statesSection59InformationSentToBothMinisters : Prop
  petitionerSigned : Prop

def formTwoNoticeHasRequiredContents (notice : FormTwoNotice) : Prop :=
  notice.applicantAndAddressIdentified ∧ notice.affectedPropertyDescribed ∧
    notice.plannedWorkBrieflyDescribed ∧ notice.statesPlansDepositedAndSentToBothMinisters ∧
    (notice.section59InformationApplies → notice.statesSection59InformationSentToBothMinisters) ∧
    notice.petitionerSigned

/-- The repeal schedule concerns R.S.Q. 1964, c. 84 as in force on December 31, 1977. -/
def predecessorChapterRepealed (revisedChapterCommenced : Prop) : Prop :=
  revisedChapterCommenced

end QuebecLaw.Watercourses.Schedules
