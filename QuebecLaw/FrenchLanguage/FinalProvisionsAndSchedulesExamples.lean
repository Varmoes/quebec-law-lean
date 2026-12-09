import QuebecLaw.FrenchLanguage.FinalProvisionsAndSchedules

namespace QuebecLaw.FrenchLanguage

example : section209CommencementDate .section13 = 19800103 := rfl
example : section209PendingProceedingUnaffected .section11 true = true := rfl
example : section209PendingProceedingUnaffected .section58 true = false := rfl
example : section209SubjectToSection211 .section34 = true := rfl
example : section210SignSubjectToTransition .billboard true 19740731 = false := by decide
example : section210SignSubjectToTransition .illuminatedSign true 19740730 = true := by decide
example : section211AdjustmentDeadline true = some 19810901 := rfl
example : section212ResponsibleMinister 156 (some 23) = .ministerOfImmigrationFrancizationAndIntegration :=
  by decide
example : section212ResponsibleMinister 156 (some 27) = .ministerOfFrenchLanguage := by decide
example : section213AppliesToGovernment = true := rfl
example : section213_1QuebecCharterProvisionInDeclaration 38 = true := by decide
example : section213_1QuebecCharterProvisionInDeclaration 39 = false := by decide
example : section214ConstitutionAct1982ProvisionInDeclaration 2 = true := by decide
example : section214ConstitutionAct1982ProvisionInDeclaration 6 = false := by decide
example : scheduleOneGovernmentBodyBasisQualifies (.capitalStockFromConsolidatedRevenueFund 2 4)
    = true := by decide
example : scheduleOneGovernmentBodyBasisQualifies (.listedInNationalCoordinationActScheduleOne true)
    = false := rfl
example : scheduleOneCivilAdministrationClassification
    .santeQuebecConcernsHealthGovernanceActInstitution false false =
      some .healthAndSocialServicesNetworkBody := rfl
example : scheduleOneCivilAdministrationClassification (.nationalAssemblyActivity true) false false
    = none := rfl
example : scheduleOneCivilAdministrationClassification
    (.governmentBody .staffAppointedUnderPublicServiceAct) true false = none := rfl
example : scheduleOneSemipublicClassification (.publicUtilityListedTypeOrTransportAuthorization .airShipBusOrRailTransport true)
    = false := rfl
example : scheduleTwoOathCommitmentsSatisfied ⟨true, true, true, false⟩ = false := rfl
example : repealScheduleAppliesToFormerSection (.originalRevision true) true 229 = false := by decide
example : repealScheduleAppliesToFormerSection (.june1979Update true) true 208 = true := by decide
example : repealScheduleAppliesToFormerSection (.june1979Update true) true 13 = false := by decide

end QuebecLaw.FrenchLanguage
