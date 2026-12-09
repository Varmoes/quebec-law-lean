import QuebecLaw.LabourCode.SectorRelationsAndArbitrationReferral

namespace QuebecLaw.LabourCode

example : section111_23DeemedEmployerRuleApplies false true = false := rfl
example : section111_23LoggingOperatorDeemedEmployer true true true false = false := rfl
example : section111_23IntegrationAccordCompliance true true true false = false := rfl
example : section111_23TribunalDesignationRoute true false true true false = false := rfl
example : section111_24AgreementExpiry true 900 800 = some 800 := by decide
example : section111_24TransferRuleApplies true 45 none = false := rfl
example : section111_25MeetingBarred true = true := rfl
example : section111_26LoggingAccessRequired true true true true = false := rfl
example : section111_27FarmingChapterApplies true 2 = true := by decide
example : section111_27FarmingChapterApplies true 3 = false := by decide
example : section111_28ReasonableOpportunityRequired true false = false := rfl
example : section111_29ConsiderationRelevant .frequencyAndRepetitiveness = true := rfl
example : section111_30RepresentationHandlingComplies .written true false true = false := rfl
example : section111_30RepresentationHandlingComplies .verbal true false true = true := rfl
example : section111_31FarmingHousingAccessRequired true true false = false := rfl
example : section111_32MayFileWithTribunal .employersAssociation true = true := rfl
example : section111_32_1ChapterApplies .ambulanceOrHealthCommunicationCentre = false := by decide
example : section111_32_2MinisterMayRefer true true false = false := rfl
example : section111_32_2CessationAndSection59Start true 50 = some 50 := rfl
example : section111_32_3ConsultationTimely 11 = false := by decide
example : section111_32_3AppointmentRoute false = .exOfficioUnderSection77SecondParagraph := rfl
example : section111_32_4AwardRespectsPartiesAgreement true true = false := rfl
example : section111_32_5LabourCodeSectionApplies 77 none = false := by decide
example : section111_32_5LabourCodeSectionApplies 91 (some 1) = true := rfl
example : section111_32_5MunicipalActSectionApplies true 30 = true := by decide
example : section111_33SupplementalPowerAvailable .selectRedressConsideringConduct true true =
    false := rfl

end QuebecLaw.LabourCode
