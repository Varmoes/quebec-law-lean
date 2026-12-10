import QuebecLaw.CitiesAndTowns.Provisions106To140

namespace QuebecLaw.CitiesAndTowns.Provisions106To140

example : ¬ MayorInformationDuty55 True False True False := by simp [MayorInformationDuty55]
example : ActingMayorPowers56 True True True False := by simp [ActingMayorPowers56]
example : ¬ MayoralProvisionApplies57_1 52 True True False := by simp [MayoralProvisionApplies57_1]
example : MayoralProvisionApplies57_1 53 True True False := by simp [MayoralProvisionApplies57_1]
example : ¬ HistoricPensionEligibility66 50000 12 19741213 True True True := by
  simp [HistoricPensionEligibility66]
example : AnnualPensionDollars66 8 = 5000 := rfl
example : ¬ NoncomplianceFine69 True 41 := by simp [NoncomplianceFine69]
example : ¬ CommitteeReportEffective70 True True False := by simp [CommitteeReportEffective70]
example : ExecutiveCommitteeCreation70_1 12 8 12 True := by simp [ExecutiveCommitteeCreation70_1]
example : ¬ ExecutiveCommitteeCreation70_1 12 7 12 True := by simp [ExecutiveCommitteeCreation70_1]
example : ¬ ExecutiveCommitteeComposition70_2 5 True True := by
  simp [ExecutiveCommitteeComposition70_2]

end QuebecLaw.CitiesAndTowns.Provisions106To140
