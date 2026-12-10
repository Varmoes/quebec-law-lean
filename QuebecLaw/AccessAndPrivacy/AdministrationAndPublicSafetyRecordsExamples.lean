import QuebecLaw.AccessAndPrivacy.AdministrationAndPublicSafetyRecords

namespace QuebecLaw.AccessAndPrivacy.AdministrationAndPublicSafetyRecords

example : executiveRecordReleaseProhibited .meetingAgenda False True := by
  unfold executiveRecordReleaseProhibited executiveOverrideAvailable
  decide

example : ¬ executiveRecordReleaseProhibited .executiveCouncilCommunication False True := by
  unfold executiveRecordReleaseProhibited executiveOverrideAvailable
  decide

example : ¬ boardDeliberationsMayBeWithheld True True True := by
  unfold boardDeliberationsMayBeWithheld
  decide

example : ¬ draftStudyMayBeWithheld True True True False := by
  unfold draftStudyMayBeWithheld
  decide

example : hazardOverrideEligible .section33 = false := rfl

example : ¬ contaminantInformationDisappliesRestriction .section41 True True := by
  unfold contaminantInformationDisappliesRestriction
  decide

example : contaminantInformationDisappliesRestriction .section41 True False := by
  unfold contaminantInformationDisappliesRestriction
  decide

example : limitedReleaseRestrictionCovered .serviceToThirdPersonByPublicBody .section29 =
    false := rfl

example : ¬ mandateReleaseSafeguardsMet False True False False := by
  unfold mandateReleaseSafeguardsMet
  decide

example : mandateReleaseSafeguardsMet False True True False := by
  unfold mandateReleaseSafeguardsMet
  decide

example : ¬ limitedReleaseAuthorized .betweenPoliceForces .section28 True False False True := by
  unfold limitedReleaseAuthorized limitedReleaseRestrictionCovered
  decide

example : releaseMustBeRecorded .section23 True := ⟨Or.inl rfl, trivial⟩

end QuebecLaw.AccessAndPrivacy.AdministrationAndPublicSafetyRecords
