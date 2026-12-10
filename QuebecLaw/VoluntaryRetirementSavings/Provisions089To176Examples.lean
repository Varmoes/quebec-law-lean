import QuebecLaw.VoluntaryRetirementSavings.Provisions089To176

namespace QuebecLaw.VoluntaryRetirementSavings.Provisions089To176

example : minimumSpousalFundPension 60 100 := by
  simp [minimumSpousalFundPension]

example : ¬ minimumSpousalFundPension 59 100 := by
  simp [minimumSpousalFundPension]

example : ¬ deFactoPartitionGate True True True 51 := by
  simp [deFactoPartitionGate]

example : ordinaryOffsetCapTwelfths 100 1000 = 600 := rfl
example : ordinaryOffsetCapTwelfths 100 350 = 350 := rfl
example : employerOffenceFineRange true = (1200, 2400) := rfl

example : ¬ tribunalChallengeGate True True 31 := by
  simp [tribunalChallengeGate]

example : ¬ inApplicableEdition False (liquidationExtensionGrounds True False) := by
  simp [inApplicableEdition]

end QuebecLaw.VoluntaryRetirementSavings.Provisions089To176
