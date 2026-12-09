namespace QuebecLaw.CivilProcedure

inductive Article547DefendantResponse where
  | payClaimAndCostsAtCourtOffice
  | payClaimAndCostsDirectly (proofOrAcquittanceSentToOffice : Bool)
  | settlement (recordSentToOffice : Bool)
  | defenceOnMerits (officeInformedWithGrounds : Bool)
  deriving Repr, DecidableEq

def article547ResponseComplete : Article547DefendantResponse → Bool
  | .payClaimAndCostsAtCourtOffice => true
  | .payClaimAndCostsDirectly complete | .settlement complete | .defenceOnMerits complete => complete

inductive Article547DefenceOption where
  | requestMediation
  | seekDismissalReferralOrTitleI_1 (reasonsSpecified : Bool)
  | forcedIntervention (warrantyOrCompleteResolution nameAndLastKnownAddressSupplied : Bool)
  | counterclaim (sameOrRelatedSource amountAdmissible : Bool)
  | seekResolutionResiliationOrAnnulmentOfUnderlyingContract
  | tender (depositedAtOfficeOrAuthorizedTrustCompany : Bool)
  deriving Repr, DecidableEq

def article547DefenceOptionAvailable (defendingOnMerits : Bool)
    (option : Article547DefenceOption) : Bool :=
  defendingOnMerits &&
    match option with
    | .requestMediation | .seekResolutionResiliationOrAnnulmentOfUnderlyingContract => true
    | .seekDismissalReferralOrTitleI_1 reasons | .tender reasons => reasons
    | .forcedIntervention reason identity | .counterclaim reason identity => reason && identity

def article548ClerkClosesRecord (defendantPaidPlaintiff : Bool) : Bool :=
  defendantPaidPlaintiff

def article548ClerkHomologatesSettlement (settled onePartyRequested : Bool) : Bool :=
  settled && onePartyRequested

def article548ReferralNoticeCompliant (plaintiffInformed advisedTenDaysForWrittenRepresentations :
    Bool) : Bool :=
  plaintiffInformed && advisedTenDaysForWrittenRepresentations

def article548ReferralSubmittedOnRecord (periodExpired requestAndAnyRepresentationsSubmitted :
    Bool) : Bool :=
  periodExpired && requestAndAnyRepresentationsSubmitted

def article548ClerkSendsRecordToCompetentCourt (courtFindsReferralWellFounded : Bool) : Bool :=
  courtFindsReferralWellFounded

def article548ClerkMustNotifyTender (defendantMadeTender : Bool) : Bool :=
  defendantMadeTender

def article549DefenceExhibitsTimely (daysAfterDefence : Nat) : Bool :=
  decide (daysAfterDefence ≤ 10)

def article549OriginalsMayBeProducedAtTrial (originalsNotFiledWithinPeriod : Bool) : Bool :=
  originalsNotFiledWithinPeriod

def article549ClerkNotifiesDefenceAndExhibitList (defenceAndListNotified : Bool) : Bool :=
  defenceAndListNotified

def article549GroundsDirectionRequired (groundOfDefenceProvided : Bool) : Bool :=
  !groundOfDefenceProvided

def article549DefaultAfterDirection (directedWithTenDayLimitAndWarning
    groundsProvidedWithinPeriod : Bool) : Bool :=
  directedWithTenDayLimitAndWarning && !groundsProvidedWithinPeriod

def article550CounterclaimValueAndSourceCompliant (sameOrRelatedSource : Bool)
    (amountDollars _employeeCount : Nat) : Bool :=
  sameOrRelatedSource && decide (amountDollars ≤ 15000)

def article550ContractRemedyAvailable (contractOnWhichApplicationFounded : Bool) : Bool :=
  contractOnWhichApplicationFounded

def article550ExhibitsTimely (daysAfterFilingApplication : Nat) : Bool :=
  decide (daysAfterFilingApplication ≤ 10)

def article550ReviewOnRecordTimely (notifiedOfInadmissibility : Bool) (daysAfterNotice : Nat) :
    Bool :=
  notifiedOfInadmissibility && decide (daysAfterNotice ≤ 15)

def article551InterventionRequestCompliant (groundsExplained : Bool) (daysToFileExhibits : Nat) :
    Bool :=
  groundsExplained && decide (daysToFileExhibits ≤ 10)

structure Article551ClerkDuties where
  plaintiffInformed : Bool
  applicationAndDefenceNotifiedToIntervenor : Bool
  intervenorToldAttendanceRequiredOnDefendantRequest : Bool
  intervenorToldDefendantOptionsAndDeadlines : Bool
  deriving Repr

