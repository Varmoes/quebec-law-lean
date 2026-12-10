import QuebecLaw.HistoricalDisasterProtection.Provisions001To064

namespace QuebecLaw.HistoricalDisasterProtection.Provisions001To064

example : provincialEmergencyDecreeDurationCompliant True true True True False 30 := by
  simp [provincialEmergencyDecreeDurationCompliant]

example : ¬ provincialEmergencyDecreeDurationCompliant True false True True True 3 := by
  simp [provincialEmergencyDecreeDurationCompliant]

example : ¬ archivedMunicipalEmergencyDecreeGate True False True True True True 24 := by
  simp [archivedMunicipalEmergencyDecreeGate]

example : ¬ archivedMunicipalEmergencyExtensionGate True False True True true True 30 := by
  simp [archivedMunicipalEmergencyExtensionGate]

example : ¬ archivedMinisterialTakeoverAvailable True False True True := by
  simp [archivedMinisterialTakeoverAvailable]

example : ¬ emergencyPropertyRequisitionGate True True True False True False := by
  simp [emergencyPropertyRequisitionGate]

example : ¬ governmentEmergencyDecreeTablingTimely True True 4 := by
  simp [governmentEmergencyDecreeTablingTimely]

example : ¬ archivedMayorEmergencySpendingGate True False True True := by
  simp [archivedMayorEmergencySpendingGate]

example : ¬ contraventionOrIncitementFineWithinCap True True true 1001 := by
  simp [contraventionOrIncitementFineWithinCap]

example : ¬ priorCivilProtectionAgreementContinues False True False := by
  simp [priorCivilProtectionAgreementContinues]

end QuebecLaw.HistoricalDisasterProtection.Provisions001To064
