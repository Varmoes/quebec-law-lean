import QuebecLaw.AdministrativeLabourTribunal.MemberTenureAndEthics

namespace QuebecLaw.AdministrativeLabourTribunal

example : ¬ TermRenewal.adverseRecommendationProceduralConditions
    ⟨True, True, True, False⟩ := by simp [TermRenewal.adverseRecommendationProceduralConditions]

example : ¬ renewalCommitteeCandidateEligible False True := by
  simp [renewalCommitteeCandidateEligible]

example : renewalCommitteeExpenseReimbursement True True := by
  simp [renewalCommitteeExpenseReimbursement]

example : employmentRegulationCommencementDay 100 none = 115 := rfl
example : employmentRegulationCommencementDay 100 (some 130) = 130 := rfl

example : ¬ fixedRemunerationReductionAllowed False True := by
  simp [fixedRemunerationReductionAllowed]

example : ¬ publicServiceActInapplicableToMemberMatter True False := by
  simp [publicServiceActInapplicableToMemberMatter]

example : memberOathRecipient true = .courtOfQuebecJudge := rfl

example : EthicsCodeContents.requiredContent ⟨True, True, True, False, False, False⟩ := by
  simp [EthicsCodeContents.requiredContent]

example : ¬ prohibitedEnterpriseInterest True True True True := by
  simp [prohibitedEnterpriseInterest]

example : ¬ fullTimeMemberOutsideActivityAllowed .teaching False True := by
  simp [fullTimeMemberOutsideActivityAllowed]

example : ¬ memberResignationNotice True True True False := by
  simp [memberResignationNotice]

example : ¬ MemberInquiryCommittee.qualifies ⟨True, True, False, False, True, False⟩ := by
  simp [MemberInquiryCommittee.qualifies]

example : removalFromMemberOffice True False False := by simp [removalFromMemberOffice]

example : ¬ supernumeraryContinuation True True True True True True := by
  simp [supernumeraryContinuation]

example : anotherTemporaryReplacement True True True := by simp [anotherTemporaryReplacement]

end QuebecLaw.AdministrativeLabourTribunal
