namespace QuebecLaw.AdministrativeJustice

def courtClerkMustProvidePremisesToTribunal (tribunalHearingInCourtLocality
    premisesUsedForCourtSitting : Bool) : Bool :=
  tribunalHearingInCourtLocality && !premisesUsedForCourtSitting

def tribunalPropertyAssessmentLocalSittingAvailable (rollMunicipality : Bool)
    (assessedValue regulatoryThreshold : Nat) : Bool :=
  rollMunicipality && assessedValue ≤ regulatoryThreshold

def tribunalPropertyAssessmentGroupingDistanceComplies (radiusKilometres : Nat) : Bool :=
  radiusKilometres ≤ 100

def tribunalPropertyAssessmentOutsideTerritoryAvailable (applicantConsents : Bool) : Bool :=
  applicantConsents

def tribunalPersonnelActImmuneFromJudicialProceedings (goodFaith inPerformanceOfDuties : Bool) :
    Bool :=
  goodFaith && inPerformanceOfDuties

def tribunalProvidesFinancialMarketsTribunalServices (necessaryForActivities withinAgreement
    compliesWithSection97FundingReservation : Bool) : Bool :=
  necessaryForActivities && withinAgreement && compliesWithSection97FundingReservation

def tribunalSecretaryHasCustodyOfRecords : Bool := true

def tribunalDocumentAuthentic (emanatesFromTribunal isCopy signedOriginal certifiedTrueCopy
    signedOrCertifiedByMemberOrSecretary : Bool) : Bool :=
  emanatesFromTribunal && signedOrCertifiedByMemberOrSecretary &&
    (if isCopy then certifiedTrueCopy else signedOriginal)

def protectedSocialAffairsRecordAccessible (authorizedByTribunal goodReason : Bool) : Bool :=
  authorizedByTribunal && goodReason

def protectedSocialAffairsRecordCopyMustBeDestroyed (personGivenCopyOrExtract noLongerUseful : Bool) :
    Bool :=
  personGivenCopyOrExtract && noLongerUseful

def tribunalMustOmitDecisionNames (socialAffairsDecision criminalCodeReviewBoardDecision : Bool) :
    Bool :=
  socialAffairsDecision && !criminalCodeReviewBoardDecision

def tribunalMayDestroyUnclaimedFiledMaterial (notReclaimed oneYearExpired
    presidentDecidedOtherwise : Bool) : Bool :=
  notReclaimed && oneYearExpired && !presidentDecidedOtherwise

inductive TribunalTariffRegulationSubject where
  | administrativeFees | professionalFees | otherCharges | exemptClasses
  deriving DecidableEq

def tribunalTariffRegulationSubjects : List TribunalTariffRegulationSubject :=
  [.administrativeFees, .professionalFees, .otherCharges, .exemptClasses]

def tribunalFinancialYearEnd : Nat × Nat := (3, 31)

def tribunalBudgetRequiresJointPreparationWithFinanceAndTreasury : Bool := false

def tribunalBudgetEstimatesIncludedInSpecialFundsBudget : Bool := true

def tribunalAccountsAuditRequired (annualAudit governmentOrderedAudit : Bool) : Bool :=
  annualAudit || governmentOrderedAudit

def tribunalOperationsReportDeadline : Nat × Nat := (6, 30)

def tribunalOperationsReportTablingDays : Nat := 30

def tribunalOperationsReportTablingStartsAtNextSession (assemblyInSessionAtReceipt : Bool) :
    Bool :=
  !assemblyInSessionAtReceipt

inductive TribunalFundSource where
  | ministerialAppropriations | listedPaymentsAndTransfers | tariffFees
  | financeMinisterSection54FirstParagraphTransfer
  deriving DecidableEq

def tribunalFundSourceCategories : List TribunalFundSource :=
  [.ministerialAppropriations, .listedPaymentsAndTransfers, .tariffFees,
    .financeMinisterSection54FirstParagraphTransfer]

def tribunalFundSeparateAccountsRequired : Bool := false

def tribunalFundExcludedFinancialAdministrationReferences : List (Nat × Option Nat) :=
  [(53, none), (54, some 2), (56, none)]

def tribunalAdjudicationChapterSupplementsTitleIChapterII : Bool := true

/-- Party-level gate, independently of the all-party record-only exception.
    Appearance exceptions are supplied only for legally summoned parties. -/
def tribunalPartyHearingGate (heardOrSummoned grantingUncontestedApplicationAsToParty : Bool) :
    Bool :=
  heardOrSummoned || grantingUncontestedApplicationAsToParty

def tribunalMayProceedOnRecordByConsent (allPartiesConsent tribunalExercisedPowerToSummon : Bool) :
    Bool :=
  allPartiesConsent && !tribunalExercisedPowerToSummon

def tribunalMayProceedDespiteFailureToBeHeard (summoned absentWithoutValidExcuse
    appearedButRefusedToBeHeard : Bool) : Bool :=
  summoned && (absentWithoutValidExcuse || appearedButRefusedToBeHeard)

def tribunalProceedingParty (directlyInterestedPersonOrAuthority designatedByLaw : Bool) : Bool :=
  directlyInterestedPersonOrAuthority || designatedByLaw

def socialAffairsChosenRepresentativeAllowed (qualifyingStatutoryProceeding
    disqualifiedOrProfessionallyRestricted : Bool) : Bool :=
  qualifyingStatutoryProceeding && !disqualifiedOrProfessionallyRestricted

def socialAffairsIncomeAssistanceChosenRepresentativeAllowed
    (ministerOrStatutoryDelegate qualifyingIncomeSecurityOrAidProceeding : Bool) : Bool :=
  ministerOrStatutoryDelegate && qualifyingIncomeSecurityOrAidProceeding

def socialAffairsImmigrationRepresentativeAllowed (unableToAttendDueToAbsenceFromQuebec
    relativeOrEligibleNonprofit signedWrittenGratuitousMandateProvided : Bool) : Bool :=
  unableToAttendDueToAbsenceFromQuebec && relativeOrEligibleNonprofit &&
    signedWrittenGratuitousMandateProvided

end QuebecLaw.AdministrativeJustice
