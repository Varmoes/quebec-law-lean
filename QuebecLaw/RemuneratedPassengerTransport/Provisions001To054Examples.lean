import QuebecLaw.RemuneratedPassengerTransport.Provisions001To054

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions001To054

example : ¬ passengerTransportByAutomobile True True True True := by
  simp [passengerTransportByAutomobile]
example : remuneratedTransportQualificationGate True True False False := by
  simp [remuneratedTransportQualificationGate]
example : ¬ remuneratedTransportQualificationGate True False True False := by
  simp [remuneratedTransportQualificationGate]
example : listedDriverJudicialRecordGate True True False False False := by
  simp [listedDriverJudicialRecordGate]
example : ¬ listedDriverJudicialRecordGate True False True True True := by
  simp [listedDriverJudicialRecordGate]
example : ¬ driverRefusalPriorNoticeGate True 14 := by simp [driverRefusalPriorNoticeGate]
example : geolocationRecognitionInterval True 5 := by simp [geolocationRecognitionInterval]
example : ¬ geolocationRecognitionInterval True 6 := by simp [geolocationRecognitionInterval]
example : ¬ systemMayOperate True False True := by simp [systemMayOperate]
example : systemMayOperate False False True := by simp [systemMayOperate]
example : ¬ physicalDriverIdentificationDocumentRequired True True := by
  simp [physicalDriverIdentificationDocumentRequired]

end QuebecLaw.RemuneratedPassengerTransport.Provisions001To054
