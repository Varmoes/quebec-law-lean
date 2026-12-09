namespace QuebecLaw.Police

inductive PoliceLegacyReference where
  | policeOrganizationAct | formerPoliceAct | policeInstitute
  deriving DecidableEq

inductive PoliceSuccessorReference where
  | currentActOrCorrespondingProvision | nationalPoliceSchool
  deriving DecidableEq

def policeSuccessorReference (legacy : PoliceLegacyReference) (contextIndicatesOtherwise : Bool) :
    Option PoliceSuccessorReference :=
  if contextIndicatesOtherwise then none
  else
    match legacy with
    | .policeOrganizationAct | .formerPoliceAct => some .currentActOrCorrespondingProvision
    | .policeInstitute => some .nationalPoliceSchool

def nationalPoliceSchoolSucceedsToPoliceInstituteRightsAndObligations : Bool := true

def formerPoliceInstituteExecutiveContinues (incumbentDirectorGeneralOrAssistantOnAugust31_2000
    termExpired : Bool) : Bool :=
  incumbentDirectorGeneralOrAssistantOnAugust31_2000 && !termExpired

def formerPoliceInstituteOtherBoardTermsEnd : Nat × Nat × Nat := (2000, 9, 1)

def policeInstitutePersonnelTransferWithoutFormality (personnelOnAugust31_2000 : Bool) : Bool :=
  personnelOnAugust31_2000

def policeInstituteFundingTransfersToSchool (qualifyingAppropriation
    contributionForFiscalYear2000_2001 : Bool) : Bool :=
  qualifyingAppropriation || contributionForFiscalYear2000_2001

def formerSection79_1ConstableTransitionsToOfficer (coveredConstableEmployedJune15_2000
    asOfJune16_2000OrLater : Bool) : Bool :=
  coveredConstableEmployedJune15_2000 && asOfJune16_2000OrLater

def formerPoliceTrainingQualificationDeemed (employedOfficerOnJune15_2000
    heldInstituteAttestationOnJune15_2000 asOfOctober1_2000OrLater : Bool) : Bool :=
  (employedOfficerOnJune15_2000 || heldInstituteAttestationOnJune15_2000) &&
    asOfOctober1_2000OrLater

def section116RegulationMayIncludeTransition (officerEmployedAtRegulationCommencement : Bool) :
    Bool :=
  officerEmployedAtRegulationCommencement

def legacyPoliceIncompatibilityMustBeRegularizedPromptly (officerInIncompatibleSituationJune16_2000 :
    Bool) : Bool :=
  officerInIncompatibleSituationJune16_2000

def formerPoliceSection57RegulationContinues (successorGovernmentOrderMade : Bool) : Bool :=
  !successorGovernmentOrderMade

def policeSchoolSection24ApprovalSubstitutesForGovernmentConditions
    (governmentApproved withinTransitionEndingJune20_2001 : Bool) : Bool :=
  governmentApproved && withinTransitionEndingJune20_2001

def formerNaskapiPoliceProvisionsContinue (qualifyingNaskapiPoliceForce
    successorProvisionsApplicableByOrder : Bool) : Bool :=
  qualifyingNaskapiPoliceForce && !successorProvisionsApplicableByOrder

def continuingPoliceOrganizationProvisions : List String :=
  ["251", "252", "253", "254", "262", "262.1", "262.2"]

end QuebecLaw.Police
