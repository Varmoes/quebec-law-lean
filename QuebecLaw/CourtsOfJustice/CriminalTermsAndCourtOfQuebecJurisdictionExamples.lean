import QuebecLaw.CourtsOfJustice.CriminalTermsAndCourtOfQuebecJurisdiction

namespace QuebecLaw.CourtsOfJustice.CriminalTermsAndCourtOfQuebecJurisdiction

example : superiorCourtCriminalQuorum 1 := by
  simp [superiorCourtCriminalQuorum]

example : ¬ annualDistrictCriminalTermsComply 2 := by
  simp [annualDistrictCriminalTermsComply]

example : ¬ criminalClerkMayPractiseAsAdvocateInQuebec True := by
  simp [criminalClerkMayPractiseAsAdvocateInQuebec]

example : youthJurisdictionAvailable False False True False True False True := by
  simp [youthJurisdictionAvailable]

example : ¬ specializedDivisionReferralRequired True False := by
  simp [specializedDivisionReferralRequired]

example : unifiedFamilyTribunalJurisdiction False False True := by
  simp [unifiedFamilyTribunalJurisdiction]

example : ¬ designatedReviewDeferenceNotRequired True False False True := by
  simp [designatedReviewDeferenceNotRequired]

end QuebecLaw.CourtsOfJustice.CriminalTermsAndCourtOfQuebecJurisdiction
