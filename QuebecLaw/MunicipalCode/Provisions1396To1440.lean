namespace QuebecLaw.MunicipalCode.Provisions1396To1440

private def ifSaleDateChanged (changed changedDeadline defaultDeadline : Prop) : Prop :=
  (changed → changedDeadline) ∧ (¬ changed → defaultDeadline)

/-- C-27.1, art. 1022. Models annual and changed-sale-date preparation and approval. -/
def taxArrearsStatementSatisfied (saleDateChanged preparedInNovember preparedFourthPriorMonth completeColumns councilApproval : Prop) : Prop :=
  (ifSaleDateChanged saleDateChanged preparedFourthPriorMonth preparedInNovember) ∧ completeColumns ∧ councilApproval

/-- C-27.1, art. 1023. Models transmission on council order to the regional county and school bodies. -/
def arrearsExtractTransmissionSatisfied (councilOrders deadlineMet approvedExtract countyAndSchoolsReceived : Prop) : Prop :=
  councilOrders → deadlineMet ∧ approvedExtract ∧ countyAndSchoolsReceived

/-- C-27.1, art. 1024. Models the trigger for sending municipal arrears. -/
def schoolSaleTaxStatementRequired (schoolSaleStatementReceived alreadyTransmitted : Prop) : Prop :=
  schoolSaleStatementReceived ∧ ¬ alreadyTransmitted

/-- C-27.1, art. 1026. Models the deadline and list and notice duties. -/
def annualTaxSaleListSatisfied (beforeEighthDayOfSecondPriorMonth listComplete publicAuctionNoticeComplete : Prop) : Prop :=
  beforeEighthDayOfSecondPriorMonth ∧ listComplete ∧ publicAuctionNoticeComplete

/-- C-27.1, art. 1026.1. Models the resale provision and remote-bidding prerequisite. -/
def deferredPaymentDecisionSatisfied (allowsPaymentPeriod prescribesResaleMethod requiresRemoteBids : Prop) : Prop :=
  (allowsPaymentPeriod → prescribesResaleMethod) ∧ (requiresRemoteBids → allowsPaymentPeriod)

/-- C-27.1, art. 1026.2. Models council-authorized substitution on first bidder default. -/
def secondBidderSubstitutionAuthorized (councilDecision highestBidderDefault termsPrescribed resaleOnSecondDefaultPrescribed : Prop) : Prop :=
  councilDecision ∧ highestBidderDefault ∧ termsPrescribed ∧ resaleOnSecondDefaultPrescribed

/-- C-27.1, art. 1026.3. Models disclosure of applicable decisions and required remote-bidding information. -/
def remoteAuctionNoticeSatisfied (councilDecisionsDisclosed remote methodAndTimingDisclosed closingDateDisclosed : Prop) : Prop :=
  councilDecisionsDisclosed ∧ (remote → methodAndTimingDisclosed ∧ closingDateDisclosed)

/-- C-27.1, art. 1027. Models publication and first-copy duties. -/
def taxSalePublicationSatisfied (ordinaryLocalPublication twoNewspaperPublications properMonth registrarCopyAtFirstPublication : Prop) : Prop :=
  ordinaryLocalPublication ∧ twoNewspaperPublications ∧ properMonth ∧ registrarCopyAtFirstPublication

/-- C-27.1, art. 1028. Models individual registered notice trigger and domicile exception. -/
def registeredAuctionNoticeRequired (propertyToBeSold ownerListedOnCurrentRoll knownQuebecDomicile : Prop) : Prop :=
  propertyToBeSold ∧ ownerListedOnCurrentRoll ∧ knownQuebecDomicile

/-- C-27.1, art. 1029. Models summary identification and the classified cadastral abbreviation exception. -/
def immovableDescriptionSatisfied (abridgmentApplies landDescribed immovableSummarized identifiersPossible identifiersGiven : Prop) : Prop :=
  abridgmentApplies ∨ (landDescribed ∧ immovableSummarized ∧ (identifiersPossible → identifiersGiven))

/-- C-27.1, art. 1030. Models selection and announced amounts at sale. -/
def taxSalePropertyEligible (onList taxesStillDue amountAnnouncedIncludingCosts : Prop) : Prop :=
  onList ∧ taxesStillDue ∧ amountAnnouncedIncludingCosts

/-- C-27.1, art. 1031. Models the required opposition route. -/
def taxSaleSuspensionRoute (oppositionInCompetentCourt : Prop) : Prop :=
  oppositionInCompetentCourt

/-- C-27.1, art. 1032. Models the strict $1,000 threshold for an optional certified statement. -/
def certifiedLandStatementMayBeObtained (amountToApportionInCents : Nat) (clerkConsidersNecessary : Prop) : Prop :=
  100000 < amountToApportionInCents ∧ clerkConsidersNecessary

