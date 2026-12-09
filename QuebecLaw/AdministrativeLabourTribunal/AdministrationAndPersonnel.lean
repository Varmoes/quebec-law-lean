namespace QuebecLaw.AdministrativeLabourTribunal

/-- Section 79. Applies to appointment and renewal of administrative office. -/
def tribunalAdministrativeTermMeetsSection79
    (fixedInAppointmentOrRenewalInstrument : Bool) (termYears : Nat) : Bool :=
  fixedInAppointmentOrRenewalInstrument && decide (0 < termYears ∧ termYears ≤ 5)

inductive TribunalAdministrativeOfficeEndGround where
  | relinquishment
  | memberAppointmentEnded
  | removalUnderSection81
  | other

/-- Section 80. -/
def tribunalAdministrativeOfficeMayEndPrematurely :
    TribunalAdministrativeOfficeEndGround → Bool
  | .other => false
  | _ => true

inductive TribunalAdministrativeRemovalGround where
  | lostRequiredLegalQualification
  | councilRecommendation (ministerRequestedInquiry inquiryConcernsOnlyAdministrativeBreach
      applicableInquiryProcedureMet : Bool)
  | other

/-- Section 81. The procedure includes adapted J-3 sections 193–197 and
    the section 74(4) rule concerning constitution of the inquiry committee. -/
def governmentMayRemoveTribunalPresidentOrVicePresident :
    TribunalAdministrativeRemovalGround → Bool
  | .lostRequiredLegalQualification => true
  | .councilRecommendation requested administrative procedures =>
    requested && administrative && procedures
  | .other => false

inductive TribunalPresidentFunction where
  | directPersonnelAndEnsurePerformance
  | fosterMembersParticipationInGuidingPrinciples
  | designateOfficeAdministrator
  | coordinateAndAssignMembersWork
  | overseeEthicalConduct
  | promoteProfessionalDevelopment

/-- Section 82. Duties enumerated here are non-exhaustive. -/
def presidentResponsibleForEnumeratedTribunalFunction (_function : TribunalPresidentFunction) :
    Bool :=
  true

def tribunalMemberMustFollowPresidentsWorkOrdersAndDirectives : Bool := true

inductive TribunalAssignmentContext where
  | initial (atLeastOneDivisionAndRegion : Bool)
  | changedOrTemporary (expeditesTribunalBusiness : Bool)

/-- Section 83. Either permanent or temporary OHS assignment requires an advocate or notary. -/
def presidentsTribunalAssignmentMeetsSection83
    (context : TribunalAssignmentContext)
    (occupationalHealthAndSafetyDivision advocateOrNotary
      membersSpecificKnowledgeAndExperienceConsidered : Bool) : Bool :=
  (!occupationalHealthAndSafetyDivision || advocateOrNotary) &&
    membersSpecificKnowledgeAndExperienceConsidered && match context with
    | .initial suitable | .changedOrTemporary suitable => suitable

/-- Section 84. Full-time assessors advise members on medical, professional or
    technical questions in the occupational health and safety division. -/
def presidentMustAppointFullTimeOccupationalHealthAssessors : Bool := true

def presidentMayAppointOutsidePartTimeOrTemporaryAssessorAndSetFees
    (expeditesOccupationalHealthAndSafetyDivisionBusiness personOutsideTribunalPersonnel : Bool) :
    Bool :=
  expeditesOccupationalHealthAndSafetyDivisionBusiness && personOutsideTribunalPersonnel

/-- Section 85. -/
def presidentAppointsTribunalConciliatorsToAssistAgreement : Bool := true

inductive LabourRelationsOfficerStatutoryFunction where
  | attemptAgreement
  | ascertainRepresentativenessOrCertificationRight
  | investigateSection12Contravention
  | surveyOrResearchCertificationOrFreedomOfAssociation

/-- Section 86. For inquiries or research, the coded own-initiative route
    requires a matter already referred to the officer. -/
def labourRelationsOfficerMayExerciseSection86Function
    (role : LabourRelationsOfficerStatutoryFunction)
    (appointedByPresident presidentRequested actingOnOwnInitiativeInReferredMatter : Bool) :
    Bool :=
  appointedByPresident && match role with
    | .attemptAgreement | .ascertainRepresentativenessOrCertificationRight => true
    | _ => presidentRequested || actingOnOwnInitiativeInReferredMatter

