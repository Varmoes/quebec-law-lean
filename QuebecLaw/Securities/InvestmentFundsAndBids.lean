namespace QuebecLaw.Securities.InvestmentFundsAndBids

def fundOperationsCompliant (management stewardship safekeeping assetComposition governance
    conflictsOfInterest : Prop) : Prop :=
  management ∧ stewardship ∧ safekeeping ∧ assetComposition ∧ governance ∧ conflictsOfInterest

def alternativeTrusteeAuthorized (legalPerson notTrustCompanyUnderTrustAct
    authorityAuthorized civilCodeRequirementsMet : Prop) : Prop :=
  legalPerson ∧ notTrustCompanyUnderTrustAct ∧ authorityAuthorized ∧ civilCodeRequirementsMet

def ordinaryMailReceiptPresumed (documentUnderTitle sentByMail : Prop) : Prop :=
  documentUnderTitle ∧ sentByMail

def fundDocumentTransmissionCompliant (dealerReceivesClientOrderForQualifyingFundSecurities
    prescribedDocumentSent withinRegulatoryTime : Prop) : Prop :=
  dealerReceivesClientOrderForQualifyingFundSecurities →
    prescribedDocumentSent ∧ withinRegulatoryTime

inductive NoticeRoute where
  | section109_7Dealer | otherCase

/-- Section 109.8 uses the qualifying fund classification as an input. -/
def holderNoticePermitted (route : NoticeRoute)
    (qualifyingHolder holderIsDealer recipientSentPrescribedExecutionNotice
     recipientIsSection109_7Dealer : Prop) (elapsedDaysAfterReceipt : Nat) : Prop :=
  qualifyingHolder ∧ ¬ holderIsDealer ∧ recipientSentPrescribedExecutionNotice ∧
    elapsedDaysAfterReceipt ≤ 2 ∧
    (match route with
     | .section109_7Dealer => recipientIsSection109_7Dealer
     | .otherCase => ¬ recipientIsSection109_7Dealer)

def purchaseOrRepurchaseTakesEffect (compliantHolderNotice dealerReceivesNotice : Prop) :
    Prop :=
  compliantHolderNotice ∧ dealerReceivesNotice

/-- All amounts use the same monetary unit and correspond to the holding at issue. -/
def purchaseOrRepurchasePayment (pricePaid netAssetValueOnNoticeReceipt commissions
    subscriptionFees : Nat) : Nat :=
  min pricePaid netAssetValueOnNoticeReceipt + commissions + subscriptionFees

def isTakeOverBid (directOrIndirectAcquisitionOffer offerorIsIssuer
    inPrescribedAcquisitionClass : Prop) : Prop :=
  directOrIndirectAcquisitionOffer ∧ ¬ offerorIsIssuer ∧ inPrescribedAcquisitionClass

def isIssuerBid (directOrIndirectAcquisitionOrRedemptionOfferOrTransaction offerorIsIssuer
    inPrescribedAcquisitionOrRedemptionClass : Prop) : Prop :=
  directOrIndirectAcquisitionOrRedemptionOfferOrTransaction ∧ offerorIsIssuer ∧
    inPrescribedAcquisitionOrRedemptionClass

def bidConductCompliant (makesTakeOverOrIssuerBid followsRegulatoryConditions : Prop) : Prop :=
  makesTakeOverOrIssuerBid → followsRegulatoryConditions

inductive BoardResponse where
  | recommendsAcceptance | recommendsRejection | makesNoRecommendation

def boardResponseRequired (takeOverBidMade : Prop) : Prop := takeOverBidMade

def boardResponseCompliant (response : BoardResponse)
    (boardDeterminedResponse madeChosenRecommendation issuedNoRecommendationStatement
    followsRegulatoryConditions : Prop) : Prop :=
  boardDeterminedResponse ∧ followsRegulatoryConditions ∧
    (match response with
     | .recommendsAcceptance | .recommendsRejection => madeChosenRecommendation
     | .makesNoRecommendation => issuedNoRecommendationStatement)

def individualRecommendationPermitted (individualOffereeDirectorOrOfficer recommendsAcceptanceOrRejection
    followsRegulatoryConditions : Prop) : Prop :=
  individualOffereeDirectorOrOfficer ∧ recommendsAcceptanceOrRejection ∧ followsRegulatoryConditions

/-- Section 115 treats the applicable threshold and prescribed prohibitions as
regulatory inputs and preserves the French reference to emprise. -/
def jointDisclosureTriggered (acquiredOwnershipOrControlOrEmprise prescribedReportingIssuerClass
    reachedPrescribedPercentageWithConcertParty : Prop) : Prop :=
  acquiredOwnershipOrControlOrEmprise ∧ prescribedReportingIssuerClass ∧
    reachedPrescribedPercentageWithConcertParty

def jointDisclosureCompliant (publishedTogether filedTogether followsRegulatoryConditions
    observesPrescribedTransactionProhibitions : Prop) : Prop :=
  publishedTogether ∧ filedTogether ∧ followsRegulatoryConditions ∧
    observesPrescribedTransactionProhibitions

end QuebecLaw.Securities.InvestmentFundsAndBids
