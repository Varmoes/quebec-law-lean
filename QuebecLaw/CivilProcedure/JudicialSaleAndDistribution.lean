namespace QuebecLaw.CivilProcedure

def article747BailiffMaySetReservePrice (propertyOfferedForSale : Bool) : Bool :=
  propertyOfferedForSale

def article747BailiffMaySeekExpertAppraisal (propertyNatureOrValueJustifies : Bool) : Bool :=
  propertyNatureOrValueJustifies

structure ExecutionSaleNoticeFacts where
  natureMethodChargesTermsAndConditionsSetOut : Bool
  publishedInMinistersSalesRegister : Bool
  propertyIsImmovable : Bool
  publishedInLandRegister : Bool
  deriving Repr

def ExecutionSaleNoticeFacts.article748RequirementsMet (facts : ExecutionSaleNoticeFacts) : Bool :=
  facts.natureMethodChargesTermsAndConditionsSetOut && facts.publishedInMinistersSalesRegister &&
    (!facts.propertyIsImmovable || facts.publishedInLandRegister)

def article748BailiffMayFurtherPublicizeSale (debtorOrCreditorRequestedAtOwnExpense
    aimsForBetterRealization : Bool) : Bool :=
  debtorOrCreditorRequestedAtOwnExpense && aimsForBetterRealization

def article749PublicationLeadTimeMet (daysBeforeScheduledSale : Nat) : Bool :=
  decide (30 ≤ daysBeforeScheduledSale)

inductive ExecutionSaleNoticeRecipient where
  | debtor
  | garnishee
  | creditor (advisedBailiffOfClaim registeredRightOnProperty requestedAddressRegistration : Bool)
  | other
  deriving Repr, DecidableEq

def article749RecipientMustBeNotifiedWithoutDelay : ExecutionSaleNoticeRecipient → Bool
  | .debtor | .garnishee => true
  | .creditor advised registered address => advised || (registered && address)
  | .other => false

def article749MustRecordSaleDidNotOccur (saleDidNotTakePlace : Bool) : Bool :=
  saleDidNotTakePlace

def article749MustNotifyLandRegistrarOfNonSale (saleDidNotTakePlace noticePublishedInLandRegister :
    Bool) : Bool :=
  saleDidNotTakePlace && noticePublishedInLandRegister

def article750BailiffMayConsiderRepresentations (debtorCreditorOrInterestedThirdPerson
    concernsSaleMethodTermsOrReservePrice : Bool) : Bool :=
  debtorCreditorOrInterestedThirdPerson && concernsSaleMethodTermsOrReservePrice

def article750MayApplyToCourt (dissatisfiedWithBailiffsResponse : Bool)
    (daysBeforeSale : Nat) : Bool :=
  dissatisfiedWithBailiffsResponse && decide (daysBeforeSale ≤ 10)

def article750ChallengeStaysSale (courtOrderedStay : Bool) : Bool :=
  courtOrderedStay

/-- Assumes a stay is actually effective. A pending challenge under article 750
is not alone sufficient to trigger this rule. -/
def article751StayNoticeMustBePublished (saleStayed : Bool) : Bool :=
  saleStayed

inductive ExecutionSaleAfterStayNotice where
  | recordSaleCanProceedOnOriginalDateInSalesRegister
  | publishNewSaleNotice
  deriving Repr, DecidableEq

def article751ActionWhenStayLifted (saleCanProceedOnOriginalDate : Bool) :
    ExecutionSaleAfterStayNotice :=
  if saleCanProceedOnOriginalDate then .recordSaleCanProceedOnOriginalDateInSalesRegister
  else .publishNewSaleNotice

/-- The conducting bailiff may sign for the owner. The purchaser pays the bailiff. -/
def article752BailiffDeemedToRepresentOwnerForSale (bailiffConductingSale : Bool) : Bool :=
  bailiffConductingSale

inductive ExecutionTenderCallKind where
  | invitation
  | publicCall
  deriving Repr, DecidableEq

def article753PermittedTenderCallKinds : List ExecutionTenderCallKind :=
  [.invitation, .publicCall]

def article753CallInformationSufficient (informationAllowsTimelyTenders : Bool) : Bool :=
  informationAllowsTimelyTenders

def article753HighestTenderMustBeAccepted (conditionsMakeItLessAdvantageousThanLowerTender
    priceCommerciallyReasonable : Bool) : Bool :=
  !conditionsMakeItLessAdvantageousThanLowerTender && priceCommerciallyReasonable

