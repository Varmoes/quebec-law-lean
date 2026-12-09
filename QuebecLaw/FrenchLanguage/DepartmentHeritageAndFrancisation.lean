namespace QuebecLaw.FrenchLanguage

/-- Section 156.11. -/
def deputyMinisterHasMinisterialAuthority (exercisingDeputysFunctions : Bool) : Bool :=
  exercisingDeputysFunctions

/-- Section 156.12. -/
def deputyMinisterDelegationMeetsSection156_12
    (givenByDeputyMinister inWriting exerciseWithinSpecifiedExtent
      delegateIsPublicServantOrPositionHolder : Bool) : Bool :=
  givenByDeputyMinister && inWriting && exerciseWithinSpecifiedExtent &&
    delegateIsPublicServantOrPositionHolder

def deputyMinisterSubdelegationMeetsSection156_12
    (delegationValid authorizedInDelegationInstrument functionSpecified
      subdelegateIsIdentifiedPublicServantOrPositionHolder : Bool) : Bool :=
  delegationValid && authorizedInDelegationInstrument && functionSpecified &&
    subdelegateIsIdentifiedPublicServantOrPositionHolder

/-- Section 156.13. -/
def departmentPersonnelAppointmentMeetsSection156_13
    (publicServantNeededForMinistersFunctions appointedUnderPublicServiceAct : Bool) : Bool :=
  publicServantNeededForMinistersFunctions && appointedUnderPublicServiceAct

def ministerMustDeterminePublicServantsDuties
    (dutiesDeterminedByLaw dutiesDeterminedByGovernment : Bool) : Bool :=
  !dutiesDeterminedByLaw && !dutiesDeterminedByGovernment

inductive FrenchLanguageDepartmentSigner where
  | minister
  | deputyMinister
  | personnelMember (withinAuthorityFixedByRegulation : Bool)
  | positionHolder (withinAuthorityFixedByRegulation : Bool)
  | other

/-- Section 156.14. Authority conferred directly on a departmental document. -/
def ministerialSignatureGivesDepartmentalDocumentAuthority
    (documentEmanatesFromDepartment : Bool) (signer : FrenchLanguageDepartmentSigner) : Bool :=
  documentEmanatesFromDepartment && match signer with
    | .minister | .deputyMinister => true
    | _ => false

def FrenchLanguageDepartmentSigner.meetsAttributionRequirement :
    FrenchLanguageDepartmentSigner → Bool
  | .minister | .deputyMinister => true
  | .personnelMember authorized | .positionHolder authorized => authorized
  | .other => false

/-- Section 156.15. A technology-based signature requires regulatory permission. -/
def automatedOrTechnologySignaturePermitted
    (ministerialRegulationAllows regulatoryConditionsMet : Bool) : Bool :=
  ministerialRegulationAllows && regulatoryConditionsMet

/-- Section 156.16. The signer may sign the document or certify the copy true. -/
def frenchLanguageDepartmentDocumentAuthentic
    (emanatesFromDepartmentOrFormsPartOfRecords signedOrCertifiedTrue : Bool)
    (signer : FrenchLanguageDepartmentSigner) : Bool :=
  emanatesFromDepartmentOrFormsPartOfRecords && signedOrCertifiedTrue &&
    signer.meetsAttributionRequirement

/-- Section 156.17. -/
def managementReportMeetsSection156_17
    (tabledInNationalAssembly attachedToActImplementationReport : Bool) : Bool :=
  tabledInNationalAssembly && attachedToActImplementationReport

/-- Section 156.18. -/
def ministerMayDesignateFrancophoneLinguisticHeritage
    (elementCoveredBySection156_2SecondParagraph considersAppropriate : Bool) : Bool :=
  elementCoveredBySection156_2SecondParagraph && considersAppropriate

def ministerMustEnsureContinuousPublicAccessToHeritage (elementDesignated : Bool) : Bool :=
  elementDesignated

structure LinguisticHeritageDesignationNotice where
  signedByMinister : Bool
  describesElement : Bool
  statesReasons : Bool
  publishedInOfficialGazette : Bool

