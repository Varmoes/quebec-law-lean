namespace QuebecLaw.Property

inductive Article1339BondIssuer where
  | publicIssuerOrGuarantorListedInParagraph2
  | canadianPublicServiceOperator (authorizedToImposeTariff : Bool)
  | subsidyBacked (qualifyingUndertakingToTrustee : Bool)
  | company (firstHypothecOnImmovableOrPresumedSoundSecurities
      firstHypothecOnEquipment regularInterestServiceForTenFinancialYears
      commonOrPreferredSharesPresumedSound : Bool)
  | authorizedDepositInstitution

inductive Article1339Investment where
  | immovableOwnershipTitle
  | bondOrEvidenceOfIndebtedness (issuer : Article1339BondIssuer)
  | hypothecaryClaim (immovableInQuebec capitalAndInterestPubliclyGuaranteedOrSecured : Bool)
      (claimAmount propertyValue equalOrPriorClaims qualifyingSecuredExcess : Nat)
  | preferredShares (fullyPaid commonSharesPresumedSound
      dividendsPaidOnAllPreferredSharesForFiveFinancialYears : Bool)
  | commonShares (continuousDisclosureForThreeYears recognizedExchange : Bool)
      (adjustedMarketCapitalization governmentThreshold : Nat)
  | fundOrPrivateTrustSecurities (continuousDisclosureForThreeYears : Bool)
      (presumedSoundPortfolioValue totalPortfolioValue : Nat)
  | other

/-- Article 1339. The 80% boundary is applied after deducting equal and prior claims
    from the property's value. Coverage of the excess must come from a permitted source. -/
def Article1339Investment.presumedSound : Article1339Investment → Bool
  | .immovableOwnershipTitle => true
  | .bondOrEvidenceOfIndebtedness issuer =>
    match issuer with
    | .publicIssuerOrGuarantorListedInParagraph2 | .authorizedDepositInstitution => true
    | .canadianPublicServiceOperator tariff => tariff
    | .subsidyBacked undertaking => undertaking
    | .company firstOnImmovableOrSecurities firstOnEquipment tenYears soundShares =>
      firstOnImmovableOrSecurities || (firstOnEquipment && tenYears) || soundShares
  | .hypothecaryClaim inQuebec fullGuarantee amount value equalOrPrior securedExcess =>
    let adjustedValue := value - equalOrPrior
    inQuebec && (fullGuarantee || decide (5 * (amount - securedExcess) ≤ 4 * adjustedValue))
  | .preferredShares fullyPaid commonSound fiveYears => fullyPaid && (commonSound || fiveYears)
  | .commonShares threeYears recognizedExchange capitalization threshold =>
    threeYears && recognizedExchange && decide (threshold < capitalization)
  | .fundOrPrivateTrustSecurities threeYears soundValue totalValue =>
    threeYears && decide (0 < totalValue ∧ soundValue ≤ totalValue ∧ 3 * totalValue ≤ 5 * soundValue)
  | .other => false

/-- Article 1340. The default must be that of the issuer or borrower covered by the rule. -/
def investmentNotProhibitedByArticle1340
    (wouldAcquireMoreThanFivePercentOfCompanyShares
      acquisitionOrLoanInvolvesIssuerOrBorrowerInSpecifiedPaymentDefault : Bool) : Bool :=
  !wouldAcquireMoreThanFivePercentOfCompanyShares &&
    !acquisitionOrLoanInvolvesIssuerOrBorrowerInSpecifiedPaymentDefault

def investmentSelectionFactorsConsidered
    (yieldAndAnticipatedCapitalGainConsidered diversificationFeasible
      seeksDiversificationAndConditionAppropriateIncomeMix : Bool) : Bool :=
  yieldAndAnticipatedCapitalGainConsidered &&
    (!diversificationFeasible || seeksDiversificationAndConditionAppropriateIncomeMix)

/-- Article 1341. The notice period is measured in days, with zero for repayment on demand. -/
def administratorMayDepositEntrustedMoney (noticeDays : Nat)
    (qualifyingFinancialInstitution fullyGuaranteedByAMF courtAuthorizedAndConditionsMet : Bool) :
    Bool :=
  qualifyingFinancialInstitution &&
    (decide (noticeDays ≤ 30) || fullyGuaranteedByAMF || courtAuthorizedAndConditionsMet)

/-- Article 1342. Replacement securities must replace securities the administrator held. -/
def administratorMayMaintainExistingOrReplacementInvestment
    (existingOnTakingOffice replacesHeldSecuritiesFollowingReorganizationWindingUpOrAmalgamation :
      Bool) : Bool :=
  existingOnTakingOffice || replacesHeldSecuritiesFollowingReorganizationWindingUpOrAmalgamation

/-- Article 1343. -/
def administratorPresumedPrudentForInvestments (compliedWithSection : Bool) : Bool :=
  compliedWithSection

def administratorLiableWithoutFurtherProofOfFault
    (madeUnauthorizedInvestment lossResultsFromInvestment : Bool) : Bool :=
  madeUnauthorizedInvestment && lossResultsFromInvestment

