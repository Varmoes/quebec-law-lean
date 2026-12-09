namespace QuebecLaw.CivilProcedure

def article651ApplicableRules (partiesChoice : Option Rules) (arbitratorChoice : Rules) : Rules :=
  partiesChoice.getD arbitratorChoice

def article652ForeignAwardOrMeasureRecognitionAvailable (madeOutsideQuebec arbitrableInQuebec
    recognitionAndEnforcementConsistentWithPublicOrder : Bool) : Bool :=
  madeOutsideQuebec && arbitrableInQuebec && recognitionAndEnforcementConsistentWithPublicOrder

structure Article652ApplicationDocuments where
  awardOrMeasureAndArbitrationAgreementAttached : Bool
  translationNeededBecauseOtherLanguage : Bool
  quebecCertifiedTranslationAttached : Bool
  claimantLegalPerson : Bool
  translationInFrench : Bool
  deriving Repr

def article652ApplicationDocumentsCompliant (facts : Article652ApplicationDocuments) : Bool :=
  facts.awardOrMeasureAndArbitrationAgreementAttached &&
    (!facts.translationNeededBecauseOtherLanguage ||
      (facts.quebecCertifiedTranslationAttached && (!facts.claimantLegalPerson || facts.translationInFrench)))

def article652MayConsiderNewYorkConvention (relevantToInterpretation : Bool) : Bool :=
  relevantToInterpretation

def article653CourtMayReviewMerits : Bool :=
  false

def article653ValidityLaw (partyChoice : Option Law) (lawOfPlaceOfAwardOrMeasure : Law) : Law :=
  partyChoice.getD lawOfPlaceOfAwardOrMeasure

inductive Article653OppositionGround where
  | incapacity
  | invalidAgreementUnderApplicableLaw
  | improperAppointmentOrProcedure
  | inadequateNoticeOrInabilityToPresentCase
  | awardBeyondScope (severable : Bool)
  | awardOrMeasureNotBindingOrAnnulledOrStayedByCompetentAuthority
  | other
  deriving Repr, DecidableEq

inductive Article653OppositionEffect where
  | recognitionMayBeOpposed
  | irregularProvisionOnlyExcluded
  deriving Repr, DecidableEq

def article653OppositionEffect (groundProved : Bool) (ground : Article653OppositionGround) :
    Option Article653OppositionEffect :=
  if !groundProved then none
  else
    match ground with
    | .other => none
    | .awardBeyondScope true => some .irregularProvisionOnlyExcluded
    | _ => some .recognitionMayBeOpposed

inductive Article653MeasureRefusalGround where
  | requiredSuretyshipNotProvided
  | arbitratorRevokedOrStayed
  | incompatibleWithCourtPowers (reformulatedWithoutChangingSubstance : Bool)
  deriving Repr, DecidableEq

def article653MayDenyProvisionalOrSafeguardMeasure : Article653MeasureRefusalGround → Bool
  | .requiredSuretyshipNotProvided | .arbitratorRevokedOrStayed => true
  | .incompatibleWithCourtPowers reformulated => !reformulated

def article654MayStayRecognitionDecision (annulmentOrSuspensionPendingBeforeCompetentAuthority :
    Bool) : Bool :=
  annulmentOrSuspensionPendingBeforeCompetentAuthority

def article654MayRequireOpposingPartySuretyship (decisionStayed recognitionApplicantRequested :
    Bool) : Bool :=
  decisionStayed && recognitionApplicantRequested

def article655MayRequireMeasureApplicantsSuretyship (arbitratorAlreadyRuled
    necessaryToProtectThirdPersons : Bool) : Bool :=
  !arbitratorAlreadyRuled || necessaryToProtectThirdPersons

inductive Article656ExecutionMode where
  | payment
  | surrenderProperty
  | performOrder
  deriving Repr, DecidableEq

def article656VoluntaryExecutionCompliant (_mode : Article656ExecutionMode)
    (withinApplicableStatutoryJudgmentOrAgreedTime : Bool) : Bool :=
  withinApplicableStatutoryJudgmentOrAgreedTime

inductive Article656WaitingRule where
  | general
  | titleIIBookVI
  | specifiedDefaultJudgment
  deriving Repr, DecidableEq

def article656ForcedExecutionAvailable (debtorRefusesVoluntaryExecution judgmentFinal : Bool)
    (waitingRule : Article656WaitingRule) (elapsedDays : Nat) : Bool :=
  debtorRefusesVoluntaryExecution && judgmentFinal &&
    match waitingRule with
    | .general => true
    | .titleIIBookVI => decide (30 ≤ elapsedDays)
    | .specifiedDefaultJudgment => decide (10 ≤ elapsedDays)

