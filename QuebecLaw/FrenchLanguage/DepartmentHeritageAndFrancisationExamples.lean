import QuebecLaw.FrenchLanguage.DepartmentHeritageAndFrancisation

namespace QuebecLaw.FrenchLanguage

example : deputyMinisterHasMinisterialAuthority false = false := rfl
example : deputyMinisterDelegationMeetsSection156_12 true false true true = false := rfl
example : deputyMinisterSubdelegationMeetsSection156_12 true true true false = false := rfl
example : ministerMustDeterminePublicServantsDuties false true = false := rfl
example : ministerialSignatureGivesDepartmentalDocumentAuthority true .deputyMinister = true :=
  rfl
example : FrenchLanguageDepartmentSigner.meetsAttributionRequirement (.positionHolder false) =
    false := rfl
example : automatedOrTechnologySignaturePermitted true false = false := rfl
example : frenchLanguageDepartmentDocumentAuthentic true true (.personnelMember true) =
    true := rfl
example : managementReportMeetsSection156_17 true false = false := rfl
example : ministerMayDesignateFrancophoneLinguisticHeritage true false = false := rfl
example : LinguisticHeritageDesignationNotice.takesEffect ⟨true, true, true, false⟩ =
    false := rfl
example : alternateHeritageRegistrarMayExerciseFunctions true true false = false := rfl
example : heritageRegistrarMustIssueCertifiedExtract true true = true := rfl
example : heritageRegistrarSignaturePresumed true = true := rfl
example : ministerSetsHeritageInventoryMethods true = true := rfl
example : francisationQuebecEstablishedWithinImmigrationFrancisationIntegrationMinistry = true :=
  rfl
example : FrancisationQuebecAudience.covered (.domiciledInQuebec false) = false := rfl
example : FrancisationQuebecAudience.covered .consideringSettlingInQuebec = true := rfl
example : francisationQuebecLearningFeePermitted true false = false := rfl
example : FrancisationQuebecFunction.enumeratedInSection156_25
    .developWithOfficeAndImplementSection149EnterpriseServices = true := rfl
example : enterpriseMayRequestFrancisationQuebecServicesOnOwnInitiative true = true := rfl

end QuebecLaw.FrenchLanguage
