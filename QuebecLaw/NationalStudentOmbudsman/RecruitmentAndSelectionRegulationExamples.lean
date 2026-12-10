import QuebecLaw.NationalStudentOmbudsman.RecruitmentAndSelectionRegulation

namespace QuebecLaw.NationalStudentOmbudsman.RecruitmentAndSelectionRegulation

example : originalRegulationApplies 20230209 True :=
  ⟨True.intro, by decide⟩

example : ¬ originalRegulationApplies 20230208 True :=
  fun h => (by decide : ¬ 20230209 ≤ 20230208) h.2

example : minimumExperienceCriterionMet 3 2 True True :=
  ⟨True.intro, True.intro, by decide⟩

example : invitedCandidacyMayBeSolicited .french True True :=
  ⟨True.intro, rfl, True.intro⟩

example : ¬ invitedCandidacyMayBeSolicited .english True True :=
  fun h => (by decide : GazetteLanguage.english ≠ .french) h.2.1

example : selectionCommitteeOathDutyComplies .french True True True False True :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

example : ¬ selectionCommitteeOathDutyComplies .english True True True False True :=
  fun h => h.2.2.2

example : ¬ selectionReportCoreComplies .french 31 True True True True True True True :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2.2.2.1

example : newRecruitmentNoticeRequired .english False True True :=
  ⟨True.intro, True.intro⟩

example : ¬ newRecruitmentNoticeRequired .french False True True :=
  fun h => h.2

end QuebecLaw.NationalStudentOmbudsman.RecruitmentAndSelectionRegulation