structure ExecutionAuctionNoticeFacts where
  natureOfPropertyAndSufficientBiddingInformationIncluded : Bool
  reservePriceStatedIfAny : Bool
  bailiffAndApplicableAuctioneerNamesAndContactsIncluded : Bool
  electronicBidsPermitted : Bool
  electronicBidMethodPeriodAndClosingDateStated : Bool
  deriving Repr

def ExecutionAuctionNoticeFacts.article754RequirementsMet (facts : ExecutionAuctionNoticeFacts) :
    Bool :=
  facts.natureOfPropertyAndSufficientBiddingInformationIncluded && facts.reservePriceStatedIfAny &&
    facts.bailiffAndApplicableAuctioneerNamesAndContactsIncluded &&
    (!facts.electronicBidsPermitted || facts.electronicBidMethodPeriodAndClosingDateStated)

inductive ExecutionAuctionManagementOption where
  | refuseBid
  | withdrawAndReofferWithOrWithoutReserve
  | endSale
  deriving Repr, DecidableEq

def article754AuctionManagementOptions (inCreditorsOrDebtorsInterest : Bool) :
    List ExecutionAuctionManagementOption :=
  if inCreditorsOrDebtorsInterest then [.refuseBid, .withdrawAndReofferWithOrWithoutReserve, .endSale]
  else []

inductive ExecutionSecurityRestrictionSource where
  | issuersConstitutingActOrByLaws
  | instrumentGoverningIntermediatedSecuritiesAccount
  | agreementToWhichDebtorIsParty
  | unanimousShareholderAgreement
  | other
  deriving Repr, DecidableEq

def article755BailiffBoundBy : ExecutionSecurityRestrictionSource → Bool
  | .issuersConstitutingActOrByLaws | .instrumentGoverningIntermediatedSecuritiesAccount
  | .agreementToWhichDebtorIsParty => true
  | _ => false

def article755PurchaserSubjectTo : ExecutionSecurityRestrictionSource → Bool
  | .issuersConstitutingActOrByLaws | .unanimousShareholderAgreement => true
  | _ => false

def article755MaySeekCourtAuthorizedSale (restrictionsSignificantlyReduceValue : Bool) : Bool :=
  restrictionsSignificantlyReduceValue

def article755PurchaserMustBeInformedBeforehand (securitiesOrEntitlementsHaveRestrictions : Bool) :
    Bool :=
  securitiesOrEntitlementsHaveRestrictions

inductive UnsoldExecutionPropertyDisposition where
  | returnToOwner
  | mayGiveToCharity
  | mayOtherwiseDispose
  deriving Repr, DecidableEq

/-- Applies to property that cannot be sold. -/
def article756Disposition (ownerRefuses charityCanReceive : Bool) :
    UnsoldExecutionPropertyDisposition :=
  if !ownerRefuses then .returnToOwner
  else if charityCanReceive then .mayGiveToCharity
  else .mayOtherwiseDispose

def article757PostSaleNoticeRequirementsMet (publishedInSalesRegisterAsSoonAsSold
    statesPriceAndTerms noticeFiledWithCourtOffice : Bool) : Bool :=
  publishedInSalesRegisterAsSoonAsSold && statesPriceAndTerms && noticeFiledWithCourtOffice

/-- The court order may stand in place of the deed of sale or provide for forced
surrender, eviction or removal, as applicable. -/
def article758MaySeekOrder (purchaserRefusesToSignPayOrTakePossession tenDaysAfterSaleExpired :
    Bool) : Bool :=
  purchaserRefusesToSignPayOrTakePossession && tenDaysAfterSaleExpired

inductive RightSubjectToExecutionSale where
  | servitude
  | emphyteusisSuperficiesOrUnopenedSubstitution (priorOrPreferredClaimInCourtRecord : Bool)
  | lowRentalHousingAdministrativeEncumbrance
  | other
  deriving Repr, DecidableEq

def article759RealRightDischarged (includedInSaleTerms : Bool)
    (right : RightSubjectToExecutionSale) : Bool :=
  !includedInSaleTerms &&
    match right with
    | .servitude | .lowRentalHousingAdministrativeEncumbrance => false
    | .emphyteusisSuperficiesOrUnopenedSubstitution prior => prior
    | .other => true

def article759LeaseProtected (leaseInProgress registeredInAppropriateRegister : Bool) : Bool :=
  leaseInProgress && registeredInAppropriateRegister

/-- Qualifying future tax instalments remain payable on their original terms and are not collocated. -/
def article759SpecialTaxHypothecPreserved
    (legalHypothecSecuresQualifyingPublicBody specialMunicipalOrSchoolTaxNotYetDue
      paymentSpreadOverSeveralYears : Bool) : Bool :=
  legalHypothecSecuresQualifyingPublicBody && specialMunicipalOrSchoolTaxNotYetDue &&
    paymentSpreadOverSeveralYears

