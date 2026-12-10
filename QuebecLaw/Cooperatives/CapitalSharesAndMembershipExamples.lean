import QuebecLaw.Cooperatives.CapitalSharesAndMembership

namespace QuebecLaw.Cooperatives.CapitalSharesAndMembership

example : ¬ headOfficeMove33 True True False := by simp [headOfficeMove33]
example : financialBar38 False False True := by simp [financialBar38]
example : ¬ presumedResignation381 True False 4 := by simp [presumedResignation381]
example : ¬ shareholderCapacityShield3821 True True := by simp [shareholderCapacityShield3821]
example : ¬ qualifyingShareConfiscation43 True True 1 := by simp [qualifyingShareConfiscation43]
example : defaultClassVote46 2 3 := by simp [defaultClassVote46]
example : ¬ defaultClassVote46 0 0 := by simp [defaultClassVote46]
example : ¬ prematurePreferredEntitlement48 3 := by simp [prematurePreferredEntitlement48]
example : preferredShareConfers49 .meetingNotice = false := rfl
example : membershipConditions51 True False True True False True := by simp [membershipConditions51]
example : minorDeemedAdultForMembership511 True 14 := by simp [minorDeemedAdultForMembership511]
example : auxiliaryRuleApplies521 False False "224.1" := by
  simp [auxiliaryRuleApplies521, auxiliaryReferenceList521]

end QuebecLaw.Cooperatives.CapitalSharesAndMembership