/-- Section 156.19. A valid designation takes effect on the publication date. -/
def LinguisticHeritageDesignationNotice.takesEffect
    (notice : LinguisticHeritageDesignationNotice) : Bool :=
  notice.signedByMinister && notice.describesElement && notice.statesReasons &&
    notice.publishedInOfficialGazette

/-- Section 156.20. -/
def designatedHeritageRegistrarMeetsPersonnelRequirement
    (isDepartmentPersonnel designatedByMinister : Bool) : Bool :=
  isDepartmentPersonnel && designatedByMinister

def alternateHeritageRegistrarMayExerciseFunctions
    (isDepartmentPersonnel designatedByMinister registrarAbsentOrUnable : Bool) : Bool :=
  designatedHeritageRegistrarMeetsPersonnelRequirement isDepartmentPersonnel designatedByMinister &&
    registrarAbsentOrUnable

def heritageRegistrarMustMaintainRegister : Bool := true
def heritageRegistrarMustEnterElementAndNoticeDescription (ministerDesignatedElement : Bool) :
    Bool :=
  ministerDesignatedElement

def heritageRegistrarMustIssueCertifiedExtract
    (requesterInterested regulatedFeesPaid : Bool) : Bool :=
  requesterInterested && regulatedFeesPaid

/-- Section 156.21. -/
def heritageRegisterCertifiedExtractAuthentic (certifiedExtractIssuedByRegistrar : Bool) : Bool :=
  certifiedExtractIssuedByRegistrar

def heritageRegistrarSignedCopyProvesExistencePossessionAndEqualsOriginal
    (copySignedByRegistrar : Bool) : Bool :=
  copySignedByRegistrar

def heritageRegistrarSignaturePresumed (documentPurportsToBearRegistrarsSignature : Bool) : Bool :=
  documentPurportsToBearRegistrarsSignature

/-- Section 156.22. -/
def ministerMustContributeToKnowledgeOfFrancophoneLinguisticHeritage : Bool := true

def ministerSetsHeritageInventoryMethods
    (governsPreparationRecordingAndDissemination : Bool) : Bool :=
  governsPreparationRecordingAndDissemination

/-- Section 156.23. -/
def francisationQuebecEstablishedWithinImmigrationFrancisationIntegrationMinistry : Bool :=
  true

inductive FrancisationQuebecAudience where
  | domiciledInQuebec (notSubjectToCompulsorySchoolAttendance : Bool)
  | consideringSettlingInQuebec
  | personWithinEnterprise
  | other

/-- Section 156.24. For these audiences Francisation Québec is the sole
    government access point for French learning services. -/
def FrancisationQuebecAudience.covered : FrancisationQuebecAudience → Bool
  | .domiciledInQuebec exemptFromAttendance => exemptFromAttendance
  | .consideringSettlingInQuebec | .personWithinEnterprise => true
  | .other => false

def francisationQuebecMustEnsureProvincewideServicesAndEstablishOffices : Bool := true

def francisationQuebecMayServeOnEducationalPremises
    (collegeOrUniversityInstructionOffered institutionMadePremisesAvailable : Bool) : Bool :=
  collegeOrUniversityInstructionOffered && institutionMadePremisesAvailable

def francisationQuebecLearningFeePermitted
    (feeRequiredByFrancisationQuebec moderateFee : Bool) : Bool :=
  !feeRequiredByFrancisationQuebec || moderateFee

inductive FrancisationQuebecFunction where
  | coordinateAndOfferClassroomWorkplaceAndOnlineServices
  | specifyRegistrationClassificationEvaluationAndAccountability
  | developWithOfficeAndImplementSection149EnterpriseServices
  | developProgramsMaterialsAndToolsForCoveredQuebecResidents
  | facilitateFrenchLearningByChildrenWithChildcareMinister
  | developAndImplementOpportunitiesToParticipateInFrench
  | other

/-- Section 156.25. Enumeration is non-exhaustive. -/
def FrancisationQuebecFunction.enumeratedInSection156_25 : FrancisationQuebecFunction → Bool
  | .other => false
  | _ => true

/-- Section 156.26. -/
def enterpriseMayRequestFrancisationQuebecServicesOnOwnInitiative
    (wishesToImprovePersonnelFrenchProficiency : Bool) : Bool :=
  wishesToImprovePersonnelFrenchProficiency

end QuebecLaw.FrenchLanguage
