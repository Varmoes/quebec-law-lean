import QuebecLaw.Referendum.Appendix2Positions001To088

namespace QuebecLaw.Referendum.Appendix2Positions001To088

private def applicable : Applicability := ⟨True⟩

example : memberDomicileChoice applicable True False True := by
  simp [memberDomicileChoice, applicable]

example : ¬ contributionCollectionWindow applicable True True False := by
  simp [contributionCollectionWindow, applicable]

example : contributionCollectionWindow applicable True False False := by
  simp [contributionCollectionWindow, applicable]

example : ¬ referendumContribution applicable True True False False False := by
  simp [referendumContribution, applicable]

example : referendumContributionCap applicable 300000 := by
  simp [referendumContributionCap, applicable]

example : ¬ referendumContributionCap applicable 300001 := by
  simp [referendumContributionCap, applicable]

example : ¬ localAgentStatutoryPower applicable True 95 := by
  simp [localAgentStatutoryPower, applicable]

example : ¬ electorListsTransmission applicable 26 True True True := by
  simp [electorListsTransmission, applicable]

example : ¬ revisorsAppointmentRequirements applicable 2 True True False := by
  simp [revisorsAppointmentRequirements, applicable]

example : referendumEmploymentLeave applicable .officialDelegate True True True True 30 := by
  simp [referendumEmploymentLeave, applicable]

example : ¬ referendumEmploymentLeave applicable .officialAgent True True True True 30 := by
  simp [referendumEmploymentLeave, applicable]

example : ¬ referendumPollNotice ⟨False⟩ True True True True True := by
  simp [referendumPollNotice]

end QuebecLaw.Referendum.Appendix2Positions001To088
