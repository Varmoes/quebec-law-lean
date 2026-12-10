import QuebecLaw.RemuneratedPassengerTransport.Provisions055To108

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions055To108

example : minorVehicleDefectRepairIntervalSatisfied True 48 := by
  simp [minorVehicleDefectRepairIntervalSatisfied]
example : ¬ minorVehicleDefectRepairIntervalSatisfied True 49 := by
  simp [minorVehicleDefectRepairIntervalSatisfied]
example : registeredTripOriginAllowed True False True := by simp [registeredTripOriginAllowed]
example : ¬ dispatcherMustRegisterBeforeService True True := by simp [dispatcherMustRegisterBeforeService]
example : ¬ alternativeTechnologyFareGate True True False := by simp [alternativeTechnologyFareGate]
example : ¬ publicPassengerTripTechnologyAvailable False True False := by
  simp [publicPassengerTripTechnologyAvailable]

end QuebecLaw.RemuneratedPassengerTransport.Provisions055To108