inductive ExecutionSaleAnnulmentGround where
  | purchaserRisksEvictionDueToUndischargedRealRight
  | purchaserPresumedWouldNotBuyGivenTrueDescription
  | debtorOrCreditorClearlyUnreasonableMarketPrice
  | debtorOrCreditorSeriousIrregularityNotRaisableWithReasonableDiligence
  | other
  deriving Repr, DecidableEq

def article760AnnulmentApplicationTimelyOnGround (propertyImmovable : Bool)
    (daysFromSaleToNotification : Nat) (ground : ExecutionSaleAnnulmentGround) : Bool :=
  ground != .other && decide (daysFromSaleToNotification ≤ if propertyImmovable then 60 else 20)

def article760ClerkMayCertifyNoAnnulmentApplication
    (strictPeriodExpired certificateRequested noApplicationFiled : Bool) : Bool :=
  strictPeriodExpired && certificateRequested && noApplicationFiled

/-- The ministerial factor is an exact numerator and positive denominator.
Values are in the same monetary unit. -/
def article761ImmovablePriceFloorMet (price municipalAssessment factorNumerator factorDenominator :
    Nat) (courtConvincedCannotSellAtFloorWithinAcceptableTime : Bool) : Bool :=
  courtConvincedCannotSellAtFloorWithinAcceptableTime ||
    (decide (0 < factorDenominator) &&
      decide (municipalAssessment * factorNumerator ≤ 2 * price * factorDenominator))

def article761MarketValueCriterionMet (priceCorrespondsToMarketValueAsFarAsPossibleInCircumstances :
    Bool) : Bool :=
  priceCorrespondsToMarketValueAsFarAsPossibleInCircumstances

inductive ExecutionDistributionFundsSource where
  | bailiffSaleOrMoneySeizure
  | periodicDebtorIncomeCollectedByBailiff
  | periodicDebtorIncomeCollectedByClerk
  deriving Repr, DecidableEq

inductive ExecutionDistributor where
  | bailiff
  | clerk
  deriving Repr, DecidableEq

def article762Distributor : ExecutionDistributionFundsSource → ExecutionDistributor
  | .bailiffSaleOrMoneySeizure | .periodicDebtorIncomeCollectedByBailiff => .bailiff
  | .periodicDebtorIncomeCollectedByClerk => .clerk

/-- Options include professional assistance with collocation or a facilitative court order. -/
def article762BailiffMaySeekAdditionalDistributionAssistance
    (bailiffConsidersItNecessary : Bool) : Bool :=
  bailiffConsidersItNecessary

/-- Measured from sale, delivery of seized money or an affirmative garnishee declaration, as applicable. -/
def article763ReportFiledTimely (daysFromApplicableTrigger : Nat) : Bool :=
  decide (daysFromApplicableTrigger ≤ 30)

/-- Supporting documents include applicable prior appraisals, dealer confirmation
and the registrar-certified statement. -/
structure ExecutionReportContents where
  allRequiredSupportingDocumentsAttached : Bool
  requiredNamesAndContactInformationIncluded : Bool
  garnisheeDeclarationAndNonContestAndSaleTermsRecordedIfApplicable : Bool
  seizureRecordPublicationObjectionsAmountsAndApplicableExecutionMinutesStated : Bool
  multiplePersonsEntitledToProceedsOrSeizedMoney : Bool
  collocationSchemeIncluded : Bool
  deriving Repr

def ExecutionReportContents.article763RequirementsMet (facts : ExecutionReportContents) : Bool :=
  facts.allRequiredSupportingDocumentsAttached &&
    facts.requiredNamesAndContactInformationIncluded &&
    facts.garnisheeDeclarationAndNonContestAndSaleTermsRecordedIfApplicable &&
    facts.seizureRecordPublicationObjectionsAmountsAndApplicableExecutionMinutesStated &&
    (!facts.multiplePersonsEntitledToProceedsOrSeizedMoney || facts.collocationSchemeIncluded)

def article764BailiffMayCallCreditor (forPreparingExecutionReport
    concernsCertifiedEncumbranceOrFiledClaim : Bool) : Bool :=
  forPreparingExecutionReport && concernsCertifiedEncumbranceOrFiledClaim

def article764AdmissionEffectiveWithoutFurtherProcedure (creditorMakesAdmission : Bool) : Bool :=
  creditorMakesAdmission

end QuebecLaw.CivilProcedure
