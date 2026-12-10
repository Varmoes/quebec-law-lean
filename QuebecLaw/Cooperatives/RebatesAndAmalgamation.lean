namespace QuebecLaw.Cooperatives.RebatesAndAmalgamation

def enhancementRebate1494 (bylawsImplement1492 eligibleRecipient boardPolicy proportionalToBusiness
    coveredPeriodAndBusiness financialRestrictionsSatisfied : Prop) : Prop :=
  bylawsImplement1492 ∧ eligibleRecipient ∧ boardPolicy ∧ proportionalToBusiness ∧
    coveredPeriodAndBusiness ∧ financialRestrictionsSatisfied

def windingUpReserveAllocation1495 (bylawsImplement1492ParagraphTwo workerShareholdingCooperative
    profitOnSharesDisposedInWindingUp equalsFiveYearAverageMemberBusinessProportion : Prop) : Prop :=
  bylawsImplement1492ParagraphTwo ∧ workerShareholdingCooperative ∧
    profitOnSharesDisposedInWindingUp ∧ equalsFiveYearAverageMemberBusinessProportion

def reserveReportRequired1496 (hasEnhancementReserve : Prop) : Prop := hasEnhancementReserve

def reserveReportContents1496 (reserveStatement totalRebatesForFiscalYear : Prop) : Prop :=
  reserveStatement ∧ totalRebatesForFiscalYear

def rebateCharacter150 (memberOrApplicableAuxiliary fiscalYearEnd inAccordanceWith149
    returnOfOverpayment adjustmentForProductsOrServicesSupplied : Prop) : Prop :=
  memberOrApplicableAuxiliary ∧ fiscalYearEnd ∧ inAccordanceWith149 ∧
    (returnOfOverpayment ∨ adjustmentForProductsOrServicesSupplied)

def rebateRateDifferentiation151 (basedOnNatureOrQuality : Prop) : Prop := basedOnNatureOrQuality

def alternativeRebateAllocation152 (annualMeetingOrBylaws commonOrPreferredShares loans : Prop) :
    Prop :=
  annualMeetingOrBylaws ∧ (commonOrPreferredShares ∨ loans)

def rebateLoanRepayment152 (financialRestrictionsSatisfied : Prop) : Prop :=
  financialRestrictionsSatisfied

inductive ReserveKind where
  | futureRebates | enhancement | general
  deriving DecidableEq

def deficitReserveOrder15201 : List ReserveKind := [.futureRebates, .enhancement, .general]

def memberAssetAcquisitionBarred15202 (outsideNormalBusiness belowFairMarketValue : Prop) : Prop :=
  outsideNormalBusiness ∧ belowFairMarketValue

def directorLiabilityShield15202 (actedWithReasonablePrudenceAndDiligence : Prop) : Prop :=
  actedWithReasonablePrudenceAndDiligence

def amalgamationEffectiveDay1521 (approvalDay : Nat) (specifiedDay : Option Nat) : Nat :=
  max approvalDay (specifiedDay.getD approvalDay)

def councilNotification1522 (notifiedOfApplication applicationCopy articlesCopy : Prop) : Prop :=
  notifiedOfApplication ∧ applicationCopy ∧ articlesCopy

def objectsPermitAmalgamation153 (similarOrRelatedObjects : Prop) : Prop := similarOrRelatedObjects

def solvencyBar154 (reasonableConcernCannotPayWhenDue reasonableAssetShortfall : Prop) : Prop :=
  reasonableConcernCannotPayWhenDue ∨ reasonableAssetShortfall

def solvencyBarWithException1541 (reasonableConcernCannotPayWhenDue reasonableAssetShortfall
    allCreditorsConsent : Prop) : Prop :=
  reasonableConcernCannotPayWhenDue ∨ (reasonableAssetShortfall ∧ ¬ allCreditorsConsent)

def agreementContents155 (terms identityObjectsAndSection10 firstDirectors applicableElectionRules
    subscribedSharesPricesAndConversion applicablePaymentForUnconvertedShares fractionalSettlement
    laterEffectiveDateIfAny applicableAgriculturalStatus necessaryImplementationTerms : Prop) : Prop :=
  terms ∧ identityObjectsAndSection10 ∧ firstDirectors ∧ applicableElectionRules ∧
    subscribedSharesPricesAndConversion ∧ applicablePaymentForUnconvertedShares ∧
    fractionalSettlement ∧ laterEffectiveDateIfAny ∧ applicableAgriculturalStatus ∧
    necessaryImplementationTerms

def constituentApprovals156 (specialMeetingCalledByBoard agreementApprovedByBylaw
    directorAuthorizedByBylaw resultingCooperativeBylawsAdopted : Prop) : Prop :=
  specialMeetingCalledByBoard ∧ agreementApprovedByBylaw ∧ directorAuthorizedByBylaw ∧
    resultingCooperativeBylawsAdopted

