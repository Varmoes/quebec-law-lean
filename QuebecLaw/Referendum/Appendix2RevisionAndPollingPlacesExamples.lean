import QuebecLaw.Referendum.Appendix2RevisionAndPollingPlaces

namespace QuebecLaw.Referendum.Appendix2RevisionAndPollingPlaces

open QuebecLaw.Referendum.Appendix2Positions001To088 (Applicability)

private def verified : Applicability := ⟨True⟩
private def unverified : Applicability := ⟨False⟩

example : revisionRecipient verified 4 .nationalCommittee := by
  simp [revisionRecipient, verified]

example : ¬ revisionRecipient verified 4 .officialDelegate := by
  simp [revisionRecipient, verified, RecipientRole.noConfusion]

example : propertyDisplaySubstitution verified .english 2 .referendum := by
  simp [propertyDisplaySubstitution, verified]

example : ¬ propertyDisplaySubstitution verified .french 2 .referendum := by
  simp [propertyDisplaySubstitution, verified, ArchiveLanguage.noConfusion]

example : ¬ referendumPoleRemovalNotice verified True False False := by
  simp [referendumPoleRemovalNotice, verified]

example : referendumPoleRemovalNotice verified True True False := by
  simp [referendumPoleRemovalNotice, verified]

example : ¬ referendumDisplayRemovalResponsibility verified True True True False True := by
  simp [referendumDisplayRemovalResponsibility, verified]

example : replacementPollingCrossReference verified 310 := by
  simp [replacementPollingCrossReference, verified]

example : ¬ replacementPollingCrossReference verified 311 := by
  simp [replacementPollingCrossReference, verified]

example : replacementPollingCrossReference verified 317 := by
  simp [replacementPollingCrossReference, verified]

example : detentionPollingDivision verified .referendum 5 5 := by
  simp [detentionPollingDivision, verified]

example : ¬ detentionPollingDivision unverified .referendum 5 5 := by
  simp [detentionPollingDivision, unverified]

end QuebecLaw.Referendum.Appendix2RevisionAndPollingPlaces
