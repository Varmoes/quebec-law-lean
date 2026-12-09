import QuebecLaw.Police.PoliceInternalDisciplineAndDuties

namespace QuebecLaw.Police

example : section256MinisterMayMakeByLaw true = true := rfl
example : section257GovernmentMustMakeDisciplineRegulation (.montrealPolice false) = false := rfl
example : section258InfluenceOrFavourSanctionsReflectWording .french true true false = true := rfl
example : section258InfluenceOrFavourSanctionsReflectWording .english true true false = false := rfl
example : section258AdditionalSanctionBarred true true true false = true := rfl
example : section258AdditionalSanctionBarred true true true true = false := rfl
example : section260DutyToInformDirector .possibleCriminalOffence true true = false := rfl
example : section260DutyToInformDirector
    (.possibleEthicsBreachAffectingRightsEnforcementOrPublicSafety false) true false = false := rfl
example : section261RetaliatoryConductProhibited .conspiracy true = true := rfl
example : section262UseOfStatementAgainstWitnessBarred true true = false := rfl
example : section263InvestigatorWarningsComply true true false = false := rfl
example : section263_1UniformAndEquipmentRequirementsMet ⟨true, true, true, true, false, true⟩
    (.competentAuthorization false) = false := rfl
example : section263_1UniformAndEquipmentRequirementsMet ⟨true, true, true, true, false, true⟩
    .applicableLegislativeExemption = true := rfl
example : section263_3MustSendOffenceReportToProsecutorWithoutDelay
    .competentAuthorityForSpecialConstable true = true := rfl
example : section263_4PrioritiesAndGuidelinesComply .bandCouncil true true true true =
    false := rfl
example : section263_5MustRefuseCommunicationOrConfirmation .forceMember true = true := rfl

end QuebecLaw.Police
