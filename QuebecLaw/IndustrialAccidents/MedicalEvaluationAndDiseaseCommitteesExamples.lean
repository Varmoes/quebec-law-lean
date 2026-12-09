import QuebecLaw.IndustrialAccidents.MedicalEvaluationAndDiseaseCommittees

namespace QuebecLaw.IndustrialAccidents

example : section217TransmissionCompliant ⟨true, false, true⟩ = false := rfl
example : section218DesignationValid true true false false 2 = false := rfl
example : section218DesignationNotificationCompliant true = true := rfl
example : section220RecordStudyCompliant true = true := rfl
example : section220MayExamineOrRequestMedicalMaterial true = true := rfl
example : section220WorkerRequestRequiresExamination true = true := rfl
example : section221OpinionCompliant true true false = false := rfl
example : section221ConsolidationOpinionCompliant true true false true = true := rfl
example : section221MayExpressConsolidationDate false = false := rfl
example : section222OpinionCompliant 31 true = false := rfl
example : section223GoodFaithProtection true false = false := rfl
example : section224TreatingProfessionalFindingsBind true true true = false := rfl
example : section224_1BindingSource true true false none = some .bureauMember := rfl
example : section224_1BindingSource false true false none = some .commissionDesignatedProfessional :=
  rfl
example : section224_1BindingSource false false true (some .bureauMember) = some .bureauMember := rfl
example : section224_1CommissionMustFileOpinionOrReport true = true := rfl
example : section225NoRemunerationForWorkPerformed false true = true := rfl
example : section226LungClaimReferralTimely true 10 = true := rfl
example : section227CommitteesAndCompositionCompliant 3 3 true = false := rfl
example : section228AppointmentCompliant true false true = false := rfl
example : section228ContinuesAfterTerm true false = true := rfl
example : section229LungRecordTransmissionCompliant .other 9 true = false := rfl
example : section230StudyAndExamTimely 21 true true = false := rfl
example : section230OnRecordOpinionAvailable true false false = false := rfl
example : section230OnRecordOpinionAvailable false false true = true := rfl
example : section230LungReportCompliant 20 true true false = false := rfl
example : section231ReferralCompliant true true true false = false := rfl
example : section231SpecialCommitteeOpinionCompliant true true 20 = true := rfl
example : section232GoodFaithProtection true true = true := rfl
example : section233LungSpecialCommitteeFindingsBind true false = false := rfl
example : section233_0_1LungCommitteeFundingCompliant true false = false := rfl
example : section233_1ReferralRequired true true false = false := rfl
example : section233_1ReferralRequired true false true = false := rfl
example : section233_1ReferralTimely 10 = true := rfl
example : section233_2CompositionAndAppointmentCompliant ⟨true, true, true, false, true, true, true⟩ =
    false := rfl
example : section233_2GovernmentMayFormMultiple true = true := rfl
example : section233_3AppointmentTermYears = 4 := rfl
example : section233_3ContinuesAfterTerm true false = true := rfl
example : section233_4OncologicalRecordTransmissionCompliant .santeQuebec 10 true = true := rfl
example : section233_5StudyAndExamTimely 40 true true = true := rfl
example : section233_5OnRecordOpinionAvailable true true false = true := rfl
example : section233_5ReportCompliant ⟨20, true, true, true, false, true⟩ = false := rfl
example : section233_5ReportCompliant ⟨20, true, false, false, true, true⟩ = true := rfl
example : section233_6GoodFaithProtection true true = true := rfl
example : section233_7OncologicalCommitteeFindingsBind true true = true := rfl
example : section233_8OncologicalCommitteeFundingCompliant false true = false := rfl

end QuebecLaw.IndustrialAccidents
