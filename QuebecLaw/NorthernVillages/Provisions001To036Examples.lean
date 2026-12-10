import QuebecLaw.NorthernVillages.Provisions001To036

namespace QuebecLaw.NorthernVillages.Provisions001To036

example : ¬ populationOrderEffectiveDate 10 11 (some 12) := by
  simp [populationOrderEffectiveDate]
example : ¬ substituteSignatureCompliant True True True True False := by
  simp [substituteSignatureCompliant]
example : omittedFormalityCanSupportChallenge True False True := by
  simp [omittedFormalityCanSupportChallenge]
example : ¬ villageErectionEligible True True True True False := by
  simp [villageErectionEligible]
example : ¬ monthlyAlienationNoticeRequired True False 1000000 := by
  simp [monthlyAlienationNoticeRequired]
example : monthlyAlienationNoticeRequired True False 1000001 := by
  simp [monthlyAlienationNoticeRequired]
example : ¬ longCommitmentBindingGate False False 37 := by
  simp [longCommitmentBindingGate]
example : councilCandidateEligible True True False True 35 := by
  simp [councilCandidateEligible]
example : waterPoliceJurisdiction True False 1500 4000 := by
  simp [waterPoliceJurisdiction]
example : ¬ waterPoliceJurisdiction True False 1501 4000 := by
  simp [waterPoliceJurisdiction]
example : ¬ councillorCountBylawInForce 6 10 20 True := by
  simp [councillorCountBylawInForce]
example : officeVacantForLateOath False True := by simp [officeVacantForLateOath]
example : ¬ originalTermExpired True False True := by simp [originalTermExpired]

end QuebecLaw.NorthernVillages.Provisions001To036