def article656MayExecuteBeforeFinality (provisionalExecutionByLawOrOrder : Bool) : Bool :=
  provisionalExecutionByLawOrOrder

def article657CourtMayIssueFacilitatingOrder (afterJudgment
    mostAdvantageousToPartiesAndConsistentWithTheirInterests : Bool) : Bool :=
  afterJudgment && mostAdvantageousToPartiesAndConsistentWithTheirInterests

def article658BailiffExecutionCompliant (asCourtOfficerUnderCourtAuthority : Bool) : Bool :=
  asCourtOfficerUnderCourtAuthority

def article658MaySeekInstruction (bailiffExecutingJudgment instructionNeeded : Bool) : Bool :=
  bailiffExecutingJudgment && instructionNeeded

def article659ProcedureCompliant (presentedAsInCourseOfProceeding heardAndDecidedWithoutDelay
    titleIIBookVI noFormalitiesAndApplicableRepresentationRules : Bool) : Bool :=
  presentedAsInCourseOfProceeding && heardAndDecidedWithoutDelay &&
    (!titleIIBookVI || noFormalitiesAndApplicableRepresentationRules)

inductive Article659District where
  | courtThatRenderedJudgment
  | placeOfExecution (bailiffSeeksAuthorizationOrIncidentalRelief : Bool)
  | other
  deriving Repr, DecidableEq

def article659DistrictAvailable : Article659District → Bool
  | .courtThatRenderedJudgment => true
  | .placeOfExecution incidental => incidental
  | .other => false

inductive Article659Court where
  | initialNoticeJudgmentCourt
  | courtOfQuebec
  | superiorCourt
  deriving Repr, DecidableEq

def article659CourtForMultipleJudgments (differentJurisdictionalLevels superiorCourtJudgmentInvolved :
    Bool) : Article659Court :=
  if !differentJurisdictionalLevels then .initialNoticeJudgmentCourt
  else if superiorCourtJudgmentInvolved then .superiorCourt else .courtOfQuebec

inductive Article660Judgment where
  | supportCustodyOrParentalAuthority
  | childReturnUnderA_23_01
  | appointmentRemovalOrReplacementOfAdministratorOrProtectionMandateRuling
  | urgentRepairs
  | evictionWithoutCurrentLease
  | accountsOrInventory
  | successionLiquidationMeasure
  | possession
  | sequestration
  | abuseOfProcedure
  | provisionForCosts
  | legalCosts (amountInCents : Nat)
  | other
  deriving Repr, DecidableEq

inductive Article660Extent where
  | whole
  | costsPortion (amountInCents : Nat)
  | none
  deriving Repr, DecidableEq

def article660ProvisionallyExecutableAsOfRight : Article660Judgment → Article660Extent
  | .legalCosts amount => .costsPortion (min amount 1500000)
  | .other => .none
  | _ => .whole

def article660JudgeMayStay (decisionGivesReasons : Bool) : Bool :=
  decisionGivesReasons

def article660AppealJudgeMayLift (firstInstanceJudgeOrderedStay : Bool) : Bool :=
  firstInstanceJudgeOrderedStay

def article661ProvisionalOrderAvailable (applicationMade appealRisksSeriousOrIrreparablePrejudice
    inJudgmentItselfOrOnAppeal : Bool) : Bool :=
  applicationMade && appealRisksSeriousOrIrreparablePrejudice && inJudgmentItselfOrOnAppeal

inductive Article661InitialOrderExtent where
  | wholeJudgment
  | partOfJudgment
  deriving Repr, DecidableEq

/-- The Boolean records whether surety is required. -/
def article661InitialOrderOptions (eligible : Bool) : List (Article661InitialOrderExtent × Bool) :=
  if eligible then
    [(.wholeJudgment, false), (.wholeJudgment, true), (.partOfJudgment, false),
      (.partOfJudgment, true)]
  else []

inductive Article661AppellateOrder where
  | stayOrLiftExecution (provisionallyOrdered : Bool)
  | requireSuretyship (firstInstanceExemptedParty : Bool)
  deriving Repr, DecidableEq

def article661AppellateOrderAvailable : Article661AppellateOrder → Bool
  | .stayOrLiftExecution ordered | .requireSuretyship ordered => ordered

def article662MoneyJudgmentVoluntarilyExecuted (sumPaid underTimeAndMannerSetOrAgreed : Bool) :
    Bool :=
  sumPaid && underTimeAndMannerSetOrAgreed

def article663InstalmentAgreementCompliant (undertakingToExecutingBailiff regularPaymentForCreditor
    amountDatesAndTermsSet creditorApproved atMostOneYear : Bool) : Bool :=
  undertakingToExecutingBailiff && regularPaymentForCreditor && amountDatesAndTermsSet &&
    creditorApproved && atMostOneYear

