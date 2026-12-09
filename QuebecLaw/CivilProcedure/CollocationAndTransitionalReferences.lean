namespace QuebecLaw.CivilProcedure

structure Article765ReportNotice where
  debtorNotified : Bool
  entitledCreditorsNotified : Bool
  registeredCreditorsNotified : Bool
  immovable : Bool
  municipalityAndApplicableEducationAuthoritiesNotified : Bool
  deriving Repr

def article765ReportNoticeCompliant (facts : Article765ReportNotice) : Bool :=
  facts.debtorNotified && facts.entitledCreditorsNotified && facts.registeredCreditorsNotified &&
    (!facts.immovable || facts.municipalityAndApplicableEducationAuthoritiesNotified)

structure Article766SchemeDetails where
  creditorsNamesAndContactInformation : Bool
  natureDateOfTitleAndApplicableRegistrationDate : Bool
  eachCreditorsEntitlement : Bool
  scopeWholeOrSpecificPropertyOrPart : Bool
  deriving Repr

def article766SchemeDetailsCompliant (details : Article766SchemeDetails) : Bool :=
  details.creditorsNamesAndContactInformation && details.natureDateOfTitleAndApplicableRegistrationDate &&
    details.eachCreditorsEntitlement && details.scopeWholeOrSpecificPropertyOrPart

inductive Article766Rank where
  | bailiffReportCost
  | saleAndDistributionCost
  | seizureExaminationTransportAndSafekeepingCosts
  | bailiffProfessionalFeesAndExpenses
  | postJudgmentIncidentalProceedingCosts
  | seizingCreditorLegalCosts
  | priorClaimsOnPropertySold
  | hypothecaryClaimsOnPropertySold
  | unsecuredClaims
  deriving Repr, DecidableEq

def article766CollocationOrder : List Article766Rank :=
  [.bailiffReportCost, .saleAndDistributionCost, .seizureExaminationTransportAndSafekeepingCosts,
    .bailiffProfessionalFeesAndExpenses, .postJudgmentIncidentalProceedingCosts,
    .seizingCreditorLegalCosts, .priorClaimsOnPropertySold, .hypothecaryClaimsOnPropertySold,
    .unsecuredClaims]

def article766MustEnterLateAllowedClaimByRank (lateOppositionByRevendicatorOrRealRightHolder
    allowedAfterSale : Bool) : Bool :=
  lateOppositionByRevendicatorOrRealRightHolder && allowedAfterSale

def article767MustReserveInTrust (indeterminateOrUnliquidatedClaim judgeOrderedOtherwise : Bool) :
    Bool :=
  indeterminateOrUnliquidatedClaim && !judgeOrderedOtherwise

inductive Article767ConditionalPayment where
  | laterPayableCreditors
  | debtor
  | conditionalCreditorsWithInterestObligation
  deriving Repr, DecidableEq

def article767ConditionalPaymentRecipient (laterPayableCreditorsSecuredWithinOneMonth
    debtorGaveSecurity conditionalCreditorsGaveSecurity : Bool) :
    Option Article767ConditionalPayment :=
  if laterPayableCreditorsSecuredWithinOneMonth then some .laterPayableCreditors
  else if debtorGaveSecurity then some .debtor
  else if conditionalCreditorsGaveSecurity then some .conditionalCreditorsWithInterestObligation
  else none

inductive Article767InterestDisposition where
  | distributeToCreditors
  | remitToDebtor
  deriving Repr, DecidableEq

def article767InterestDisposition (creditorsSatisfied : Bool) : Article767InterestDisposition :=
  if creditorsSatisfied then .remitToDebtor else .distributeToCreditors

def article767TermHypothecDue (termHypothecaryClaim hypothecatedImmovableSold : Bool) : Bool :=
  termHypothecaryClaim && hypothecatedImmovableSold

def article768ProrationRequired (aggregateSaleOfSeparatelyChargedItemsOrClaimOnPart
    distributionAmountInsufficient : Bool) : Bool :=
  aggregateSaleOfSeparatelyChargedItemsOrClaimOnPart && distributionAmountInsufficient

def article768ExpertOpinionRequired (prorationRequired recordInformationInsufficient : Bool) :
    Bool :=
  prorationRequired && recordInformationInsufficient

