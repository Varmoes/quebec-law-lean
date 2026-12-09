import QuebecLaw.ConstructionLabour.OffencesRegulationAndDisclosure

namespace QuebecLaw.ConstructionLabour

example : section120ResidualFine false true true false true = none := rfl
example : section120ResidualFine true false false false false = some (1500, 7500) := rfl
example : section121InquiryRequired false = false := rfl
example : section122CivilPrescriptionMonths true = 6 := rfl
example : section122ReprisalOffence true true true false = false := rfl
example : section122PunitiveWageMonths true true = 3 := rfl
example : section122CommissionWageReimbursementRequired true = true := rfl
example : section122_2RepeatedFineRange 2 (500, 2500) = some (1000, 5000) := rfl
example : section122_2RepeatedFineRange 4 (500, 2500) = some (1500, 7500) := rfl
example : section123ArbitratorPayRegulationConsultationRequired = true := rfl
example : section123IntergovernmentalRegulationSubjectToSections8And17 = false := rfl
example : section123_1TradeTasksReviewIntervalYears = 5 := rfl
example : section123_2GovernmentSubstituteRegulationAvailable true false = false := rfl
example : section123_3CommissionMayAdoptAfterConsultation true 29 = false := by decide
example : section123_3CommissionMayAdoptAfterConsultation true 30 = true := by decide
example : section123_4ConstructionInformationTransferRequired true true true false = false := rfl
example : section123_4_1AgreementMayAuthorizePersonalInformationExchange true false = false := rfl
example : section123_4_2CommissionMustCollectAndUpdateContractingData true = true := rfl
example : section123_4_3ProsecutorMustProvideConvictionInformation true false = false := rfl
example : section123_4_4CommissionMustCommunicateContractorInformation true true = true := rfl
example : section123_4_5ConstructionIncidentReportRequired true true true false = false := rfl
example : section123_5DisclosureAuthorized true false true = false := rfl
example : section123_6CivilImmunity false true = false := rfl
example : section123_7ReprisalProhibited false true = true := rfl
example : section123_7ReprisalPresumed false true = false := rfl
example : section123_8CommissionMustProtectConfidentiality true = true := rfl
example : section123_8AccessOrRectificationAvailableForCommunicatedInformation = false := rfl

end QuebecLaw.ConstructionLabour
