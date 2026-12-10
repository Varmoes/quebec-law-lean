import QuebecLaw.OfficialLegalCompilation.Provisions001To018

namespace QuebecLaw.OfficialLegalCompilation.Provisions001To018

example : instrumentEligibleForOfficialCompilation True True False True := by
  simp [instrumentEligibleForOfficialCompilation]

example : ¬ compilationUpdateNoticeTimely True True True 4 := by
  simp [compilationUpdateNoticeTimely]

example : compilationUpdateIsOfficial True True := by
  simp [compilationUpdateIsOfficial]

example : ¬ compilationUpdateInForce True True 20260610 20260611 := by
  simp [compilationUpdateInForce, compilationUpdateIsOfficial]

example : newCompilationTextPrevails True True 20260611 20260611 := by
  simp [newCompilationTextPrevails]

example : earlierCompilationTextPrevails True True 20260610 20260611 := by
  simp [earlierCompilationTextPrevails]

example : ¬ governmentPublicAccessTextSourceCompliant True True True False False := by
  simp [governmentPublicAccessTextSourceCompliant]

example : consolidationOrderNoticeTimely True True 15 := by
  simp [consolidationOrderNoticeTimely]

example : ¬ initialWebsiteRegulationOfficialStatus True True 20111231 := by
  simp [initialWebsiteRegulationOfficialStatus]

example : earlyRevisedRegulationOfficialStatus True True 20111001 20111001 := by
  simp [earlyRevisedRegulationOfficialStatus]

example : ¬ revisedRegulationBilingualPublicationDeemedSatisfied False True True True := by
  simp [revisedRegulationBilingualPublicationDeemedSatisfied]

end QuebecLaw.OfficialLegalCompilation.Provisions001To018