/-- Exact proceeds share represented as a numerator and denominator.
The legally classified values use the same unit. -/
def article768ShareRatio (amountToDistribute valueOfItemOrPart valueOfWhole : Nat) :
    Option (Nat × Nat) :=
  if valueOfWhole == 0 || valueOfItemOrPart > valueOfWhole then none
  else some (amountToDistribute * valueOfItemOrPart, valueOfWhole)

def article769BailiffMayRevise (errorFound onOwnInitiativeOrInterestedPersonRequest : Bool) :
    Bool :=
  errorFound && onOwnInitiativeOrInterestedPersonRequest

def article769RevisionFiledAndRenotified (filedAtOffice notifiedAnew : Bool) : Bool :=
  filedAtOffice && notifiedAnew

def article770ContestationTimely (interestedPerson : Bool)
    (daysAfterNotificationOfReportOrRevisedScheme : Nat) : Bool :=
  interestedPerson && decide (daysAfterNotificationOfReportOrRevisedScheme ≤ 10)

inductive Article770StayExtent where
  | wholeDistribution
  | contestedAndSubsequentClaims
  deriving Repr, DecidableEq

def article770StayTriggered (applicationNotifiedToBailiffAndAllReportRecipients : Bool)
    (_extent : Article770StayExtent) : Bool :=
  applicationNotifiedToBailiffAndAllReportRecipients

def article771BailiffMustDistributePromptlyAsReported (noContestation
    judgmentDismissingContestationRendered : Bool) : Bool :=
  noContestation || judgmentDismissingContestationRendered

inductive Article772Frequency where
  | atLeastMonthly
  | atLeastQuarterly
  deriving Repr, DecidableEq

def article772RequiredDistributionFrequency (supportCreditor : Bool) : Article772Frequency :=
  if supportCreditor then .atLeastMonthly else .atLeastQuarterly

def article773CreditorMayParticipate (incomeSeizureRemainsBinding
    natureDateAmountNotifiedToAdministratorDebtorSeizingCreditorAndGarnishee
    supportingDocumentsProvided courtSatisfiedProductionImpossible : Bool) : Bool :=
  incomeSeizureRemainsBinding &&
    natureDateAmountNotifiedToAdministratorDebtorSeizingCreditorAndGarnishee &&
    (supportingDocumentsProvided || courtSatisfiedProductionImpossible)

def article774InterestTerms (claimNoticeDate : Date) (legalRate agreedRate : Nat) : Date × Nat :=
  (claimNoticeDate, min legalRate agreedRate)

def article774DifferenceClaimBarApplies (claimedDifferenceBetweenAgreedAndLegalRates
    legalRateApplicableForPeriod : Bool) : Bool :=
  claimedDifferenceBetweenAgreedAndLegalRates && legalRateApplicableForPeriod

def article775ContestAndHoldCompliant (interestedParty
    notifiedAdministratorDebtorAndSeizingCreditor : Bool) (daysSinceClaimNotice : Nat) : Bool :=
  interestedParty && notifiedAdministratorDebtorAndSeizingCreditor &&
    decide (daysSinceClaimNotice ≤ 15)

def article775AmountsWithheld (qualifyingContestationNotified decisionRendered : Bool) : Bool :=
  qualifyingContestationNotified && !decisionRendered

inductive Article776Rank where
  | executionCosts
  | proportionateSupportClaimSpecialSeizureDifference
  | priorClaims
  | hypothecaryClaims
  | unsecuredClaims
  deriving Repr, DecidableEq

def article776RankOrder : List Article776Rank :=
  [.executionCosts, .proportionateSupportClaimSpecialSeizureDifference, .priorClaims,
    .hypothecaryClaims, .unsecuredClaims]

def article776SupportSpecialPool (seizedForSupport ordinarySeizable : Nat) : Nat :=
  seizedForSupport - ordinarySeizable

/-- Checks the statutory threshold using doubled amounts, without a rounding
convention for half of an odd number of monetary units. -/
def article776SupportMinimumMet (amountDistributedToCreditor totalMonthlyDistribution
    supportDue : Nat) : Bool :=
  decide (min totalMonthlyDistribution (2 * supportDue) ≤ 2 * amountDistributedToCreditor)

