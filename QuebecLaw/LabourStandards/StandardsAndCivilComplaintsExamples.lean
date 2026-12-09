import QuebecLaw.LabourStandards.StandardsAndCivilComplaints

namespace QuebecLaw.LabourStandards

example : section93StandardOfPublicOrder true false = true := rfl
example : section93ClauseAbsolutelyNull true true true = false := rfl
example : section94MoreAdvantageousTermPermitted true true = true := rfl
example : section95SolidaryDebtors true (.employerContractedWithSubcontractor true) =
    [.employer, .subcontractor, .intermediary] := rfl
example : section95SolidaryDebtors true .placementAgencyContractAndClientUsesEmployeeServices =
    [.personnelPlacementAgency, .clientEnterprise] := rfl
example : section96ClaimSurvivesWithSolidarity true true false = false := rfl
example : section97LabourStandardsContinue .modificationOfJuridicalStructure = true := rfl
example : section97_1PriorDisciplineMayBeConsideredDespiteClause true true false = false := rfl
example : section98CommissionMayClaimUnpaidWage true = true := rfl
example : section99CommissionClaimBasis true 20 3 = some ⟨20, 3⟩ := rfl
example : section101SettlementAbsolutelyNull true true = true := rfl
example : section102ComplaintRouteAvailable true true true (.employeeRightsNonprofit false) =
    false := rfl
example : section102CollectiveRecourseCondition (.subjectToAgreementOrDecree false) = false := rfl
example : section102CollectiveRecourseCondition
    (.section87_1ConditionUnderAgreementOrDecree false true) = true := rfl
example : section103IdentityDisclosureBarApplies true true false = true := rfl
example : section103IdentityDisclosureBarApplies true true true = false := rfl
example : section104InquiryDutyCompliant true false = false := rfl

end QuebecLaw.LabourStandards