/-- C-27.1, art. 1034. Models the immediate-payment default. -/
def immediatePurchasePaymentRequired (prescribedPaymentPeriod : Prop) : Prop :=
  ¬ prescribedPaymentPeriod

/-- C-27.1, art. 1035. Models the mandatory adjournment trigger. -/
def failedAuctionRequiresAdjournment (noOffer allAdvertisedPropertiesSold : Prop) : Prop :=
  noOffer ∨ ¬ allAdvertisedPropertiesSold

/-- C-27.1, art. 1036. Models the payment-triggered certificate duty. -/
def paidSaleCertificateSatisfied (purchasePaid signedInDuplicate givenToPurchaser : Prop) : Prop :=
  purchasePaid → signedInDuplicate ∧ givenToPurchaser

/-- C-27.1, art. 1037. Models the application and three-full-day notice gate. -/
def possessionApplicationNoticeSatisfied (deliveryRefused servedPartyRefusing competentSuperiorCourtJudge : Prop) (fullNoticeDays : Nat) : Prop :=
  deliveryRefused ∧ servedPartyRefusing ∧ competentSuperiorCourtJudge ∧ 3 ≤ fullNoticeDays

/-- C-27.1, art. 1038. Models local-municipality tax-sale bidding authority through its approved representative. -/
def municipalityMayBuyAtTaxAuction (localImmovable offeredForMunicipalOrSchoolTaxes councilAuthorizedAgent : Prop) : Prop :=
  localImmovable ∧ offeredForMunicipalOrSchoolTaxes ∧ councilAuthorizedAgent

/-- C-27.1, art. 1039. Models redemption component arithmetic in hundredths of the input unit, before rounding. -/
def municipalPurchaseRedemptionBase (purchasePrice taxesOrDueInstalments : Nat) : Nat :=
  110 * purchasePrice + 100 * taxesOrDueInstalments

/-- C-27.1, art. 1041. Models county list and local special notice after adjudication. -/
def localSaleNotificationSatisfied (transmittedWithinFifteenDays listWithRequiredDetails ownerOrOccupantNotifiedWithoutDelay : Prop) : Prop :=
  transmittedWithinFifteenDays ∧ listWithRequiredDetails ∧ ownerOrOccupantNotifiedWithoutDelay

