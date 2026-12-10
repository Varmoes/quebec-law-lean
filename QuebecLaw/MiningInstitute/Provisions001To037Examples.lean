import QuebecLaw.MiningInstitute.Provisions001To037

namespace QuebecLaw.MiningInstitute.Provisions001To037

example : ¬ nationalMiningInstituteEstablished ⟨False⟩ := by
  simp [nationalMiningInstituteEstablished]

example : boardNumericalCompositionSatisfied ⟨True⟩ 18 14 8 1 := by
  simp [boardNumericalCompositionSatisfied]

example : ¬ minimumBoardMeetingsAndQuorumSatisfied ⟨True⟩ 4 18 9 := by
  simp [minimumBoardMeetingsAndQuorumSatisfied]

example : annualReportTablingDeadlineSatisfied ⟨True⟩ false 80 30 := by
  simp [annualReportTablingDeadlineSatisfied]

end QuebecLaw.MiningInstitute.Provisions001To037