def approvalVote157 (votesInFavor votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesInFavor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesInFavor

def meetingNotice158 (agreementDuplicateOrSummaryAttached : Prop) : Prop :=
  agreementDuplicateOrSummaryAttached

def articlesContents159 (identityObjectsAndSection10 laterEffectiveDateIfAny : Prop) : Prop :=
  identityObjectsAndSection10 ∧ laterEffectiveDateIfAny

def applicationAttachments160 (agreement domicileNotice bylawAdoptionAttestation signedAuditorAttestation
    otherRequiredMaterial : Prop) : Prop :=
  agreement ∧ domicileNotice ∧ bylawAdoptionAttestation ∧ signedAuditorAttestation ∧ otherRequiredMaterial

def applicationTransmission161 (signedByEachAuthorizedDirector applicationAndArticlesSentToMinister :
    Prop) : Prop :=
  signedByEachAuthorizedDirector ∧ applicationAndArticlesSentToMinister

def authorizationGate162 (completeMaterialReceived prescribedFeesReceived ministerConsidersAdvisable :
    Prop) : Prop :=
  completeMaterialReceived ∧ prescribedFeesReceived ∧ ministerConsidersAdvisable

def registrarTransfer1621 (certifiedArticles domicileNotice sentByMinister depositedByRegistrar :
    Prop) : Prop :=
  certifiedArticles ∧ domicileNotice ∧ sentByMinister ∧ depositedByRegistrar

def successionTriggered163 (effectiveDay currentDay : Nat) : Prop := effectiveDay ≤ currentDay

def finalFiscalYearMeeting163 (agreementAuthorizes permittedAllocationOfFinalYearSurplus : Prop) :
    Prop :=
  agreementAuthorizes ∧ permittedAllocationOfFinalYearSurplus

/-- Apply separately to each absorbed cooperative, with turnover for the last fiscal year. -/
def absorptionSize164 (absorbedMembers absorbingMembers absorbedTurnover absorbingTurnover : Nat) :
    Prop :=
  4 * absorbedMembers ≤ absorbingMembers ∨ 4 * absorbedTurnover ≤ absorbingTurnover

def agreementContents165 (absorptionTerms identityObjectsAndSection10 applicableBoardChanges
    sizeComparison subscribedSharesPricesAndConversion applicablePaymentForUnconvertedShares
    fractionalSettlement laterEffectiveDateIfAny : Prop) : Prop :=
  absorptionTerms ∧ identityObjectsAndSection10 ∧ applicableBoardChanges ∧ sizeComparison ∧
    subscribedSharesPricesAndConversion ∧ applicablePaymentForUnconvertedShares ∧
    fractionalSettlement ∧ laterEffectiveDateIfAny

def absorbedApproval166 (specialMeetingCalledByBoard approvesAgreement authorizesDirector :
    Prop) (votesInFavor votesCast : Nat) : Prop :=
  specialMeetingCalledByBoard ∧ approvesAgreement ∧ authorizesDirector ∧ approvalVote157 votesInFavor votesCast

def absorptionNotice167 (agreementDuplicateOrSummaryAttached : Prop) : Prop :=
  agreementDuplicateOrSummaryAttached

def absorbingBoardApproval168 (boardApproved byResolutionAuthorizedOneOfItsDirectors : Prop) :
    Prop :=
  boardApproved ∧ byResolutionAuthorizedOneOfItsDirectors

def absorptionArticles169 (identityObjectsAndSection10 laterEffectiveDateIfAny : Prop) : Prop :=
  identityObjectsAndSection10 ∧ laterEffectiveDateIfAny

def absorptionAttachments170 (agreement domicileNotice absorbedAttestation absorbingAttestation
    absorbingAuditorAttestation otherRequiredMaterial : Prop) : Prop :=
  agreement ∧ domicileNotice ∧ absorbedAttestation ∧ absorbingAttestation ∧
    absorbingAuditorAttestation ∧ otherRequiredMaterial

def absorptionReferenceList171 : List String := ["154", "154.1", "161", "162"]

def registrarTransfer1711 (certifiedAbsorptionArticles absorbingDomicileNotice sentByMinister
    depositedByRegistrar : Prop) : Prop :=
  certifiedAbsorptionArticles ∧ absorbingDomicileNotice ∧ sentByMinister ∧ depositedByRegistrar

def rightsObligationsAndMembershipTransfer172 (effectiveDay currentDay : Nat) : Prop :=
  effectiveDay ≤ currentDay

def subsidiaryAmalgamation173 (whollyHeldS311Corporation bothBoardsResolve
    sharesCancelledWithoutReimbursement identicalArticlesSubjectToAct directorsAndBylawsRetained
    applicationAddressedToMinister : Prop) : Prop :=
  whollyHeldS311Corporation ∧ bothBoardsResolve ∧ sharesCancelledWithoutReimbursement ∧
    identicalArticlesSubjectToAct ∧ directorsAndBylawsRetained ∧ applicationAddressedToMinister

def subsidiaryDocuments174 (articlesPreserveApplicableTerms laterEffectiveDateIfAny domicileNotice
    otherRequiredMaterial cooperativeAttestation businessCorporationAttestation auditorAttestation :
    Prop) : Prop :=
  articlesPreserveApplicableTerms ∧ laterEffectiveDateIfAny ∧ domicileNotice ∧ otherRequiredMaterial ∧
    cooperativeAttestation ∧ businessCorporationAttestation ∧ auditorAttestation

end QuebecLaw.Cooperatives.RebatesAndAmalgamation