/-- C-27.1, art. 1042. Models the ten-day transmission period. -/
def landRegistrarSaleListTimely (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 10

/-- C-27.1, art. 1043. Models the one-year unredeemed adjudication rule. -/
def taxSaleAbsoluteOwnershipApplies (yearExpired propertyBoughtBackOrRedeemed : Prop) : Prop :=
  yearExpired ∧ ¬ propertyBoughtBackOrRedeemed

/-- C-27.1, art. 1044. Models ordinary and early deed entitlement. -/
def taxSaleDeedEntitlement (certificateShown interimTaxesProven yearExpired ownerOrRepresentativeConsents priorOrHypothecaryCreditorsConsent consentAttestedInDeed : Prop) : Prop :=
  certificateShown ∧ interimTaxesProven ∧ (yearExpired ∨ (ownerOrRepresentativeConsents ∧ priorOrHypothecaryCreditorsConsent ∧ consentAttestedInDeed))

/-- C-27.1, art. 1045. Models execution in the county's name with witness or notarial form. -/
def taxSaleDeedExecutionSatisfied (countyName clerkTreasurerExecutes twoSigningWitnesses notarialMinute : Prop) : Prop :=
  countyName ∧ clerkTreasurerExecutes ∧ (twoSigningWitnesses ∨ notarialMinute)

/-- C-27.1, art. 1046. Models joint responsibility for diligent deed registration. -/
def taxSaleRegistrationDutySatisfied (wardenEnsures clerkEnsures promptlyRegistered : Prop) : Prop :=
  wardenEnsures ∧ clerkEnsures ∧ promptlyRegistered

/-- C-27.1, art. 1047. Models purchaser liability for both costs. -/
def deedAndRegistrationCostLiabilitySatisfied (deedCostsPayableByPurchaser registrationCostsPayableByPurchaser : Prop) : Prop :=
  deedCostsPayableByPurchaser ∧ registrationCostsPayableByPurchaser

/-- C-27.1, art. 1048. Models the trigger for transfers limited to preemption and previously acquired rights. -/
def prePatentSaleTransfersLimitedRights (adjudgedAndSoldBeforeStateLettersPatent : Prop) : Prop :=
  adjudgedAndSoldBeforeStateLettersPatent

/-- C-27.1, art. 1049. Models the three-year cap on 15% annual interest for nonexistent property. -/
def nonexistentPropertyInterestYearLimit (years : Nat) : Nat :=
  min years 3

/-- C-27.1, art. 1050. Models the one-year prescription trigger. -/
def taxSaleChallengePrescribed (oneYearSinceSale : Prop) : Prop :=
  oneYearSinceSale

/-- C-27.1, art. 1051. Models the general bar, subject to article 1052. -/
def judicialAdvertisementBarsTaxSale (propertyOnPublishedList advertisedForJudicialSale : Prop) : Prop :=
  propertyOnPublishedList ∧ advertisedForJudicialSale

/-- C-27.1, art. 1052. Models municipal sale permission after discontinuance by the ten-day checkpoint. -/
def judicialDiscontinuanceExceptionApplies (proceedingsDiscontinued : Prop) (daysInAdvance : Nat) : Prop :=
  proceedingsDiscontinued ∧ 10 ≤ daysInAdvance

/-- C-27.1, art. 1053. Models standing to intervene to seek a final judgment. -/
def beneficiaryMunicipalityMayIntervene (municipalityWouldBenefit advertisedJudicialSale judicialSaleProceedingsSuspended : Prop) : Prop :=
  municipalityWouldBenefit ∧ advertisedJudicialSale ∧ judicialSaleProceedingsSuspended

/-- C-27.1, art. 1054. Models the exclusive statutory defendant criterion for the identified actions. -/
def taxSaleActionDefendantEligible (municipalityCouncilOrOfficersInDefault : Prop) : Prop :=
  municipalityCouncilOrOfficersInDefault

/-- C-27.1, art. 1055. Models all three required consent classes. -/
def rescissionByConsentAllowed (interestedMunicipalitiesConsent ownerConsents purchaserConsents : Prop) : Prop :=
  interestedMunicipalitiesConsent ∧ ownerConsents ∧ purchaserConsents

/-- C-27.1, art. 1056. Models the next-year same-title resale prohibition. -/
def followingYearTaxResaleProhibited (soldForTaxDefaultUnderTitle proposedResaleFollowingYearUnderTitle : Prop) : Prop :=
  soldForTaxDefaultUnderTitle ∧ proposedResaleFollowingYearUnderTitle

/-- C-27.1, art. 1057. Models owner or representative, one-year period and reimbursement gate. -/
def ownerTaxSaleRedemptionAllowed (ownerOrRepresentative withinYear paidRegionalClerkWithCertifiedCostsAndInterest : Prop) : Prop :=
  ownerOrRepresentative ∧ withinYear ∧ paidRegionalClerkWithCertifiedCostsAndInterest

/-- C-27.1, art. 1058. Models third-person redemption gate. -/
def thirdPersonRedemptionAllowed (earlyDeedGranted inOriginalOwnersNameAndBenefit ordinaryRedemptionTermsMet : Prop) : Prop :=
  ¬ earlyDeedGranted ∧ inOriginalOwnersNameAndBenefit ∧ ordinaryRedemptionTermsMet

/-- C-27.1, art. 1059. Models the 15-day notice duty and recipients. -/
def redemptionNoticeTimely (days : Nat) (notifiedLocalMunicipalityAndPurchaser : Prop) : Prop :=
  days ≤ 15 ∧ notifiedLocalMunicipalityAndPurchaser

/-- C-27.1, art. 1060. Models retention pending payment for necessary repairs or improvements. -/
def purchaserMayRetainRedeemedProperty (qualifyingIndemnityOwed indemnityPaid : Prop) : Prop :=
  qualifyingIndemnityOwed ∧ ¬ indemnityPaid

/-- C-27.1, art. 1060.1. Models municipal borrowing by issuing bonds, notes or other securities for purposes within municipal jurisdiction. -/
def municipalSecuritiesBorrowingAuthorized (purposeWithinJurisdiction qualifyingSecuritiesUsed : Prop) : Prop :=
  purposeWithinJurisdiction ∧ qualifyingSecuritiesUsed

/-- C-27.1, art. 1061. Models the specified works and funding route to Minister-only approval. -/
def localMinisterOnlyWorkFundingRoute (eligibleWorks repaymentByGeneralRevenues repaymentByAllImmovableOwners : Prop) : Prop :=
  eligibleWorks ∧ (repaymentByGeneralRevenues ∨ repaymentByAllImmovableOwners)

/-- C-27.1, art. 1061.0.1. Models the three Minister-only objects, with references to Education Act sections 272.10 and 272.12 and Ministère des Transports Act section 12.21.11. -/
def educationOrTransportLoanMinisterOnly (educationLandTransferAndPreTransferWork educationAmountOwing sharedTransportContribution : Prop) : Prop :=
  educationLandTransferAndPreTransferWork ∨ educationAmountOwing ∨ sharedTransportContribution

end QuebecLaw.MunicipalCode.Provisions1396To1440
