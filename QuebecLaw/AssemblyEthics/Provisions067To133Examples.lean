import QuebecLaw.AssemblyEthics.Provisions067To133

namespace QuebecLaw.AssemblyEthics.Provisions067To133

example : actingEthicsCommissioner True True True 6 := by
  simp [actingEthicsCommissioner]

example : ¬ actingEthicsCommissioner True True True 7 := by
  simp [actingEthicsCommissioner]

example : formerMemberInquiryAuthority True False True := by
  simp [formerMemberInquiryAuthority]

example : ¬ formerMemberInquiryAuthority True False False := by
  simp [formerMemberInquiryAuthority]

example : formerMemberRecordDisposition True True True False 60 := by
  simp [formerMemberRecordDisposition]

example : formerMemberRecordDisposition True True False True 60 := by
  simp [formerMemberRecordDisposition]

example : ¬ ethicsAdvisoryOpinionSafeHarbor True True True False := by
  simp [ethicsAdvisoryOpinionSafeHarbor]

example : assemblySanctionAdoption True True True 84 125 := by
  simp [assemblySanctionAdoption]

example : ¬ assemblySanctionAdoption True True True 83 125 := by
  simp [assemblySanctionAdoption]

example : ¬ transitionalAssemblyStaffEthics True True True := by
  simp [transitionalAssemblyStaffEthics]

example : jurisconsultReceiptStart True true 20110701 := by
  simp [jurisconsultReceiptStart]

example : ¬ jurisconsultReceiptStart True false 20110701 := by
  simp [jurisconsultReceiptStart]

end QuebecLaw.AssemblyEthics.Provisions067To133