/-- Section 87. -/
def presidentAppointsChapterV_1InvestigatorsOrAgreementAssistants : Bool := true

inductive ConcurrentTribunalPersonnelOffice where
  | conciliator
  | labourRelationsOfficer
  | chapterV_1InvestigatorOrAgreementAssistant

/-- Section 88. The enumeration reflects the specific scope of sections 85–87. -/
def tribunalPersonnelMayHoldOfficesConcurrently
    (_first _second : ConcurrentTribunalPersonnelOffice) : Bool := true

def tribunalPersonnelMustPerformOtherPresidentialAssignments
    (_office : ConcurrentTribunalPersonnelOffice) (functionEntrustedByPresident : Bool) : Bool :=
  functionEntrustedByPresident

/-- Section 88.1. Applies from its publisher date of 1 October 2026 once the section is operative. -/
def presidentMustAppointPublicServiceActSection125_1Investigators : Bool := true

def publicServiceInvestigatorMakesRecommendationsInReport
    (appointedUnderSection88_1 recommendationsApplicable : Bool) : Bool :=
  appointedUnderSection88_1 && recommendationsApplicable

inductive TribunalPersonnelEthicsRole where
  | assessor
  | conciliator
  | labourRelationsOfficer
  | investigator

/-- Section 89. The President establishes and oversees the code and Tribunal publishes it. -/
def tribunalPersonnelEthicsCodeRequirementsMet (_role : TribunalPersonnelEthicsRole)
    (establishedByPresident presidentOverseesCompliance madePublicByTribunal : Bool) : Bool :=
  establishedByPresident && presidentOverseesCompliance && madePublicByTribunal

inductive TribunalPresidentialDelegate where
  | vicePresident
  | memberAdministeringRegionalOffice
  | other

/-- Section 90. Either all or some presidential functions may be delegated. -/
def presidentMayDelegateTribunalPowersAndDuties : TribunalPresidentialDelegate → Bool
  | .other => false
  | _ => true

/-- Section 91. -/
def tribunalVicePresidentAdministrativeRoleComplies
    (assistsAndAdvisesPresident administrativeFunctionsPerformedUnderPresident : Bool) : Bool :=
  assistsAndAdvisesPresident && administrativeFunctionsPerformedUnderPresident

inductive TribunalAgreementCounterparty where
  | personAssociationPartnershipOrBody
  | quebecGovernmentDepartmentOrBody
  | otherGovernmentInternationalOrganizationOrTheirBody
  | other

/-- Section 92. -/
def tribunalMayMakeAgreementWith
    (counterparty : TribunalAgreementCounterparty) (applicableLegislationPermits : Bool) : Bool :=
  match counterparty with
  | .personAssociationPartnershipOrBody | .quebecGovernmentDepartmentOrBody => true
  | .otherGovernmentInternationalOrganizationOrTheirBody => applicableLegislationPermits
  | .other => false

/-- Sections 93–94. The secretary is included among personnel subject to public-service appointment. -/
def tribunalPersonnelAppointmentMeetsPublicServiceAct (appointedUnderPublicServiceAct : Bool) :
    Bool :=
  appointedUnderPublicServiceAct

def tribunalSecretaryHasCustodyOfRecords : Bool := true

inductive TribunalDocumentSignatory where
  | president
  | vicePresident
  | secretary
  | designatedByPresident
  | other

/-- Section 95. The original must be signed, or a copy certified by the authorized person. -/
def tribunalDocumentAuthentic
    (emanatesFromTribunal originalSignedOrCopyCertified : Bool)
    (signatory : TribunalDocumentSignatory) : Bool :=
  emanatesFromTribunal && originalSignedOrCopyCertified && match signatory with
    | .other => false
    | _ => true

/-- Section 96. -/
def partyMustRetrieveFiledTribunalMaterials
    (matterTerminated partyProducedExhibitOrFiledDocument : Bool) : Bool :=
  matterTerminated && partyProducedExhibitOrFiledDocument

def unclaimedTribunalMaterialsMayBeDestroyed
    (notRetrieved yearExpiredFromFinalDecisionOrTerminatingProceeding presidentDecidedOtherwise :
      Bool) : Bool :=
  notRetrieved && yearExpiredFromFinalDecisionOrTerminatingProceeding &&
    !presidentDecidedOtherwise

/-- Section 97. -/
def administrativeLabourTribunalFundEstablishedForTribunalActivities : Bool := true

end QuebecLaw.AdministrativeLabourTribunal
