import QuebecLaw.FinancialSector.TribunalMemberRecruitment

namespace QuebecLaw.FinancialSector.TribunalMemberRecruitment

example : ¬ TribunalRepresentative.eligible (.otherMember False) := by simp [TribunalRepresentative.eligible]

example : ¬ withdrawalRequired False False False True True False := by
  simp [withdrawalRequired]

example : withdrawalRequired False False False True True True := by
  simp [withdrawalRequired]

example : committeeFeeEntitlement .chair 2 500 False False := by
  simp [committeeFeeEntitlement, CommitteeRole.feePerHalfDay]

example : ¬ candidateNoticeCompliant False True False := by simp [candidateNoticeCompliant]

example : ¬ consultationSupportedByWording .en True .other := by
  simp [consultationSupportedByWording]

end QuebecLaw.FinancialSector.TribunalMemberRecruitment
