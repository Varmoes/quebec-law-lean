import Std

namespace QuebecLaw.Securities.MisrepresentationAndCivilActions

/-- Section 216, after an action under section 214 or 215 is established. -/
def missingDocumentDamagesDefence (provedOmissionNotAttributableToDefendant : Prop) : Prop :=
  provedOmissionNotAttributableToDefendant

/-- Section 217. -/
def distributionRescissionOrPriceRevisionAvailable (subscribedOrAcquiredInDistribution
    prospectusContainedMisrepresentation defendantProvedKnowledgeAtTransaction : Prop) : Prop :=
  subscribedOrAcquiredInDistribution ∧ prospectusContainedMisrepresentation ∧
    ¬ defendantProvedKnowledgeAtTransaction

/-- Section 218. The role names carry the required relationship to the distribution. -/
inductive DistributionDefendant where
  | issuerWhoseSecuritiesDistributed | holderWhoseSecuritiesDistributed
  | officerOrDirectorOfCoveredIssuerOrHolder | dealerUnderContractToCoveredIssuerOrHolder
  | attestationSignatureRequiredByRegulation

/-- Section 219. -/
def prospectusExpertClaimAvailable
    (opinionContainedMisrepresentation appearedWithExpertsConsent : Prop) : Prop :=
  opinionContainedMisrepresentation ∧ appearedWithExpertsConsent

/-- Section 220. -/
def prospectusDamagesDefence (issuerOrHolderWhoseSecuritiesDistributed
    provedPrudenceAndDiligence provedKnowledgeAtTransaction : Prop) : Prop :=
  provedKnowledgeAtTransaction ∨
    (¬ issuerOrHolderWhoseSecuritiesDistributed ∧ provedPrudenceAndDiligence)

/-- Section 221. -/
inductive ProspectusAlternativeSource where
  | informationIncorporatedInSimplifiedProspectus
  | prescribedOfferingMemorandum
  | authorityAuthorizedSubstituteDocument

/-- Section 222. -/
def bidRescissionOrPriceRevisionAvailable (disposedInResponseToTakeoverOrIssuerBid
    circularContainedMisrepresentation defendantProvedKnowledgeAtDisposal : Prop) : Prop :=
  disposedInResponseToTakeoverOrIssuerBid ∧ circularContainedMisrepresentation ∧
    ¬ defendantProvedKnowledgeAtDisposal

/-- Section 223. In the attestation branch, establish the applicable
regulatory conditions and resolve the bid-circular scope against the editions. -/
def bidDamagesDefendantCovered (offerorOrItsOfficerOrDirector
    misleadingExpertOpinionIncludedWithConsent attestationSignatureRequiredByRegulation : Prop) :
    Prop :=
  offerorOrItsOfficerOrDirector ∨ misleadingExpertOpinionIncludedWithConsent ∨
    attestationSignatureRequiredByRegulation

/-- Section 224. -/
def bidDamagesDefence (defendantIsOfferor provedPrudenceAndDiligence
    provedKnowledgeAtDisposal : Prop) : Prop :=
  provedKnowledgeAtDisposal ∨ (¬ defendantIsOfferor ∧ provedPrudenceAndDiligence)

/-- Section 225. -/
def offereeDocumentActionAvailable (heldOffereeSecuritiesAtBid defendantSigned
    misrepresentationInQualifyingOffereeTakeoverDocument : Prop) : Prop :=
  heldOffereeSecuritiesAtBid ∧ defendantSigned ∧ misrepresentationInQualifyingOffereeTakeoverDocument

/-- Section 225.0.1. -/
def forwardLookingInformationDefence (proximateAdequateCautionIdentifiesInformationAndRiskFactors
    proximateStatementOfMaterialFactorsOrAssumptions reasonableBasis
    inRequiredFinancialStatement inInitialPublicOfferingDocument : Prop) : Prop :=
  proximateAdequateCautionIdentifiesInformationAndRiskFactors ∧
    proximateStatementOfMaterialFactorsOrAssumptions ∧ reasonableBasis ∧
    ¬ inRequiredFinancialStatement ∧ ¬ inInitialPublicOfferingDocument

/-- Section 225.0.2, for transaction reliance on a misrepresenting document. -/
def mustProveDocumentRelianceForDistributionOrBid : Bool := false

/-- Section 225.2. The acquisition/disposition gateway operates separately
from the excluded transactions, including exempt prospectus distributions. -/
def secondaryMarketDivisionApplies (acquireOrDispose : Prop)
    (reportingIssuer closelyConnectedAndPubliclyTraded : Prop)
    (subscribeOrAcquireInProspectusDistribution subscribeOrAcquireInExemptDistribution
      exemptDistributionRestoredByRegulation takeoverOrIssuerBidTransaction
      bidTransactionRestoredByRegulation otherExcludedTransaction : Prop) : Prop :=
  acquireOrDispose ∧ (reportingIssuer ∨ closelyConnectedAndPubliclyTraded) ∧
    ¬ subscribeOrAcquireInProspectusDistribution ∧
    (subscribeOrAcquireInExemptDistribution → exemptDistributionRestoredByRegulation) ∧
    (takeoverOrIssuerBidTransaction → bidTransactionRestoredByRegulation) ∧
    ¬ otherExcludedTransaction

