import QuebecLaw.Insurers.PenalAndTransitionalRules

namespace QuebecLaw.Insurers.PenalAndTransitionalRules

example : directorOrOfficerFineBoundsCAD 1000 5000 = (2000, 10000) := rfl
example : ¬ principalPresumedLiable True True := by simp [principalPresumedLiable]
example : convertedLicenceStatus true true = some .revokedButNotFinal := rfl
example : forumForLegacySection366Proceeding false = .financialMarketsAdministrativeTribunal := rfl
example : minimumParticipatingProfitPerMille 250000000 = 900 := rfl
example : minimumParticipatingProfitPerMille 250000001 = 925 := rfl
example : minimumParticipatingProfitPerMille 1000000001 = 975 := rfl
example : sideAccountLimitSatisfied 125 100 := by unfold sideAccountLimitSatisfied; decide
example : ¬ sideAccountRuleApplies 20210602 True True := by simp [sideAccountRuleApplies]
example : administeringBody = .authority := rfl

end QuebecLaw.Insurers.PenalAndTransitionalRules
