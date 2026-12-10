import QuebecLaw.MunicipalAffairsMinistry.Provisions001To028

namespace QuebecLaw.MunicipalAffairsMinistry.Provisions001To028

example : ¬ deputyDelegationCompliant True False True True := by
  simp [deputyDelegationCompliant]

example : ¬ subdelegationCompliant True True False := by
  simp [subdelegationCompliant]

example : trainingParticipationReportCompliant True True 30 := by
  simp [trainingParticipationReportCompliant]

example : ¬ trainingParticipationReportCompliant True True 31 := by
  simp [trainingParticipationReportCompliant]

example : ¬ trainingSuspensionAvailable True True := by
  simp [trainingSuspensionAvailable]

example : ¬ suspensionCanContinueOnReelection True False := by
  simp [suspensionCanContinueOnReelection]

example : municipalInstructionWithinPower False False True := by
  simp [municipalInstructionWithinPower]

example : ¬ municipalFundsMayBeWithheld False True := by
  simp [municipalFundsMayBeWithheld]

example : ¬ verificationOfficeEntryWithinPower True True False True := by
  simp [verificationOfficeEntryWithinPower]

example : ¬ designatedPersonStatutoryReviewBar True True True := by
  simp [designatedPersonStatutoryReviewBar]

example : ¬ designationIdentificationCompliant True True True False := by
  simp [designationIdentificationCompliant]

example : ¬ montrealMeasurePriorOpinionCompliant True True False := by
  simp [montrealMeasurePriorOpinionCompliant]

end QuebecLaw.MunicipalAffairsMinistry.Provisions001To028
