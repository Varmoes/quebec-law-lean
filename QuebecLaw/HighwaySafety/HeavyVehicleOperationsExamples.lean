import QuebecLaw.HighwaySafety.HeavyVehicleOperations

namespace QuebecLaw.HighwaySafety.HeavyVehicleOperations

example : ¬ paperRecordsReturnCompliant 15 True := by simp [paperRecordsReturnCompliant]

example : ¬ offenceAttributableToOwnerOrOperator True True True := by
  simp [offenceAttributableToOwnerOrOperator]

example : ¬ crossingDesignationCompliant True True True False True := by
  simp [crossingDesignationCompliant]

example : ¬ examinationAppointmentAllowed True True True True := by
  simp [examinationAppointmentAllowed]

example : ¬ permitChangeOrWithdrawalPermitted False True True := by
  simp [permitChangeOrWithdrawalPermitted]

example : heavyVehicleEquipmentFineApplies .ownerOrOperatorSection441 True 900 := by
  simp [heavyVehicleEquipmentFineApplies, EquipmentOffenceCategory.amount,
    RegulationsFineBand.includes, RegulationsFineBand.bounds]

example : ¬ unreportedDefectFineApplies true True 200 := by
  simp [unreportedDefectFineApplies, RegulationsFineBand.includes, RegulationsFineBand.bounds]

end QuebecLaw.HighwaySafety.HeavyVehicleOperations
