import QuebecLaw.CitiesAndTowns.Provisions001To035

namespace QuebecLaw.CitiesAndTowns.Provisions001To035

example : citiesAndTownsActApplies False False False False False True := by
  simp [citiesAndTownsActApplies]

example : ¬ post1979Pre1996ConstitutionWindow 19960508 := by
  simp [post1979Pre1996ConstitutionWindow]

example : ¬ charterRepealPetitionAdmissible True True True False := by
  simp [charterRepealPetitionAdmissible]

example : largeMunicipalityRuleAppliesUnderSixOne True False True False 99999 := by
  simp [largeMunicipalityRuleAppliesUnderSixOne]

example : ¬ largeMunicipalityRuleAppliesUnderSixOne True False True True 99999 := by
  simp [largeMunicipalityRuleAppliesUnderSixOne]

example : largeMunicipalityRuleAppliesUnderSixOne True False True True 100000 := by
  simp [largeMunicipalityRuleAppliesUnderSixOne]

example : ¬ populationExitNoticeCompliant True True False := by
  simp [populationExitNoticeCompliant]

example : ¬ alternateSignatureCompliant True True True False := by
  simp [alternateSignatureCompliant]

example : ¬ omittedFormalityCanGroundChallenge True True False False := by
  simp [omittedFormalityCanGroundChallenge]

example : ¬ defaultDutyPenaltyGate True True False False 5001 := by
  simp [defaultDutyPenaltyGate]

example : municipalSuretyMinisterApprovalGate True False 20 100 := by
  simp [municipalSuretyMinisterApprovalGate]

example : ¬ municipalSuretyMinisterApprovalGate True False 21 100 := by
  simp [municipalSuretyMinisterApprovalGate]

end QuebecLaw.CitiesAndTowns.Provisions001To035
