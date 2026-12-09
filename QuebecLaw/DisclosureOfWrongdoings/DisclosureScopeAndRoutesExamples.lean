import QuebecLaw.DisclosureOfWrongdoings.DisclosureScopeAndRoutes

namespace QuebecLaw.DisclosureOfWrongdoings

example : section2IsPublicBody (some .constructionCommission) = true := rfl
example : section3AppliesToAssembly true false = false := rfl
example : section3_1RoleHolder .healthGovernanceScheduleTwoInstitution .ethicsAndIntegrityOfficer =
    some .section18Designee := rfl
example : section3_1RoleHolder .healthGovernanceContractedPrivateInstitution
    .ethicsAndIntegrityOfficer = none := rfl
example : section4IsClassifiedWrongdoing (some (.directingOrCounselling
    .seriousEthicsOrConductBreach)) = true := rfl
example : section5DisclosureExcluded ⟨false, false, false, true, false, false, false⟩ =
    true := rfl
example : section5DisclosureExcluded ⟨false, false, false, true, true, false, false⟩ =
    false := rfl
example : section6Recipients true true false = [.publicProtector, .commissionMunicipale] := rfl
example : section6Recipients true true true = [.ethicsCommissioner] := rfl
example : section7MayMakeEmergencyPublicDisclosure ⟨true, true, true, some .policeForce, false⟩ =
    true := rfl
example : section7MayMakeEmergencyPublicDisclosure ⟨true, true, true, none, false⟩ =
    false := rfl
example : section7MayMakeEmergencyPublicDisclosure
    ⟨true, true, true, some .antiCorruptionCommissioner, true⟩ = false := rfl
example : section8StatutoryCommunicationPermissionApplies .discloses true true
    [.confidentialityOrLoyaltyDuty] = true := rfl
example : section8StatutoryCommunicationPermissionApplies .cooperatesWithDisclosureAudit true true
    [.accessActSection33] = false := rfl
example : section8StatutoryCommunicationPermissionApplies .cooperatesWithDisclosureInvestigation
    true true [.lawyerOrNotaryClientProfessionalSecrecy] = false := rfl

end QuebecLaw.DisclosureOfWrongdoings
