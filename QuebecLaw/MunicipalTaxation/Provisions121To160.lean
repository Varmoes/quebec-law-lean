namespace QuebecLaw.MunicipalTaxation.Provisions121To160

/-- F-2.1, s. 77. -/
def AssessmentRollAdvanceUse77
    (afterDepositBeforeCommencement taxRateBudgetOrOtherPermittedAdvanceStep : Prop) : Prop :=
  afterDepositBeforeCommencement ∧ taxRateBudgetOrOtherPermittedAdvanceStep

/-- F-2.1, s. 78. -/
def RollMaterialsOwnership78 (municipalityForWhichRollMade rollOrAssessmentMaterials : Prop) : Prop :=
  municipalityForWhichRollMade ∧ rollOrAssessmentMaterials

/-- F-2.1, s. 78.1. -/
def AssessmentEmergencyRecordsAccess78_1
    (authorizedOfficialOrEmployee necessaryToRespondToCoveredImmovableEmergency necessaryForPreventionForSuchImmovable : Prop) : Prop :=
  authorizedOfficialOrEmployee ∧
    (necessaryToRespondToCoveredImmovableEmergency ∨ necessaryForPreventionForSuchImmovable)

/-- F-2.1, s. 79. -/
def IndividualAssessmentDocumentAccess79
    (ownerOccupantOrCoveredReviewParticipant assessorPreparedDocument usedAsBasisForEntryAboutRelevantImmovable meets79_1WhereRelevant : Prop) : Prop :=
  ownerOccupantOrCoveredReviewParticipant ∧
    assessorPreparedDocument ∧ usedAsBasisForEntryAboutRelevantImmovable ∧ meets79_1WhereRelevant

/-- F-2.1, s. 79.1. -/
def MayDiscloseMultiOccupantDocument79_1
    (qualifiedOccupant exercisingSection79Right coveredThirdPartyFinancialInformation hiddenOrInaccessible safelyAggregated : Prop) : Prop :=
  qualifiedOccupant ∧
    exercisingSection79Right ∧ (¬ coveredThirdPartyFinancialInformation ∨ hiddenOrInaccessible ∨ safelyAggregated)

/-- F-2.1, s. 80. -/
def MinisterGetsRollFree80 (requestFromMinister currentOrPrecedingRollCopyOrExtract : Prop) : Prop :=
  requestFromMinister ∧ currentOrPrecedingRollCopyOrExtract

/-- F-2.1, s. 80.1. -/
def PrivatePartyDataAccess80_1
    (qualifiedOwnerOccupantOrReviewParticipant dataCoveredBy79Paragraph2 conventionalTranscription : Prop) : Prop :=
  qualifiedOwnerOccupantOrReviewParticipant ∧
    dataCoveredBy79Paragraph2 ∧ conventionalTranscription

/-- F-2.1, s. 80.1.1. -/
def AgricultureMinisterAccess80_1_1
    (documentConcernsOperation registeredUnderM14Section36_0_1 inAgriculturalZoneUnderP41_1 : Prop) : Prop :=
  documentConcernsOperation ∧ registeredUnderM14Section36_0_1 ∧ inAgriculturalZoneUnderP41_1

/-- F-2.1, s. 80.2. -/
def GovernmentPaymentExtract80_2
    (rollEntryUsedToCalculatePaymentUnder210_254Or257 sentToMinisterFree : Prop) (daysAfterDeposit : Nat) : Prop :=
  rollEntryUsedToCalculatePaymentUnder210_254Or257 ∧ sentToMinisterFree ∧ daysAfterDeposit ≤ 30

/-- F-2.1, s. 81. -/
def AcceleratedNoticeRequired81
    (fiscalYearRollComesIntoForce qualifyingWebsitePublicationDuringSixtyDays : Prop) (assessmentValueDollars : Nat) : Prop :=
  fiscalYearRollComesIntoForce ∧
    3000000 ≤ assessmentValueDollars ∧ ¬ qualifyingWebsitePublicationDuringSixtyDays

/-- F-2.1, s. 82. -/
def DelegatedMailing82
    (validSection196AgreementInEffect clerkOfDesignatedMunicipalityOrAssessmentBody : Prop) : Prop :=
  validSection196AgreementInEffect ∧ clerkOfDesignatedMunicipalityOrAssessmentBody

/-- F-2.1, s. 82.1. -/
def AssessorMailsNotice82_1
    (assessmentBodyDesignates assessorIsOfficerResponsibleForRoll : Prop) : Prop :=
  assessmentBodyDesignates ∧ assessorIsOfficerResponsibleForRoll

/-- F-2.1, s. 83. -/
def DelayedBudgetNotice83
    (budgetAdoptedAfterFiscalYearStarts : Prop) (daysAfterAdoption : Nat) : Prop :=
  budgetAdoptedAfterFiscalYearStarts ∧ daysAfterAdoption < 60

end QuebecLaw.MunicipalTaxation.Provisions121To160
