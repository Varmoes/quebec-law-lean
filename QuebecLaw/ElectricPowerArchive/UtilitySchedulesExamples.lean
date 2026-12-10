import QuebecLaw.ElectricPowerArchive.UtilitySchedules

namespace QuebecLaw.ElectricPowerArchive

example : ¬ utilityConsolidationRepeals True True True .masterElectricians 32 True := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

example : utilityConsolidationRepeals True True True .masterElectricians 32 False := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

example : ¬ utilityConsolidationRepeals True True True .buildingEnergy1983 25 False := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

example : utilityConsolidationRepeals True True True .buildingEnergy1983 26 False := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

example : ¬ utilityConsolidationRepeals True True True .buildingEnergy1981 27 False := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

example : ¬ utilityConsolidationRepeals True True True .electricityComplaints 34 False := by
  simp [utilityConsolidationRepeals, utilityRepealCovers]

end QuebecLaw.ElectricPowerArchive
