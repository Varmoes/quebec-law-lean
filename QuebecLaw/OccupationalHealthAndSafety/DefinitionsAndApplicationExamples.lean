import QuebecLaw.OccupationalHealthAndSafety.DefinitionsAndApplication

namespace QuebecLaw.OccupationalHealthAndSafety

example : section1DefaultDefinitionsApply true = false := rfl
example : section1DefinitionReferences .healthAndSafetyCommittee = ["S-2.1 ss. 68, 68.1, 68.2, 82"] := rfl
example : section1IsAgreement .governmentRegulationGivingEffectToAgreement = true := rfl
example : section1IsDecree false true = true := rfl
example : section1IsConstructionSite .employerLodgingEatingOrRecreationForConstructionWorkers = true := rfl
example : section1IsContaminant .microorganism true false = false := rfl
example : section1IsDangerousSubstance false true = true := rfl
example : section1IsHazardousProduct true false = false := rfl
example : section1IsEmployer false true = true := rfl
example : section1IsEmployersAssociation true false = false := rfl
example : section1IsEstablishment true true false = false := rfl
example : section1IsOccupationalHealthProvider .ergonomist true = true := rfl
example : section1IsPrincipalContractor true false = false := rfl
example : section1IsRadiation true false = true := rfl
example : section1IsSexualViolence false true false = true := rfl
example : section1IsUnionAssociation true true = true := rfl
example : section1IsWorker true false (.directorOrOfficer true false) = false := rfl
example : section1IsWorker false true .ordinary = true := rfl
example : section1IsWorkplace true = true := rfl
example : Section2Participant.workersAssociation ∈ section2Participants := by decide
example : section2ObjectMet true = true := rfl
example : section3SourceEliminationDutyCompliant true true = false := rfl
example : section4AgreementOrDecreeTermAbsolutelyNull true true true = false := rfl
example : section5ConstructionBarApplies .collectiveAgreement true = true := rfl
example : section5_1TeleworkProvisionApplies true true = false := rfl
example : section6GovernmentCoverage .stateMandataryAgency = true := rfl
example : section7WorkerAndSpecifiedEmployerObligationsApply ⟨true, true, false, true⟩ = false := rfl
example : Section7EmployerObligationSubject.equipment ∈ section7EmployerObligationSubjects := by decide
example : section8WorkerObligationsApply .employer true = true := rfl
example : section8_0_1NonApplication true .section172 = true := rfl
example : section8_1OccupationalHealthRulesPrevail true = true := rfl
example : section8_2SpecialPlanAgreementConditions true true true true false = false := rfl
example : section8_3AgreementPrevails true true true = false := rfl
example : section8_4GovernmentMayRegulate true false = false := rfl
example : section8_5TablingTimely .resumptionIfNotSitting 30 = true := rfl
example : section8_5TablingTimely .signatureWhileAssemblySitting 31 = false := rfl
example : section8_5CommitteeMustExamine true = true := rfl
example : section8_6PostingCompliant true true false = false := rfl
example : section8_7CommissionMayEnterAdministrativeAgreement true true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