def article551ClerkDutiesCompliant (facts : Article551ClerkDuties) : Bool :=
  facts.plaintiffInformed && facts.applicationAndDefenceNotifiedToIntervenor &&
    facts.intervenorToldAttendanceRequiredOnDefendantRequest &&
    facts.intervenorToldDefendantOptionsAndDeadlines

inductive Article552DefaultBasis where
  | applicationAndRecordExhibits
  | plaintiffsEvidenceHeard
  deriving Repr, DecidableEq

def article552SpecialClerkDefaultRoute (defaultForFailureToDefend evidenceHearingNecessary : Bool) :
    Option Article552DefaultBasis :=
  if !defaultForFailureToDefend then none
  else if evidenceHearingNecessary then some .plaintiffsEvidenceHeard
  else some .applicationAndRecordExhibits

def article553TransferRequestAvailable (suedUnderBookII orClaimAssignedForPayment
    wouldQualifyAsPlaintiff presentedToClerkOfCourtSeized beforeSetDown : Bool) : Bool :=
  (suedUnderBookII || orClaimAssignedForPayment) && wouldQualifyAsPlaintiff &&
    presentedToClerkOfCourtSeized && beforeSetDown

def article553PlaintiffReviewTimely (admissibilityDecisionNotified : Bool)
    (daysAfterNotification : Nat) : Bool :=
  admissibilityDecisionNotified && decide (daysAfterNotification ≤ 15)

def article553ClerkTransfersRecord (requestFoundAdmissible decisionNotified noReview : Bool) :
    Bool :=
  requestFoundAdmissible && decisionNotified && noReview

def article554HearingNoticeTimingAndRecipientsCompliant (caseReady atLeastSixWeeksBefore
    noMoreThanThreeMonthsBefore notifiedPlaintiffAndAllDefendingParties : Bool) : Bool :=
  caseReady && atLeastSixWeeksBefore && noMoreThanThreeMonthsBefore &&
    notifiedPlaintiffAndAllDefendingParties

structure Article554NoticeContents where
  inspectionAndCopiesOnRequest : Bool
  remainingDocumentsDueAtLeastThirtyDaysBefore : Bool
  plaintiffRepresentativeMandateFiling : Bool
  witnessesOrAffidavits : Bool
  witnessNamesReasonsSubjectsAndAffidavitsDueThirtyDaysBefore : Bool
  warningAboutCostsOfNeedlessWitness : Bool
  deriving Repr

def article554NoticeContentsCompliant (notice : Article554NoticeContents) : Bool :=
  notice.inspectionAndCopiesOnRequest && notice.remainingDocumentsDueAtLeastThirtyDaysBefore &&
    notice.plaintiffRepresentativeMandateFiling && notice.witnessesOrAffidavits &&
    notice.witnessNamesReasonsSubjectsAndAffidavitsDueThirtyDaysBefore &&
    notice.warningAboutCostsOfNeedlessWitness

def article554WitnessSummonsCompliant (subpoenaNotified
    toldUncompensatedUnlessCourtDecidesOtherwise : Bool) : Bool :=
  subpoenaNotified && toldUncompensatedUnlessCourtDecidesOtherwise

def article554MaySeekInstructions (numberOfWitnessesAppearsNeedlesslyHigh : Bool) : Bool :=
  numberOfWitnessesAppearsNeedlesslyHigh

def article555ClerkNotifiesOtherParty (factualOrExpertSubstituteAffidavitFiled : Bool)
    (daysBeforeHearing : Nat) : Bool :=
  factualOrExpertSubstituteAffidavitFiled && decide (30 ≤ daysBeforeHearing)

def article555OtherPartyMayRequestAffiant (considersNecessary : Bool) (daysBeforeHearing : Nat) :
    Bool :=
  considersNecessary && decide (15 ≤ daysBeforeHearing)

def article556PartiesDutyCompliant (favouredMediationOrArbitration : Bool) : Bool :=
  favouredMediationOrArbitration

def article556ClerkInformsParties (atEarliestOpportunity offeredCertifiedMediatorWithoutExtraCost :
    Bool) : Bool :=
  atEarliestOpportunity && offeredCertifiedMediatorWithoutExtraCost

def article556ClerkMustSubmitToMediation (designatedDistrict conditionsUnderArticle570Met : Bool) :
    Bool :=
  designatedDistrict && conditionsUnderArticle570Met

def article556MediatorMustFileReport (mediationConducted : Bool) : Bool :=
  mediationConducted

def article556SettlementFilingCompliant (noticeOfSettlementFiled signedAgreementFiled : Bool) :
    Bool :=
  noticeOfSettlementFiled || signedAgreementFiled

def article556SettlementEquivalentToJudgment (specialClerkOrCourtConfirmed : Bool) : Bool :=
  specialClerkOrCourtConfirmed