def article776MarriageOrCivilUnionContractClaimPayable (allOtherClaimsDischarged : Bool) : Bool :=
  allOtherClaimsDischarged

def article776NotifyPayment (claimPaidInFull : Bool) : Bool :=
  claimPaidInFull

def article776MayGiveAcquittance (requested notifiedDebtorAndCreditor
    fifteenDaysExpired creditorContestedWithinPeriod : Bool) : Bool :=
  requested && notifiedDebtorAndCreditor && fifteenDaysExpired && !creditorContestedWithinPeriod

def article777MinisterMaySetClerkAdministrationConditions (situationRequiresOrder : Bool) : Bool :=
  situationRequiresOrder

inductive Article778LegacyTerm where
  | collectiveActionFrench
  | collectiveRecourseFrench
  | generalWrit
  | jurisdictionFrenchForCourtOrTribunal
  | extrajudicialFees
  | judicialFees
  | juridicalDay
  | nonJuridicalDay
  | incapacityMandate
  | garnishmentWrit
  | possessionOrEjectmentWrit
  | habeasCorpusWrit
  | qualifyingMailVariants
  | oldCodeArticle33OrExtraordinaryRemedy
  | boundaryMinutes
  | practiceRules
  | judicialSale
  deriving Repr, DecidableEq

inductive Article778WritContext where
  | notice
  | noticeOfExecution
  | order
  | substitutionUnnecessary
  deriving Repr, DecidableEq

/-- Classified terminology. The bilingual strings preserve the output terms
of article 778; the caller resolves whether a legacy phrase falls in the
classified category and, where relevant, which context applies. -/
def article778Terminology (french : Bool) (writContext : Article778WritContext) :
    Article778LegacyTerm → Option String
  | .collectiveActionFrench => if french then some "action collective" else none
  | .collectiveRecourseFrench => if french then some "action" else none
  | .generalWrit =>
      match writContext with
      | .notice => some (if french then "avis" else "notice")
      | .noticeOfExecution => some (if french then "avis d’exécution" else "notice of execution")
      | .order => some (if french then "ordonnance" else "order")
      | .substitutionUnnecessary => none
  | .jurisdictionFrenchForCourtOrTribunal => if french then some "compétence" else none
  | .extrajudicialFees => some (if french then "honoraires" else "professional fees")
  | .judicialFees => none
  | .juridicalDay => some (if french then "jour ouvrable" else "working day")
  | .nonJuridicalDay => some (if french then "jour férié" else "holiday")
  | .incapacityMandate => some (if french then "mandat de protection" else "protection mandate")
  | .garnishmentWrit => some (if french then "ordonnance de saisie en mains tierces"
      else "order to seize property in the hands of a third person")
  | .possessionOrEjectmentWrit => some (if french then "ordonnance d’expulsion" else "eviction order")
  | .habeasCorpusWrit => some (if french then "ordonnance en habeas corpus" else "habeas corpus order")
  | .qualifyingMailVariants => some (if french then "poste recommandée" else "registered mail")
  | .oldCodeArticle33OrExtraordinaryRemedy => some
      (if french then "pourvoi en contrôle judiciaire prévu au Code de procédure civile (chapitre C-25.01)"
      else "application for judicial review under the Code of Civil Procedure (chapter C-25.01)")
  | .boundaryMinutes => some (if french then "procès-verbal d’abornement"
      else "minutes of the boundary-marking operations")
  | .practiceRules => some (if french then "règlement du tribunal" else "court regulations")
  | .judicialSale => some (if french then "vente sous contrôle de justice" else "sale under judicial authority")

/-- Distinguishes statutory deletion from terms with no substitution in
the chosen language. -/
def article778DeletesTerm (writContext : Article778WritContext)
    (term : Article778LegacyTerm) : Bool :=
  term == .judicialFees || (term == .generalWrit && writContext == .substitutionUnnecessary)

def article778EnglishTribunalPracticeRules : String :=
  "tribunal regulations"

def article782ReferenceReplacement (referenceInActOrStatutoryInstrumentToFormerCode : Bool)
    (correspondingNewProvision : Option Provision) : Option Provision :=
  if referenceInActOrStatutoryInstrumentToFormerCode then correspondingNewProvision else none

end QuebecLaw.CivilProcedure
