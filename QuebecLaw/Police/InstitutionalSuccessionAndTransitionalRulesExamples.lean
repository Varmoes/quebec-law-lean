import QuebecLaw.Police.InstitutionalSuccessionAndTransitionalRules

namespace QuebecLaw.Police

example : policeSuccessorReference .policeInstitute false = some .nationalPoliceSchool := rfl
example : policeSuccessorReference .formerPoliceAct true = none := rfl
example : nationalPoliceSchoolSucceedsToPoliceInstituteRightsAndObligations = true := rfl
example : formerPoliceInstituteExecutiveContinues true true = false := rfl
example : formerPoliceInstituteOtherBoardTermsEnd = (2000, 9, 1) := rfl
example : policeInstitutePersonnelTransferWithoutFormality true = true := rfl
example : policeInstituteFundingTransfersToSchool false true = true := rfl
example : formerSection79_1ConstableTransitionsToOfficer true false = false := rfl
example : formerPoliceTrainingQualificationDeemed false true true = true := rfl
example : section116RegulationMayIncludeTransition false = false := rfl
example : legacyPoliceIncompatibilityMustBeRegularizedPromptly true = true := rfl
example : formerPoliceSection57RegulationContinues true = false := rfl
example : policeSchoolSection24ApprovalSubstitutesForGovernmentConditions true false = false := rfl
example : formerNaskapiPoliceProvisionsContinue true false = true := rfl
example : continuingPoliceOrganizationProvisions.contains "262.2" = true := by decide
example : continuingPoliceOrganizationProvisions.contains "262.3" = false := by decide

end QuebecLaw.Police