def article556ClerkMustOfferFreeCertifiedArbitration (noSettlement designatedDistrict
    conditionsUnderArticle570Met : Bool) : Bool :=
  noSettlement && designatedDistrict && conditionsUnderArticle570Met

def article556AwardDutiesCompliant (awardPublic sentToParties filedWithOffice : Bool) : Bool :=
  awardPublic && sentToParties && filedWithOffice

def article557ScheduleCompliant (accommodatedPartiesAndWitnessesToExtentPossible : Bool) : Bool :=
  accommodatedPartiesAndWitnessesToExtentPossible

def article557CourtMaySitElsewhere : Bool :=
  true

def article557ClerkMayPostpone (partyRequested firstRequest atLeastOneMonthBefore : Bool) : Bool :=
  partyRequested && firstRequest && atLeastOneMonthBefore

def article557PostponementProcedureCompliant (otherPartyPromptlyInformedAndRepresentationsHeard
    requestGranted ruledOnOtherPartysCosts : Bool) : Bool :=
  otherPartyPromptlyInformedAndRepresentationsHeard && (!requestGranted || ruledOnOtherPartysCosts)

def article557CourtRouteForFurtherRequest (furtherPostponementRequested : Bool) : Bool :=
  furtherPostponementRequested

def article557CostsReviewAvailable (clerkDecidedCosts atMeritsHearing : Bool) : Bool :=
  clerkDecidedCosts && atMeritsHearing

def article558CourtMayStay (parallelBookIIApplicationInSuperiorCourtOrCourtOfQuebec
    sameJuridicalBasisOrIssuesOfLaw partyRequested seriousPrejudiceCouldResult : Bool) : Bool :=
  parallelBookIIApplicationInSuperiorCourtOrCourtOfQuebec && sameJuridicalBasisOrIssuesOfLaw &&
    partyRequested && !seriousPrejudiceCouldResult

def article558StayMaintainedAbsentRevision (otherJudgmentFinal : Bool) : Bool :=
  !otherJudgmentFinal

def article558CourtMayRevise (newCircumstancesWarrant : Bool) : Bool :=
  newCircumstancesWarrant

inductive Article559AbsenceResponse where
  | postpone
  | decideOnEvidenceOffered
  deriving Repr, DecidableEq

def article559OptionsAtHearing (atLeastOnePartyAbsent : Bool) : List Article559AbsenceResponse :=
  if atLeastOnePartyAbsent then [.postpone, .decideOnEvidenceOffered] else []

structure Article560HearingConduct where
  evidenceAndProcedureSummarized : Bool
  partiesInvitedToPresentContentionsAndWitnesses : Bool
  courtExaminedPartiesAndWitnesses : Bool
  assistanceFairAndImpartial : Bool
  eligibleIndemnifiedWitnessesIdentifiedAtEnd : Bool
  deriving Repr

def article560HearingConductCompliant (facts : Article560HearingConduct) : Bool :=
  facts.evidenceAndProcedureSummarized && facts.partiesInvitedToPresentContentionsAndWitnesses &&
    facts.courtExaminedPartiesAndWitnesses && facts.assistanceFairAndImpartial &&
    facts.eligibleIndemnifiedWitnessesIdentifiedAtEnd

def article560CourtMayRaisePrescription (partiesAllowedToRespond : Bool) : Bool :=
  partiesAllowedToRespond

def article560MayDefendAndProposeApplicablePaymentTerms (defendantOrIntervenor : Bool) : Bool :=
  defendantOrIntervenor

inductive Article560DiscretionaryEvidence where
  | oralExpertEvidenceInLieuOfReport
  | lateDocument
  deriving Repr, DecidableEq

def article560EvidenceMayBeAccepted (_kind : Article560DiscretionaryEvidence) : Bool :=
  true

def article561SettlementEquivalentToJudgment (settledAfterConciliation recordedInClerksMinutes
    signedByParties homologatedByCourt : Bool) : Bool :=
  settledAfterConciliation && recordedInClerksMinutes && signedByParties && homologatedByCourt

def article561_1JudgmentOnRecordAvailable (proceedingForRecovery partiesConsent : Bool)
    (claimDollars : Nat) : Bool :=
  proceedingForRecovery && partiesConsent && decide (claimDollars ≤ 15000)

def article562ClerkJudgmentNoticeCompliant (promptlyAfterSignature copyNotifiedToEachParty
    debtorWarnedOfSeizureAndPossibleSaleAfterDefault : Bool) : Bool :=
  promptlyAfterSignature && copyNotifiedToEachParty && debtorWarnedOfSeizureAndPossibleSaleAfterDefault

def article562MayIssueCertifiedCopy (requested : Bool) : Bool :=
  requested

end QuebecLaw.CivilProcedure
