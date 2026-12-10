import QuebecLaw.ElectedMunicipalPension.Provisions083To164

namespace QuebecLaw.ElectedMunicipalPension.Provisions083To164

private def verified : Applicability := ⟨True, True⟩
private def unknownScope : Applicability := ⟨True, False⟩

example : regionalRedemptionApplication verified 90 True True True False := by
  simp [regionalRedemptionApplication, Applicability.verified, verified]
example : ¬ regionalRedemptionApplication verified 91 True True True False := by
  simp [regionalRedemptionApplication, Applicability.verified, verified]
example : committeeQuorum verified 2 2 True := by
  simp [committeeQuorum, Applicability.verified, verified]
example : ¬ committeeQuorum verified 3 1 True := by
  simp [committeeQuorum, Applicability.verified, verified]
example : ¬ committeeQuorum unknownScope 2 2 True := by
  simp [committeeQuorum, Applicability.verified, unknownScope]
example : ¬ chairVotingPower verified True True := by
  simp [chairVotingPower, Applicability.verified, verified]
example : proportionalSurplusShare verified 30 120 400 100 := by
  simp [proportionalSurplusShare, Applicability.verified, verified]
example : provisionalContribution verified 214 100 False := by
  simp [provisionalContribution, Applicability.verified, verified]
example : ¬ provisionalContribution verified 214 100 True := by
  simp [provisionalContribution, Applicability.verified, verified]

end QuebecLaw.ElectedMunicipalPension.Provisions083To164