/-- Section 225.3, selected definition gates. -/
def isStatutoryDocument (writing filedOrFilingRequiredWithCoveredBody
    expectedToAffectSecurityPriceOrValue : Prop) : Prop :=
  writing ∧ (filedOrFilingRequiredWithCoveredBody ∨ expectedToAffectSecurityPriceOrValue)

def isCoreMaterialChangeReport (materialChangeReport relatesToIssuerFundManagerOrTheirOfficers :
    Prop) : Prop :=
  materialChangeReport ∧ relatesToIssuerFundManagerOrTheirOfficers

def isInfluentialPerson (controlPerson promoter insiderButNotDirectorOrOfficer
    investmentFundManagerOfIssuerThatIsInvestmentFund : Prop) : Prop :=
  controlPerson ∨ promoter ∨ insiderButNotDirectorOrOfficer ∨
    investmentFundManagerOfIssuerThatIsInvestmentFund

/-- Section 225.4. -/
def authorizationApplicationComplies (daysNotice : Nat)
    (statesFacts draftClaimAttached bailiffServiceOnConcernedParties
      anyRequiredClassApplicationMadeConcurrently : Prop) : Prop :=
  10 ≤ daysNotice ∧ statesFacts ∧ draftClaimAttached ∧ bailiffServiceOnConcernedParties ∧
    anyRequiredClassApplicationMadeConcurrently

def authorizationMeritsTest (courtFindsGoodFaith courtFindsReasonablePossibilityOfSuccess : Prop) :
    Prop :=
  courtFindsGoodFaith ∧ courtFindsReasonablePossibilityOfSuccess

/-- Section 225.5. Checks the post-authorization notice and press release. -/
def authorizationDisclosureComplies (daysFromGrantToAuthorityNotice : Nat)
    (promptPressRelease issuedWrittenNoticeWithReleaseCopy : Prop) : Prop :=
  daysFromGrantToAuthorityNotice ≤ 7 ∧ promptPressRelease ∧ issuedWrittenNoticeWithReleaseCopy

/-- Section 225.6. The three-month calculation is supplied by the caller. -/
def mayRequestAuthorizationPeremption (daysNotice : Nat)
    (interestedParty actionNotCommencedWithinThreeMonths servedOnParties : Prop) : Prop :=
  interestedParty ∧ actionNotCommencedWithinThreeMonths ∧ servedOnParties ∧ 30 ≤ daysNotice

/-- Section 225.7. -/
def abandonmentOrSettlementPermitted (courtSetTerms termsSatisfied : Prop) : Prop :=
  courtSetTerms ∧ termsSatisfied

/-- Shared event-window representation for sections 225.8–225.11.
Instants must use the same chronological scale. No end is supplied while the
misrepresentation remains uncorrected or the disclosure remains outstanding. -/
def inSecondaryMarketActionWindow (trigger transaction : Nat) (rectification : Option Nat) :
    Prop :=
  trigger ≤ transaction ∧
    match rectification with
    | some ending => transaction < ending
    | none => True

/-- Section 225.8, release of issuer document. -/
def issuerDocumentActionWindowApplies (transactionInWindow acquiredOrDisposedIssuerSecurity
    issuerOrRepresentativeReleasedMisrepresentingDocument : Prop) : Prop :=
  transactionInWindow ∧ acquiredOrDisposedIssuerSecurity ∧
    issuerOrRepresentativeReleasedMisrepresentingDocument

/-- Section 225.9, public oral statement of issuer representative. -/
def issuerOralStatementActionWindowApplies (transactionInWindow acquiredOrDisposedIssuerSecurity
    issuerRepresentativeMadeMisrepresentingPublicOralStatementAboutIssuerAffairs : Prop) : Prop :=
  transactionInWindow ∧ acquiredOrDisposedIssuerSecurity ∧
    issuerRepresentativeMadeMisrepresentingPublicOralStatementAboutIssuerAffairs

/-- Section 225.10, communication by influential person or representative. -/
def influentialPersonActionWindowApplies (transactionInWindow acquiredOrDisposedIssuerSecurity
    influentialPersonOrRepresentativeMadeQualifyingMisrepresentationAboutIssuer : Prop) : Prop :=
  transactionInWindow ∧ acquiredOrDisposedIssuerSecurity ∧
    influentialPersonOrRepresentativeMadeQualifyingMisrepresentationAboutIssuer

/-- Section 225.11, material change not disclosed in time. -/
def delayedDisclosureActionWindowApplies (transactionInWindow acquiredOrDisposedIssuerSecurity
    issuerViolatedTimelyMaterialChangeDisclosure : Prop) : Prop :=
  transactionInWindow ∧ acquiredOrDisposedIssuerSecurity ∧ issuerViolatedTimelyMaterialChangeDisclosure

/-- Section 225.12. -/
def mustProveRelianceInSecondaryMarketAction : Bool := false

/-- Section 225.13, additional proof for claims under sections 225.8–225.10. -/
def additionalMisrepresentationProofSatisfied (defendantIsExpert inCoreDocument
    provedKnowledgeAtReleaseOrStatement provedDeliberateAvoidanceAtOrBeforeReleaseOrStatement
    provedGrossFault : Prop) : Prop :=
  defendantIsExpert ∨ inCoreDocument ∨ provedKnowledgeAtReleaseOrStatement ∨
    provedDeliberateAvoidanceAtOrBeforeReleaseOrStatement ∨ provedGrossFault

end QuebecLaw.Securities.MisrepresentationAndCivilActions
