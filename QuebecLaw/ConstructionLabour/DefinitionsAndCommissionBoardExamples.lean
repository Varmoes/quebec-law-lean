import QuebecLaw.ConstructionLabour.DefinitionsAndCommissionBoard

namespace QuebecLaw.ConstructionLabour

example : section1Association .constructionProfessionalUnion true false = false := rfl
example : section1RepresentativeAssociation true true = true := rfl
example : section1ContractorAssociations.length = 5 := rfl
example : section1SectorEmployerAssociation .industrial = .constructionDuQuebec := rfl
example : section1Construction .dredging true false = false := rfl
example : section1Construction .dredging false true = true := rfl
example : section1CollectiveAgreement true true false = false := rfl
example : section1IndependentContractor .otherSpecializedLicence true true true true false =
    false := rfl
example : section1AgriculturalExploitation true false true 3 = false := rfl
example : section1Immigrant false true = true := rfl
example : section1PermanentEmployee true false true 6 = true := rfl
example : section1ResidentialSector true true 85 100 6 = true := rfl
example : section1ResidentialSector true true 85 100 7 = false := rfl
example : section1ResidentialSector true false 85 100 8 = true := rfl
example : section1SectorDefinitionsDetermineActScope = false := rfl
example : section1_1ResilientFloorCoveringAlwaysIncluded true = true := rfl
example : section2CommissionName = "Commission de la construction du Québec" := rfl
example : section3CommissionIsLegalPerson = true := rfl
example : section3PowerAvailable (.acceptGiftLegacyOrLiberality true false) = false := rfl
example : section3_1HeadOfficeComplies true false = false := rfl
example : section3_2BoardCompositionComplies ⟨17, true, 1, 4, 5, 5, true⟩ = true := rfl
example : section3_2ConsultationInvitationComplies 3 false = false := rfl
example : section3_2GovernmentMayAppointAfterAssociationDefault true false = false := rfl
example : section3_2IndependentMember ⟨false, false, true, false, false⟩ = false := rfl
example : section3_2IndependenceDisclosureComplies true true false = false := rfl
example : section3_3AppointmentComplies .chair 5 true false = false := rfl
example : section3_3RenewalPermitted .chair 3 = false := rfl
example : section3_3RenewalPermitted .ceo 3 = true := rfl
example : section3_3_1WomenRepresentationComplies 7 17 = true := rfl
example : section3_3_1WomenRepresentationComplies 6 17 = false := rfl
example : section3_3_2AgeRepresentationComplies [36, 35, 49] = true := rfl
example : section3_3_3DiversityRepresentationComplies false = false := rfl
example : section3_4VacancyAppointmentComplies true = true := rfl
example : section3_5ChairReplacementPermitted true false = false := rfl
example : section3_5OtherMemberInterimReplacementPermitted true true false = false := rfl
example : section3_6CEOResponsibilitiesComply true true false = false := rfl
example : section3_7NonCEOExpenseReimbursement true true = true := rfl
example : section3_8CEOForfeitureApplies true true false = true := rfl
example : section3_8CEOForfeitureApplies true true true = false := rfl
example : section3_8NonCEOConflictComplies .chair true true false true true = false := rfl
example : section3_8NonCEOConflictComplies .other true true false true false = false := rfl
example : section3_8_1DualBoardMembershipProhibited true true true = true := rfl
example : section3_9Quorum 17 9 true = true := rfl
example : section3_9Quorum 16 8 true = false := rfl
example : section3_9ChairMayVote false = false := rfl
example : section3_9_0_1DeputyMinisterOrDelegateParticipates = true := rfl
example : section3_9_0_1DeputyMinisterOrDelegateMayVote = false := rfl
example : section3_9_1RepresentationFailureAloneInvalidatesActDocumentOrDecision = false := rfl

end QuebecLaw.ConstructionLabour
