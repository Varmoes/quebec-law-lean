namespace QuebecLaw.PublicationOfRights

inductive ImmovableSaleNoticeKind where
  | forcedSale
  | saleUnderJudicialAuthority
  | otherNoticePrescribedByBookOnPriorClaimsAndHypothecs
  | other
  deriving Repr, DecidableEq

def article3000LandPublicationRequired (concernsImmovable : Bool)
    (noticeKind : ImmovableSaleNoticeKind) : Bool :=
  concernsImmovable && noticeKind != .other

/-- The person entrusted with the sale publishes it at the acquirer's expense. -/
def article3000SaleActCopyBarred (forcedOrHypothecarySaleOfImmovable salePublished : Bool) :
    Bool :=
  forcedOrHypothecarySaleOfImmovable && !salePublished

structure PropertyTaxAuctionListFacts where
  eachImmovableIdentified : Bool
  eachAcquirerAndLastOwnerIdentified : Bool
  acquisitionModeStated : Bool
  lastOwnersTitleRegistrationNumberStated : Bool
  deriving Repr

/-- Applies to presentation by the person entrusted with the property-tax auction sale. -/
def PropertyTaxAuctionListFacts.article3001ListMeetsRequirements
    (facts : PropertyTaxAuctionListFacts) (daysAfterAdjudication : Nat) : Bool :=
  decide (daysAfterAdjudication ≤ 10) && facts.eachImmovableIdentified &&
    facts.eachAcquirerAndLastOwnerIdentified && facts.acquisitionModeStated &&
    facts.lastOwnersTitleRegistrationNumberStated

def article3001MustMentionPropertyTaxAdjudication (saleAtAuctionForUnpaidPropertyTaxes : Bool) :
    Bool :=
  saleAtAuctionForUnpaidPropertyTaxes

inductive LandRegisterJudgmentPurpose where
  | correctLandRegisterEntry
  | recognizeImmovableOwnership
  | other
  deriving Repr, DecidableEq

def article3002ApplicationBarredForLackOfFinality (purpose : LandRegisterJudgmentPurpose)
    (judgmentFinal : Bool) : Bool :=
  purpose != .other && !judgmentFinal

inductive HypothecTransferRegister where
  | landRegister
  | registerOfPersonalAndMovableRealRights
  deriving Repr, DecidableEq

def article3003RequiredRegister (immovableHypothec : Bool) : HypothecTransferRegister :=
  if immovableHypothec then .landRegister else .registerOfPersonalAndMovableRealRights

structure HypothecTransferDeliveryFacts where
  appropriatePublicationCompleted : Bool
  certifiedRegistrationStatementFurnishedToDebtor : Bool
  registrationInLandRegister : Bool
  applicationFurnishedToDebtor : Bool
  applicationIsSummary : Bool
  accompanyingDocumentFurnishedToDebtor : Bool
  deriving Repr

def HypothecTransferDeliveryFacts.article3003FormalitiesMet
    (facts : HypothecTransferDeliveryFacts) : Bool :=
  facts.appropriatePublicationCompleted && facts.certifiedRegistrationStatementFurnishedToDebtor &&
    (!facts.registrationInLandRegister ||
      (facts.applicationFurnishedToDebtor &&
        (!facts.applicationIsSummary || facts.accompanyingDocumentFurnishedToDebtor)))

def article3003InopposableToSubsequentAssignee
    (earlierTransferFormalitiesMet subsequentAssigneeComplied : Bool) : Bool :=
  !earlierTransferFormalitiesMet && subsequentAssigneeComplied

inductive HypothecarySubrogationByLawFiling where
  | registerActGivingRiseToSubrogation
  | presentNoticeStatingCausesOfSubrogation
  deriving Repr, DecidableEq

/-- Applies where subrogation to a hypothecary claim is acquired by operation of law. -/
def article3004Filing (actGivingRiseToSubrogationExists : Bool) :
    HypothecarySubrogationByLawFiling :=
  if actGivingRiseToSubrogationExists then .registerActGivingRiseToSubrogation
  else .presentNoticeStatingCausesOfSubrogation

def article3004_1SeparateApplicationsRequired (assignedClaimCount : Nat)
    (allClaimsRelateToSameImmovable allClaimsShareSameDebtor : Bool) : Bool :=
  decide (2 ≤ assignedClaimCount) && !allClaimsRelateToSameImmovable &&
    !allClaimsShareSameDebtor

structure DissolvedCorporationClaimsNoticeFacts where
  dissolutionBySoleShareholderDeclaration : Bool
  transferFallsUnderBusinessCorporationsActSection313 : Bool
  statesCorporationDissolution : Bool
  statesRightsPassedToShareholder : Bool
  refersToDissolutionCertificate : Bool
  deriving Repr

def DissolvedCorporationClaimsNoticeFacts.article3004_2MeetsRequirements
    (facts : DissolvedCorporationClaimsNoticeFacts) : Bool :=
  facts.dissolutionBySoleShareholderDeclaration &&
    facts.transferFallsUnderBusinessCorporationsActSection313 &&
    facts.statesCorporationDissolution && facts.statesRightsPassedToShareholder &&
    facts.refersToDissolutionCertificate

inductive RegistrationSummaryCertifier where
  | notary
  | advocate
  | other
  deriving Repr, DecidableEq

inductive RegistrationSummaryAddedDetail where
  | cadastralOrOriginalSurveyLotNumber
  | serialLandFileNumberWithApplicableMetesAndBounds
  | geographicOrPlaneRectangularCoordinates
  | municipalityOrRegistrationDivisionName
  | legallyRequiredDeclarationForImmovableTransfer
  | other
  deriving Repr, DecidableEq

/-- Checks details that the summary may add even when absent from the summarized act. -/
def article3005MayAddOmittedDetail (certifier : RegistrationSummaryCertifier) :
    RegistrationSummaryAddedDetail → Bool
  | .cadastralOrOriginalSurveyLotNumber
  | .serialLandFileNumberWithApplicableMetesAndBounds
  | .geographicOrPlaneRectangularCoordinates => certifier == .notary
  | .municipalityOrRegistrationDivisionName
  | .legallyRequiredDeclarationForImmovableTransfer => certifier != .other
  | .other => false

def article3006RequiredDocumentsMeetTranslationRule
    (lawRequiresAccompanyingDocument documentInFrench
      authenticatedTranslationInQuebecAccompaniesIt : Bool) : Bool :=
  !lawRequiresAccompanyingDocument || documentInFrench ||
    authenticatedTranslationInQuebecAccompaniesIt

def article3006_1PresentationRecordComplete (exactDateHourAndMinuteRecorded
    identifyingParticularsRecorded inBookOfPresentation : Bool) : Bool :=
  exactDateHourAndMinuteRecorded && identifyingParticularsRecorded && inBookOfPresentation

inductive LandRegistrationApplicationKind where
  | registerRight
  | strikeOrReduceEarlierEntry
  deriving Repr, DecidableEq

/-- When sequencing outstanding entries, right registrations take precedence.
Within a category, comparable presentation timestamps determine order. -/
def article3006_1ApplicationTakesPrecedence (first second : LandRegistrationApplicationKind)
    (firstPresentation secondPresentation : Nat) : Bool :=
  match first, second with
  | .registerRight, .strikeOrReduceEarlierEntry => true
  | .strikeOrReduceEarlierEntry, .registerRight => false
  | _, _ => decide (firstPresentation < secondPresentation)

end QuebecLaw.PublicationOfRights
