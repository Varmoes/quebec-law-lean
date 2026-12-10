import QuebecLaw.CreeInuitNaskapiEducation.Provisions401To450

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions401To450

private def applicable : Applicability := ⟨True⟩

example : ¬ assessmentRequiresElectorApproval applicable 6 100 25 False := by
  simp [assessmentRequiresElectorApproval, applicable]

example : assessmentRequiresElectorApproval applicable 7 100 25 False := by
  simp [assessmentRequiresElectorApproval, applicable]

example : ¬ assessmentRequiresElectorApproval applicable 7 100 26 True := by
  simp [assessmentRequiresElectorApproval, applicable]

example : ¬ earlyPaymentDiscountPermitted applicable True True 501 := by
  simp [earlyPaymentDiscountPermitted, applicable]

example : ¬ schoolTaxInterestRate applicable 30 false 0 600 := by
  simp [schoolTaxInterestRate, applicable]

example : schoolTaxInterestRate applicable 31 true 725 725 := by
  simp [schoolTaxInterestRate, applicable]

example : ¬ judicialAccessAuthorization applicable True False True := by
  simp [judicialAccessAuthorization, applicable]

example : ¬ bailiffReturnAfterOpposition applicable True True True 9 := by
  simp [bailiffReturnAfterOpposition, applicable]

example : schoolBoardBidCeiling applicable True True 150 100 50 := by
  simp [schoolBoardBidCeiling, applicable]

example : sharedCorporatePropertyApportionment applicable 40 100 2 5 True := by
  simp [sharedCorporatePropertyApportionment, applicable]

example : ¬ sharedCorporatePropertyApportionment applicable 40 100 0 0 True := by
  simp [sharedCorporatePropertyApportionment, applicable]

example : ¬ surplusOwedToRatepayer ⟨False⟩ True True := by
  simp [surplusOwedToRatepayer]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions401To450
