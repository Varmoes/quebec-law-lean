import QuebecLaw.FrenchLanguage.RecognitionAndStateLanguagePolicy

namespace QuebecLaw.FrenchLanguage

example : recognizedBodyMayUseOtherLanguageAloneOrally true false = false := rfl
example : clinicalRecordDocumentLanguagePermitted .english true = false := rfl
example : recognizedSchoolMayUseLanguageOfInstructionAlone true true = true := rfl
example : officeMustRecognizeUponRequest (.municipality 50 100) true = false := by decide
example : officeMustRecognizeUponRequest (.municipality 51 100) true = true := by decide
example : municipalRecognitionWithdrawnByLaw true true true = false := rfl
example : municipalBodyRecognitionWithdrawnByLaw true false = false := rfl
example : officeMustPublishRecognizedBodiesAndInstitutionsList = true := rfl
example : civilAdministrationPromotesFrenchInExternalActions true false true = false := rfl
example : eligibleForQuebecResidentTuition true true true true true true = false := rfl
example : higherEducationMinisterMustSupportFrancophoneStudentMobilityAcrossCanada = true := rfl
example : higherEducationAnnualReportMeetsSection29_8 true true false true = false := rfl
example : highestAdministrativeAuthorityMustTakeNecessaryComplianceMeasures = true := rfl
example : stateLanguagePolicyApplies .parliamentaryInstitution = true := rfl
example : StateLanguagePolicyContents.coversEnumeratedSubjects
    ⟨true, true, true, true, true, false, true, true, true⟩ = false := rfl
example : stateLanguagePolicyDevelopmentConsidersRequiredFactors true true false = false := rfl
example : stateLanguagePolicyReviewIntervalMeetsLimit 11 = false := by decide
example : governmentLanguageComplianceMeasuresApply .parliamentaryInstitution true false =
    false := rfl
example : stateLanguageDirectiveReviewIntervalMeetsLimit 5 = true := by decide
example : networkDirectiveCoversHealthAndSocialServices .santeQuebec = true := rfl
example : stateLanguageDirectiveRoute .municipalBody false = .sendToMinisterAndPublish := rfl
example : stateLanguageDirectiveRoute .parliamentaryInstitution false = .submitToCommissioner :=
  rfl
example : substituteLanguageDirectiveDuty true true = .mustMakeImmediately := rfl
example : section22_3FourthParagraphDoesNotPreventOtherLanguage true false false = true := rfl
example : section22_3FourthParagraphDoesNotPreventOtherLanguage false false true = false := rfl
example : stateLanguageDirectiveAnnualReportingRequired true false = false := rfl
example : ministerMayOrderMunicipalLanguageDirectiveAmendments true true 14 = false := by decide
example : ministerialExemplarityRegulationApplies true true true false = false := rfl
example : recognizedBodyMayDepartFromExemplarityWithoutSubdivisionCompliance true true =
    true := rfl
example : languageExemplaritySection13_1AppliesToRecognizedSchool = false := rfl

end QuebecLaw.FrenchLanguage
