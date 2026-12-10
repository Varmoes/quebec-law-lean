import QuebecLaw.HistoricalForestryCorporation.Provisions001To041

namespace QuebecLaw.HistoricalForestryCorporation.Provisions001To041

private def verified : HistoricalContext := ⟨fun _ => True⟩
private def unverified : HistoricalContext := ⟨fun _ => False⟩

example : mandatorySubscription verified 1980 1250000 12500 True True := by
  simp [mandatorySubscription, verified]
example : ¬ mandatorySubscription verified 1981 1250000 12500 True True := by
  simp [mandatorySubscription, verified]
example : subscriptionAmount .secondSpecialProject = (30000000, 300000) := rfl
example : ¬ subscriptionApplicable verified .firstSpecialProject True False True := by
  simp [subscriptionApplicable]
example : boardComposition verified True 8 := by simp [boardComposition, verified]
example : ¬ boardComposition verified True 9 := by simp [boardComposition]
example : boardDomicileRequirement verified 6 9 := by simp [boardDomicileRequirement, verified]
example : ¬ boardDomicileRequirement verified 5 9 := by simp [boardDomicileRequirement]
example : ¬ qualifiesAsControlledEntity False 50 100 := by simp [qualifiesAsControlledEntity]
example : qualifiesAsControlledEntity False 51 100 := by simp [qualifiesAsControlledEntity]
example : mayMakeAgreement verified .sharingQuebecExpertise True True False := by
  simp [mayMakeAgreement, verified]
example : ¬ mayMakeAgreement verified .sharingQuebecExpertise True False False := by
  simp [mayMakeAgreement]
example : ¬ companiesActRuleExcluded unverified 158 := by simp [companiesActRuleExcluded, unverified]

end QuebecLaw.HistoricalForestryCorporation.Provisions001To041
