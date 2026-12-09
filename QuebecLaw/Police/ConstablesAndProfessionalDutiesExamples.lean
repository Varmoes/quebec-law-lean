import QuebecLaw.Police.ConstablesAndProfessionalDuties

namespace QuebecLaw.Police

example : constableMissionCoversStatutoryOrMunicipalOffence false = false := rfl
example : constableHasPeaceOfficerStatus true = true := rfl
example : ministerConstableDeedContentsComply true true false true = false := rfl
example : municipalEmergencyConstableAppointmentAvailable true true 8 = false := by decide
example : municipalAnnualConstableAppointmentAvailable true false 4 = false := by decide
example : constableAppointmentCopyAndOathAttestationMustBeSentWithoutDelay = true := rfl
example : ministerMayDismissSpecialConstable false true = true := rfl
example : constableCredentialProductionRequired true false = false := rfl
example : policeIdentificationAndEquipmentRegulationTopics.length = 4 := rfl
example : policeAwardRegulationTopics.length = 4 := rfl
example : policeRecordRegulationTopics.length = 3 := rfl
example : section115PoliceHiringRequirementsMet false true true false false true true = true := rfl
example : section115PoliceHiringRequirementsMet false true true false true false false = false := rfl
example : section116OccupationalQualificationsMayBePrescribed false true = false := rfl
example : managerialPoliceOutsideActivityViolation true false true false true = false := rfl
example : section117ImmediateDirectorMeasuresRequired true false = false := rfl
example : policeOutsideActivityDisclosureRequired false true = true := rfl
example : policeConvictionDismissal true .hybrid true = .notRequiredBySection119 := rfl
example : policeConvictionDismissal true .indictmentOnly true = .automatic := rfl
example : policeOrConstableMustReportConviction true = true := rfl
example : policeOfficerCommonReputeSufficientProof = true := rfl
example : policePoliticalDisciplinaryRestrictionApplies false true true true false = false := rfl
example : policePoliticalLeaveAvailable true false = false := rfl
example : policePoliticalLeaveEndsDaysAfterReceiptOfEarlyCessationNotice = 15 := rfl
example : policeOtherPoliticalLeaveUsesAdaptedElectionAct true = true := rfl
example : policePoliticalChapterPreservesEthicsAndDisciplinaryRules = true := rfl
example : policeCrossBorderOfficerSubjectToChapterProvision false = false := rfl

end QuebecLaw.Police
