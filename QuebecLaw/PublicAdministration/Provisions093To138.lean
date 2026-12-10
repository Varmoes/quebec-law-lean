namespace QuebecLaw.PublicAdministration.Provisions093To138

/-- A-6.01 s. 77.3. Mandatory scope and trust-transaction limit. -/
def treasuryExpenditureReductionMethodRequired (specialFund includedInBudgetBalance expresslyExcluded
    trustTransaction operatingOrCompensation : Prop) : Prop :=
  (specialFund ∨ includedInBudgetBalance) ∧ ¬ expresslyExcluded ∧ (¬ trustTransaction ∨
    operatingOrCompensation)

/-- A-6.01 s. 78. Information duty, including the additional test for other public bodies. -/
def treasuryInformationRequired (chairRequested relevantToChairOrTreasuryFunctions inAdministration
    otherPublicBody necessaryForEstimatesAndMonitoring : Prop) : Prop :=
  chairRequested ∧ relevantToChairOrTreasuryFunctions ∧ (inAdministration ∨ (otherPublicBody ∧
    necessaryForEstimatesAndMonitoring))

/-- A-6.01 s. 79. Agreement authority for qualifying external counterparties. -/
def treasuryExternalAgreementPermitted (chairActs agreementAsProvidedByLaw
    qualifyingForeignGovernmentDepartmentInternationalOrganizationOrBody : Prop) : Prop :=
  chairActs ∧ agreementAsProvidedByLaw ∧
    qualifyingForeignGovernmentDepartmentInternationalOrganizationOrBody

/-- A-6.01 s. 80. Agreements concerning matters within chair authority. -/
def treasuryGeneralAgreementPermitted (chairActs subjectWithinChairAuthority
    qualifyingPersonAssociationPartnershipOrBody : Prop) : Prop :=
  chairActs ∧ subjectWithinChairAuthority ∧ qualifyingPersonAssociationPartnershipOrBody

/-- A-6.01 s. 81. Direction of the secretariat. -/
def treasuryChairDirectsSecretariat (officeIsTreasuryChair : Prop) : Prop :=
  officeIsTreasuryChair

/-- A-6.01 s. 82. Deemed department status. -/
def treasurySecretariatHasDepartmentStatus (bodyIsTreasurySecretariat : Prop) : Prop :=
  bodyIsTreasurySecretariat

/-- A-6.01 s. 83. Appointment rule. -/
def treasurySecretaryAppointmentComplies (appointedByGovernment inAccordanceWithPublicServiceAct : Prop)
    : Prop :=
  appointedByGovernment ∧ inAccordanceWithPublicServiceAct

/-- A-6.01 s. 84. Additional assigned functions. -/
def treasurySecretaryAssignedFunctionApplies (assignedByGovernment assignedByTreasury assignedByChair :
    Prop) : Prop :=
  assignedByGovernment ∨ assignedByTreasury ∨ assignedByChair

/-- A-6.01 s. 85. Chair authority in secretary functions with sittings exception. -/
def treasurySecretaryHasChairAuthority (exercisesSecretaryFunction concernsTreasurySittings : Prop) :
    Prop :=
  exercisesSecretaryFunction ∧ ¬ concernsTreasurySittings

/-- A-6.01 s. 86. Written delegation and scope. -/
def treasurySecretaryDelegationPermitted (written coversFunction delegateIsPublicServantOrPositionHolder
    : Prop) : Prop :=
  written ∧ coversFunction ∧ delegateIsPublicServantOrPositionHolder

/-- A-6.01 s. 87. Chair's staff duty authority. -/
def treasurySecretariatStaffDutySetByChair (dutySetByLaw dutySetByGovernment : Prop) : Prop :=
  ¬ dutySetByLaw ∧ ¬ dutySetByGovernment

/-- A-6.01 s. 88. Second paragraph signature prerequisite for attribution or binding effect. -/
def treasuryChairSignatureRequirementMet (signedByChairSecretaryOrClerk signedByStaffOrPositionHolder
    withinGovernmentDeterminedExtent : Prop) : Prop :=
  signedByChairSecretaryOrClerk ∨ (signedByStaffOrPositionHolder ∧ withinGovernmentDeterminedExtent)

/-- A-6.01 s. 89. Permission and authentication for facsimiles. -/
def treasurySignatureFacsimileComplies (governmentAllows countersignedByChairAuthorizedPerson : Prop) :
    Prop :=
  governmentAllows ∧ countersignedByChairAuthorizedPerson

/-- A-6.01 s. 90. Authenticity through qualifying signature or certification. -/
def treasuryRecordAuthenticUnder90 (partOfTreasuryOrSecretariatRecords
    signedOrCertifiedBySection88Person : Prop) : Prop :=
  partOfTreasuryOrSecretariatRecords ∧ signedOrCertifiedBySection88Person

/-- A-6.01 s. 91. Certified intelligible transcription as proof of contents. -/
def treasuryDataTranscriptionIsProof (intelligibleTranscription storedBySecretariat
    certifiedBySection88Person : Prop) : Prop :=
  intelligibleTranscription ∧ storedBySecretariat ∧ certifiedBySection88Person

/-- A-6.01 s. 91.1. Audit purpose and chair or written designation. -/
def treasuryActAuditPermitted (departmentOrBody verifyingComplianceWithAct conductedByChair
    writtenDesignation : Prop) : Prop :=
  departmentOrBody ∧ verifyingComplianceWithAct ∧ (conductedByChair ∨ writtenDesignation)

/-- A-6.01 s. 91.2. Audit production duty. -/
def treasuryAuditProductionRequired (bodyOrDepartmentAudited requestedByChairOrAuditor
    consideredNecessaryByRequester : Prop) : Prop :=
  bodyOrDepartmentAudited ∧ requestedByChairOrAuditor ∧ consideredNecessaryByRequester

/-- A-6.01 s. 91.3. Required corrective, follow-up or other measure. -/
def treasuryAuditMeasuresRequired (measureRequiredByTreasuryOfAuditedBody : Prop) : Prop :=
  measureRequiredByTreasuryOfAuditedBody

/-- A-6.01 s. 86. The instrument must authorize subdelegation and identify its recipient. -/ def
    treasurySecretarySubdelegationPermitted (authorizedInInstrument coversFunction
    identifiedRecipientIsPublicServantOrPositionHolder : Prop) : Prop :=   authorizedInInstrument ∧
    coversFunction ∧ identifiedRecipientIsPublicServantOrPositionHolder
end QuebecLaw.PublicAdministration.Provisions093To138
