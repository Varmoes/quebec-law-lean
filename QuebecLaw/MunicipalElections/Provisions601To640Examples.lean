import QuebecLaw.MunicipalElections.Provisions601To640

namespace QuebecLaw.MunicipalElections.Provisions601To640

example : ¬ departingAgentTransferCompliant True True True 11 := by
  simp [departingAgentTransferCompliant]
example : ¬ leadershipContributionCompliant True True False True 20000 := by
  simp [leadershipContributionCompliant]
example : additionalSelfContributionAllowed True True 80000 := by
  simp [additionalSelfContributionAllowed]
example : leadershipRallyExcessHundredths 4 100 = 100 := rfl
example : ¬ candidateExpenseClaimTimely True True False 60 := by
  simp [candidateExpenseClaimTimely]
example : ¬ leadershipShortfallContributionCollectionAllowed True True True False 24 := by
  simp [leadershipShortfallContributionCollectionAllowed]
example : ¬ partyLeadershipReturnCompliant True True True 121 := by
  simp [partyLeadershipReturnCompliant]
example : ¬ treasurerCopyTransmissionDue True True True 5000 := by
  simp [treasurerCopyTransmissionDue]
example : partyDefaultTarget false true = .lastMayoralCandidate := rfl
example : ¬ independentDefaultAttendanceLost True True False 9 := by
  simp [independentDefaultAttendanceLost]
example : ¬ postDeadlineCorrectionAllowed True True True False True := by
  simp [postDeadlineCorrectionAllowed]
example : annualizedAttendanceDeduction 3 1000 30 := by
  simp [annualizedAttendanceDeduction,
    QuebecLaw.MunicipalElections.Provisions361To400.provisionalAttendanceDeduction]

end QuebecLaw.MunicipalElections.Provisions601To640