inductive AdministrationInvestmentName where
  | administrator
  | beneficiary
  | other

/-- Article 1344. -/
def investmentNamingMeetsArticle1344
    (name : AdministrationInvestmentName) (administratorIdentifiedAsActingInThatCapacity : Bool) :
    Bool :=
  administratorIdentifiedAsActingInThatCapacity && match name with
    | .other => false
    | _ => true

/-- Article 1345. The alternative assessment accounts for object, circumstances and accounting practices. -/
def administrationApportionmentMeetsArticle1345
    (constitutingActSufficientlyIndicatesApportionment followedStipulationsAndManifestIntent
      equitableConsideringRequiredFactors : Bool) : Bool :=
  if constitutingActSufficientlyIndicatesApportionment then followedStipulationsAndManifestIntent
  else equitableConsideringRequiredFactors

inductive AdministrationExpense where
  | insuranceMinorRepairsOrOrdinaryAdministration
  | remunerationOrReasonableJointAdministrationExpense
  | taxesOnAdministeredProperty
  | protectingRevenueBeneficiaryRights
  | judicialAccountCost
  | amortization (propertyForBeneficiaryPersonalUse : Bool)
  | capitalInvestmentOrAlienation
  | protectingCapitalBeneficiaryOrOwnership
  | taxesAttributableToCapital
  | other

inductive DefaultRevenueDebit where
  | all
  | half
  | noClassificationByArticle1346
  deriving DecidableEq

/-- Article 1346. These are general allocations, subject to the governing act and orders. -/
def defaultRevenueDebit (expense : AdministrationExpense) (courtOrderedOtherwise : Bool) :
    DefaultRevenueDebit :=
  match expense with
  | .insuranceMinorRepairsOrOrdinaryAdministration | .taxesOnAdministeredProperty => .all
  | .remunerationOrReasonableJointAdministrationExpense => .half
  | .protectingRevenueBeneficiaryRights =>
    if courtOrderedOtherwise then .noClassificationByArticle1346 else .all
  | .judicialAccountCost => if courtOrderedOtherwise then .noClassificationByArticle1346 else .half
  | .amortization false => .all
  | _ => .noClassificationByArticle1346

def administratorMaySpreadSubstantialExpenses
    (substantialExpenses maintainsRegularRevenue reasonablePeriod : Bool) : Bool :=
  substantialExpenses && maintainsRegularRevenue && reasonablePeriod

/-- Article 1347. This applies to the portion of an expenditure not debited to revenue. -/
def expensePortionGenerallyDebitedToCapital
    (expense : AdministrationExpense) (portionDebitedToRevenue : Bool) : Bool :=
  match expense with
  | .taxesAttributableToCapital => true
  | _ => !portionDebitedToRevenue

/-- Article 1348. The fallback date is death where it gave rise to the administration. -/
def netRevenueEntitlementStart {Date : Type}
    (actSpecifiedDate deathGivingRiseToAdministration : Option Date) (administrationBegan : Date) :
    Date :=
  actSpecifiedDate.getD (deathGivingRiseToAdministration.getD administrationBegan)

/-- Article 1349. -/
def periodicFruitsAndRevenueCountedDaily : Bool := true

def distributionDueDate {Date : Type} (statedDate : Option Date) (declarationDate : Date) : Date :=
  statedDate.getD declarationDate

inductive ExtinguishedRevenueRightItem where
  | unpaidFruitsOrRevenue
  | earnedButUncollectedFruitsOrRevenue
  | dividend (declaredDuringEntitlement : Bool)
  | other

/-- Article 1350. -/
def beneficiaryEntitledAtExtinction : ExtinguishedRevenueRightItem → Bool
  | .unpaidFruitsOrRevenue | .earnedButUncollectedFruitsOrRevenue => true
  | .dividend declaredDuringEntitlement => declaredDuringEntitlement
  | .other => false

/-- Article 1351. -/
def administratorSummaryAccountFrequencyMeetsArticle1351
    (summaryAccountRenderedToBeneficiaryAtLeastAnnually : Bool) : Bool :=
  summaryAccountRenderedToBeneficiaryAtLeastAnnually

/-- Article 1352. -/
def administrationAccountDetailSufficient (allowsVerificationOfAccuracy : Bool) : Bool :=
  allowsVerificationOfAccuracy

def interestedPersonMayApplyForExpertAudit
    (interestedPerson accountBeingRendered : Bool) : Bool :=
  interestedPerson && accountBeingRendered

/-- Article 1353. -/
def multipleAdministratorsMustRenderSingleAccount
    (dutiesDividedByLawActOrCourt divisionRespected : Bool) : Bool :=
  !(dutiesDividedByLawActOrCourt && divisionRespected)

/-- Article 1354. The access requirement applies at all times. -/
def administratorMustAllowBeneficiaryToExamineRecords
    (personIsBeneficiary booksOrVouchersRelateToAdministration : Bool) : Bool :=
  personIsBeneficiary && booksOrVouchersRelateToAdministration

end QuebecLaw.Property
