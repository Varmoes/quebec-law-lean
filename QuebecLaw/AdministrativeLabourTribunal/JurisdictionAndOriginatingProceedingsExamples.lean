import QuebecLaw.AdministrativeLabourTribunal.JurisdictionAndOriginatingProceedings

namespace QuebecLaw.AdministrativeLabourTribunal

example : section1TribunalName = "Tribunal administratif du travail" := rfl
example : section1ExclusiveJurisdiction true true = false := rfl
example : section1IncludedMatter .contestation true false = true := rfl
example : section2MemberStatus false false true = true := rfl
example : section3OfficeArrangementComplies true true false true = false := rfl
example : section3AdditionalRegionalOfficePermitted false = false := rfl
example : section4Divisions.length = 5 := rfl
example : section5LabourRelationsDivisionCovers true true = false := rfl
example : section6OccupationalHealthAndSafetyDivisionCovers .occupationalHealth48_0_6 = true := rfl
example : section7EssentialServicesDivisionCovers .labourCodeChapterV_1_1 = true := rfl
example : section8ConstructionDivisionCovers .constructionLabour93Paragraph3 = true := rfl
example : section8ConstructionDivisionCovers .occupationalHealth176_0_0_4 = true := rfl
example : section8_1PublicServiceDivisionCovers .labourStandards81_20_1 = true := rfl
example : section8_2PublicServiceInquiryFunctionApplies true = true := rfl
example : section8_3RecordsOfficeManagesGrievance true false = false := rfl
example : section9MayDecideLawOrFact true = true := rfl
example : section9SummaryRejectionOrConditionsPermitted false = false := rfl
example : section9MayDeclineMeritsForArbitration .labourCodeSection16 true = false := rfl
example : section9MayDeclineMeritsForArbitration .otherLabourStandards true = true := rfl
example : section9FilingPermittedUnderRestriction true true false = false := rfl
example : section9ReviewDispositionPermitted true .renderDecisionOrOrderThatShouldHaveBeenMade false =
    false := rfl
example : section9RatificationPermitted false = false := rfl
example : section9NameOmissionPermitted true false = false := rfl
example : section10InquiryCommissionPowersAndImmunity false false true = true := rfl
example : section10ImprisonmentPower = false := rfl
example : section11FilingVenueComplies .workerDomiciledInQuebec true false true = false := rfl
example : section11FilingVenueComplies .workerDomiciledOutsideQuebec true false true = true := rfl
example : section11FilingVenueComplies .noWorkerParty true false true = true := rfl
example : section12OriginatingPleadingComplies true false true = false := rfl
example : section13TribunalDeliveryComplies true true false = false := rfl
example : section13CommissionRecordDeliveryComplies 20 true = true := rfl
example : section13CommissionRecordDeliveryComplies 21 true = false := rfl
example : section13CommissionInterventionConfersPartyStatus true false true = false := rfl
example : section13_1RecordRestricted true true false false = true := rfl
example : section13_1RecordRestricted true false true false = false := rfl
example : section13_1AccessRestrictionSatisfied true false = false := rfl
example : section13_1ConfidentialityAndDestructionComply true true true false = false := rfl
example : section14DefectNeedNotPreventAcceptance true = true := rfl
example : section15ExtensionOrReliefPermitted true false = false := rfl
example : section16AdaptedCivilProcedureNoticeRulesApply true = true := rfl
example : section17NotificationComplies false = false := rfl
example : section18StayForCommissionActionPermitted true true true = false := rfl
example : section18TribunalHearsAsOriginalDecisionContestation true true = true := rfl

end QuebecLaw.AdministrativeLabourTribunal
