import QuebecLaw.JamesBayLandRegime.Provisions001To045

namespace QuebecLaw.JamesBayLandRegime.Provisions001To045

example : ¬ headOfficeLocationAllowed True True True False := by
  simp [headOfficeLocationAllowed]

example : ¬ boardCompositionCompliant 3 True True False := by
  simp [boardCompositionCompliant]

example : ¬ memberDecisionApprovalRequired True True 60 := by
  simp [memberDecisionApprovalRequired]

example : memberDecisionApprovalRequired True True 61 := by
  simp [memberDecisionApprovalRequired]

example : memberApprovalBylawRatified True 13 20 := by
  simp [memberApprovalBylawRatified]

example : ¬ memberApprovalBylawRatified True 12 20 := by
  simp [memberApprovalBylawRatified]

example : dissolutionRecipient .inuit = .makivikCorporation := rfl

example : ¬ temporaryTransferDeedInForce True True True True := by
  simp [temporaryTransferDeedInForce]

example : nonBeneficiaryRightsTreatedAsIb True True 61 := by
  simp [nonBeneficiaryRightsTreatedAsIb]

example : categoryIAreaCompliant 55440 False True False False := by
  simp [categoryIAreaCompliant]

example : ¬ categoryIAreaCompliant 55442 True True True False := by
  simp [categoryIAreaCompliant]

example : ¬ waterRightsGrantAllowed True True True False := by
  simp [waterRightsGrantAllowed]

example : ¬ servitudeMoneyCompensationDue True True True := by
  simp [servitudeMoneyCompensationDue]

example : ¬ statutorilyDirectBenefit False True False := by
  simp [statutorilyDirectBenefit]

end QuebecLaw.JamesBayLandRegime.Provisions001To045