inductive Article663Filing where
  | agreement
  | waiver
  | noticeOfLossOfTerm
  deriving Repr, DecidableEq

def article663MustFileInRecord (_document : Article663Filing) : Bool :=
  true

def article663DebtorMayWaive (balanceDischarged : Bool) : Bool :=
  balanceDischarged

def article663AgreementEndsWithoutNotice (otherCreditorSeeksExecutionOfOwnJudgment : Bool) : Bool :=
  otherCreditorSeeksExecutionOfOwnJudgment

structure Article664Declaration where
  registeredAtCourtOffice : Bool
  contactInformationIncomeFamilyResponsibilitiesAndCreditors : Bool
  payableAmountAndPaymentTerms : Bool
  supportingDocumentsSpecified : Bool
  deriving Repr

def article664DeclarationCompliant (declaration : Article664Declaration) : Bool :=
  declaration.registeredAtCourtOffice &&
    declaration.contactInformationIncomeFamilyResponsibilitiesAndCreditors &&
    declaration.payableAmountAndPaymentTerms && declaration.supportingDocumentsSpecified

def article664UndertakingCompliant (deemedSwornDeclaration regularPaymentsToCourtOfQuebec
    undertakesToDeclareChanges : Bool) (payment seizableIncomePortion : Nat) : Bool :=
  deemedSwornDeclaration && regularPaymentsToCourtOfQuebec && undertakesToDeclareChanges &&
    decide (seizableIncomePortion ≤ payment)

def article664ChangeTimely (daysSinceChange : Nat) : Bool :=
  decide (daysSinceChange ≤ 10)

def article664InformationUpdatedAnnually (annualUpdateMade : Bool) : Bool :=
  annualUpdateMade

inductive Article665Protection where
  | exemptFromSeizure
  | barOnCreditorSuit
  | creditorPrescriptionSuspended
  deriving Repr, DecidableEq

def article665Protections (undertakingCompliedWith : Bool) : List Article665Protection :=
  if undertakingCompliedWith then [.exemptFromSeizure, .barOnCreditorSuit, .creditorPrescriptionSuspended]
  else []

def article665CurePeriodOpen (daysAfterClerkNotice : Nat) : Bool :=
  decide (daysAfterClerkNotice ≤ 30)

def article665ExtensionAvailable (seriousReason : Bool) (days : Nat) : Bool :=
  seriousReason && decide (days ≤ 30)

def article665BenefitLost (defaultNotRemedied applicableCurePeriodExpired : Bool) : Bool :=
  defaultNotRemedied && applicableCurePeriodExpired

def article665WaiverEffective (noticeNotifiedToClerk : Bool) : Bool :=
  noticeNotifiedToClerk

def article665ClerkMustInformCreditorsAndApplicableBailiff (benefitLostOrWaived : Bool) : Bool :=
  benefitLostOrWaived

structure Article666ClerkDuties where
  declaredCreditorsNotifiedWithoutDebtorCostAndInvitedToFileAndComment : Bool
  listSuppliedToRequestingCreditors : Bool
  changesNotifiedToCreditors : Bool
  deriving Repr

def article666ClerkDutiesCompliant (facts : Article666ClerkDuties) : Bool :=
  facts.declaredCreditorsNotifiedWithoutDebtorCostAndInvitedToFileAndComment &&
    facts.listSuppliedToRequestingCreditors && facts.changesNotifiedToCreditors

def article666DeemedSwornClaimCompliant (daysAfterNotice : Nat)
    (natureDateAmountAndSupportingDocumentsFiledAtOffice : Bool) : Bool :=
  decide (daysAfterNotice ≤ 30) && natureDateAmountAndSupportingDocumentsFiledAtOffice

def article666InterestDeemedNotificationDate (initialOrSubsequentDeclarationDate : Date) : Date :=
  initialOrSubsequentDeclarationDate

def article666EntitlementLimitedToDeclaredAmount (claimOrSupportingDocumentsDelayed
    delayRemedied : Bool) : Bool :=
  claimOrSupportingDocumentsDelayed && !delayRemedied

def article667MayContest (creditorOrInterestedPerson : Bool) (daysAfterAwareness : Nat) : Bool :=
  creditorOrInterestedPerson && decide (daysAfterAwareness ≤ 15)

def article667NotificationCompliant (debtorClerkAndApplicableBailiffNotified : Bool) : Bool :=
  debtorClerkAndApplicableBailiffNotified

def article668DistributionAndCostsCompliant (seizedIncomeDistributionRulesFollowed
    courtFeesAndCostsIncludedInExecutionCosts : Bool) : Bool :=
  seizedIncomeDistributionRulesFollowed && courtFeesAndCostsIncludedInExecutionCosts

end QuebecLaw.CivilProcedure
