import QuebecLaw.Securities.MisrepresentationAndCivilActions

namespace QuebecLaw.Securities.MisrepresentationAndCivilActions

example : ¬ prospectusDamagesDefence True True False := by simp [prospectusDamagesDefence]
example : bidDamagesDefence True False True := by simp [bidDamagesDefence]

example : ¬ forwardLookingInformationDefence True True True True False := by
  simp [forwardLookingInformationDefence]

example : ¬ secondaryMarketDivisionApplies True True False True False True False True False := by
  simp [secondaryMarketDivisionApplies]

example : secondaryMarketDivisionApplies True False True False True True False False False := by
  simp [secondaryMarketDivisionApplies]

example : ¬ authorizationApplicationComplies 9 True True True True := by
  simp [authorizationApplicationComplies]

example : ¬ inSecondaryMarketActionWindow 10 20 (some 20) := by
  simp [inSecondaryMarketActionWindow]

example : inSecondaryMarketActionWindow 10 20 none := by simp [inSecondaryMarketActionWindow]

example : additionalMisrepresentationProofSatisfied True False False False False := by
  simp [additionalMisrepresentationProofSatisfied]

end QuebecLaw.Securities.MisrepresentationAndCivilActions
