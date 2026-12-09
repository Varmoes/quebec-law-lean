import QuebecLaw.CourtsOfJustice.JudicialPensionIndexingAndTransfers

namespace QuebecLaw.CourtsOfJustice.JudicialPensionIndexingAndTransfers

example : protectedFraction 50 true := by simp [protectedFraction]

example : protectedFraction 100 false := by simp [protectedFraction]

example : ¬ decisionContest 91 True False := by simp [decisionContest]

example : decisionContest 90 True False := by simp [decisionContest]

example : formerPartnerPartition 12 50 100 True True True := by
  simp [formerPartnerPartition]

example : ¬ formerPartnerPartition 12 51 100 True True True := by
  simp [formerPartnerPartition]

end QuebecLaw.CourtsOfJustice.JudicialPensionIndexingAndTransfers
