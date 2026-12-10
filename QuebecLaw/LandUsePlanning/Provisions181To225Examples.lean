import QuebecLaw.LandUsePlanning.Provisions181To225

open QuebecLaw.LandUsePlanning.Provisions181To225

example : quebecMetropolitanCouncilVote 8 12 2 3 3 4 ∧
    ¬ quebecMetropolitanCouncilVote 8 12 2 3 2 4 := by
  unfold quebecMetropolitanCouncilVote
  decide

example : ¬ interimResolutionProhibitionAvailable True False False True False False := by
  unfold interimResolutionProhibitionAvailable
  decide

example : ¬ governmentPolicyOpinionComplies 45 True True False True := by
  unfold governmentPolicyOpinionComplies
  decide

example : interimResolutionExpiryDay true (some 151) none = 151 := rfl

example : interimResolutionExpiryDay true none (some 195) = 195 := rfl

example : revisedCountyPlanInterimBylawExpiry (some 42) (some 53) = some 53 := rfl

example : ¬ jointCommissionVote 8 4 4 4 ∧ jointCommissionVote 8 5 5 3 := by
  unfold jointCommissionVote
  decide

example : jointCommissionResponseDays .s5614 = 60 := rfl
