import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050

private def verifiedHistorical : Context := ⟨19880301, True, fun _ => True⟩
private def noApplicability : Context := ⟨19880301, True, fun _ => False⟩
private def atRepeal : Context := ⟨19890701, True, fun _ => True⟩

example : ordinaryCompulsoryAttendance verifiedHistorical 5 True False := by
  simp [ordinaryCompulsoryAttendance, Context.sectionApplies, verifiedHistorical]

example : ¬ ordinaryCompulsoryAttendance verifiedHistorical 5 True True := by
  simp [ordinaryCompulsoryAttendance, Context.sectionApplies, verifiedHistorical]

example : ordinaryCompulsoryAttendance verifiedHistorical 6 True True := by
  simp [ordinaryCompulsoryAttendance, Context.sectionApplies, verifiedHistorical]

example : ¬ residentFreeAccess noApplicability True True := by
  simp [residentFreeAccess, Context.sectionApplies, noApplicability]

example : ¬ residentFreeAccess atRepeal True True := by
  simp [residentFreeAccess, Context.sectionApplies, atRepeal]

example : ¬ teachingPermitRequired verifiedHistorical True False True False := by
  simp [teachingPermitRequired, Context.sectionApplies, verifiedHistorical]

example : investigatingCommitteeQuorum verifiedHistorical 3 := by
  simp [investigatingCommitteeQuorum, Context.sectionApplies, verifiedHistorical]

example : ¬ investigatingCommitteeQuorum verifiedHistorical 2 := by
  simp [investigatingCommitteeQuorum, Context.sectionApplies, verifiedHistorical]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions001To050
