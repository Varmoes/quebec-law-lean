import Std

namespace QuebecLaw.Derivatives.InvestigationsAndRemedies

/-- Section 116. Additional purposes for an Authority investigation. -/
inductive InvestigationPurpose where
  | counterExternalDerivativesOffences | carryOutAgreement | seekCourtAppointedReceiver

/-- Section 117. Supply any superior protection under the Canada Evidence Act. -/
def refusalOnExposureGroundBarred (investigationWitnessOrExaminationUnderOath
    refusalBasedOnIncriminationPenaltyOrCivilProceedings canadaEvidenceActProtectsRefusal : Prop) :
    Prop :=
  investigationWitnessOrExaminationUnderOath ∧ refusalBasedOnIncriminationPenaltyOrCivilProceedings ∧
    ¬ canadaEvidenceActProtectsRefusal

/-- Section 118. -/
def relevantDocumentProductionMayBeRequired (relevantToInvestigation : Prop) : Prop :=
  relevantToInvestigation

def providerMayInspectOrCopy (providedDocument arrangementsWithAuthority atProvidersExpense : Prop) :
    Prop :=
  providedDocument ∧ arrangementsWithAuthority ∧ atProvidersExpense

/-- Section 119. Order categories are subject to statutory facts about
possession, control, party status or transfer. -/
inductive InvestigationOrder where
  | retainPropertyInSubjectPossession | prohibitWithdrawalFromThirdParty
  | prohibitThirdPartyDisposal | liquidateContractAndRetainProceeds

def mayRequestInvestigationOrder (_order : InvestigationOrder)
    (forOrDuringInvestigation orderSpecificFactsEstablished : Prop) : Prop :=
  forOrDuringInvestigation ∧ orderSpecificFactsEstablished

def mayReleaseLiquidationProceeds (writtenTribunalRevocation
    amountExcludedByWrittenTribunalConsent courtOrderedOtherwise : Prop) : Prop :=
  writtenTribunalRevocation ∨ amountExcludedByWrittenTribunalConsent ∨ courtOrderedOtherwise

/-- Section 120. Default calendar-month interval; altered orders take priority. -/
def defaultFreezePeriodMonths : Nat := 12

def mayExtendFreezeOrder (daysOfHearingNotice : Nat)
    (personWishesToBeHeard establishedGroundsCeasedToTribunalsSatisfaction : Prop) : Prop :=
  15 ≤ daysOfHearingNotice ∧
    (¬ personWishesToBeHeard ∨ ¬ establishedGroundsCeasedToTribunalsSatisfaction)

/-- Section 121. -/
def boxProviderMustNotifyAuthorityImmediately (thirdPartyNamedInSection119Paragraph3Order
    rentedOrProvidedBoxToSubject : Prop) : Prop :=
  thirdPartyNamedInSection119Paragraph3Order ∧ rentedOrProvidedBoxToSubject

def boxInventorySafeguardsComply (copiesPrepared : Nat)
    (authorityAgentPresent authorityAndSubjectReceivedCopies : Prop) : Prop :=
  copiesPrepared = 3 ∧ authorityAgentPresent ∧ authorityAndSubjectReceivedCopies

/-- Section 122. -/
def depositedAssetsPassSpecificNamingRequirement
    (depositWithClearingHouseOrTransferAgent assetsSpecificallyNamed : Prop) : Prop :=
  depositWithClearingHouseOrTransferAgent → assetsSpecificallyNamed

/-- Section 123. -/
def institutionBranchPassesFreezeSpecificationRequirement (section119Paragraph3OrderNamesInstitution
    branchSpecified : Prop) : Prop :=
  section119Paragraph3OrderNamesInstitution → branchSpecified

/-- Section 124. Receipt after effectiveness does not remove otherwise covered assets. -/
def afterReceivedPropertyAlsoFrozen (otherwiseCovered receivedAfterOrderEffective : Prop) : Prop :=
  otherwiseCovered ∧ receivedAfterOrderEffective

/-- Section 125. -/
def mayApplyAboutFreezeOrder (directlyAffected : Prop) : Prop := directlyAffected

def amendmentOrRevocationNoticeComplies (daysOfNoticeBeforeHearing : Nat)
    (writtenGroundsFiled noticeServedOnAuthority : Prop) : Prop :=
  15 ≤ daysOfNoticeBeforeHearing ∧ writtenGroundsFiled ∧ noticeServedOnAuthority

/-- Section 126. Two independent routes to publication. -/
def orderAdmissibleForPublication (issuedUnderSection119 propertyRightsRegistryAdmitsRights
    externalRegistryLawAdmitsOrder : Prop) : Prop :=
  issuedUnderSection119 ∧ (propertyRightsRegistryAdmitsRights ∨ externalRegistryLawAdmitsOrder)

/-- Section 127. -/
inductive RemedialOrder where
  | compliance | reviewPracticesAndMakeRequiredChanges | rescissionAndRepayment
  | derivativesPositionDisposition | financialStatementsOrReports | rectifyRecords | disgorgement

def authorityMayRequestRemedy (_order : RemedialOrder)
    (statutoryNonCompliance remediesBreachOrDeprivesProfit : Prop) : Prop :=
  statutoryNonCompliance ∧ remediesBreachOrDeprivesProfit

/-- Section 127.1. A distribution costing exactly the amount available does
not trigger the statutory exception for a proven shortfall. -/
def mustOrderDistributionProposal (section127Paragraph7Order lossShownByOrderEvidence
    provedDisgorgementBelowDistributionCost : Prop) : Prop :=
  section127Paragraph7Order ∧ lossShownByOrderEvidence ∧ ¬ provedDisgorgementBelowDistributionCost

def distributionTermsHaveMinimumContent (depositOrInvestmentRules eligibilityAndTimeLimit
    meansOfNotification conditionalEndDate : Prop) : Prop :=
  depositOrInvestmentRules ∧ eligibilityAndTimeLimit ∧ meansOfNotification ∧ conditionalEndDate

/-- Section 127.2. -/
def proposalPublicationTimely (daysBeforeSubmission : Nat) : Prop := 30 ≤ daysBeforeSubmission

def mayContestDistributionProposal (interested personResponsibleAndSubjectToOrder : Prop) : Prop :=
  interested ∧ ¬ personResponsibleAndSubjectToOrder

/-- Section 127.3. -/
inductive AdministrationRegime where
  | simpleAdministrationOfPropertyOfOthers | approvedTerms
  deriving DecidableEq

def administrationRegime (termsApproved : Bool) : AdministrationRegime :=
  if termsApproved then .approvedTerms else .simpleAdministrationOfPropertyOfOthers

/-- Section 127.4. Covers total disgorgement without distribution terms, and
the balance remaining at the close of a distribution. -/
def mustPayMinisterOfFinance (section127Paragraph7OrderWithoutProposalRequirement
    balanceRemainingAtDistributionEnd : Prop) : Prop :=
  section127Paragraph7OrderWithoutProposalRequirement ∨ balanceRemainingAtDistributionEnd

/-- Section 128. -/
def mayApplyToSuperiorCourtForInjunction (matterRelatesToAct : Prop) : Prop :=
  matterRelatesToAct

def authorityMayBeRequiredToGiveSecurityOnSection128Injunction : Bool := false

/-- Section 129. -/
def maySeekNonComplianceDeclarationAndDamages (authorityConsidersPublicInterestWarrants : Prop) :
    Prop :=
  authorityConsidersPublicInterestWarrants

def compensatoryDamagesWithinInjury (damages injury : Nat) : Prop := damages ≤ injury

/-- Section 130. -/
inductive ExemptionRefusalExample where
  | exemptionMisuse | breachOfAct | breachOfOtherDerivativesProvision | breachOfExchangeRules

def tribunalMayDenyExemption (considersDenialRequiredInPublicInterest : Prop) : Prop :=
  considersDenialRequiredInPublicInterest

/-- Section 131. -/
def activityWithinDerivativeStopOrderPower (forTradingParticularDerivative
    relatedToOfferingOrTradingParticularDerivative : Prop) : Prop :=
  forTradingParticularDerivative ∨ relatedToOfferingOrTradingParticularDerivative

/-- Section 132. -/
def activityWithinAdviserStopOrderPower (carryingOnBusinessAsAdviser : Prop) : Prop :=
  carryingOnBusinessAsAdviser

/-- Section 133. Notification by publication applies to group orders. -/
def stopOrderEffective (notified aware groupOrder authorityBulletinOrUsualMedium : Prop) : Prop :=
  notified ∨ aware ∨ (groupOrder ∧ authorityBulletinOrUsualMedium)

/-- Section 134. Use whole-dollar amounts. Apply the cap to each legally
established contravention, including each day of a continuing violation. -/
def administrativePenaltyWithinCap (amount : Nat) : Prop := amount ≤ 2000000

def mayReprimandOrImposeAdministrativePenalty (establishedContraventionOrAidingByActOrOmission :
    Prop) : Prop :=
  establishedContraventionOrAidingByActOrOmission

/-- Section 135. -/
def mayOrderInspectionOrInvestigationCosts (section134MeasureImposed
    incurredCostsEstablishedNonCompliance calculatedUnderRegulatoryTariff : Prop) : Prop :=
  section134MeasureImposed ∧ incurredCostsEstablishedNonCompliance ∧
    calculatedUnderRegulatoryTariff

/-- Section 135.1. Supply actual calendar duration in years or a comparison to
the five-year boundary when the proposed duration is not a whole number of years. -/
def officerOrDirectorProhibitionPermitted (coveredRole civilCode329Ground
    penaltyUnderCoveredAct noMoreThanFiveYears : Prop) : Prop :=
  coveredRole ∧ (civilCode329Ground ∨ penaltyUnderCoveredAct) ∧ noMoreThanFiveYears

/-- Section 141. Identifies the incorporated Securities Act division. -/
def incorporatedSecuritiesActTitleAndChapter : Nat × Nat := (10, 2)

/-- Section 142. -/
def costsBorneByAuthority (incurredForAct governmentDeterminedAnnually : Prop) : Prop :=
  incurredForAct ∧ governmentDeterminedAnnually

/-- Section 143. Amounts share a monetary unit; actual costs come from the
regulatory tariff and the minimum from the Authority. -/
def recognizedEntityAdministrationContribution (minimum actualCosts : Nat) : Nat :=
  max minimum actualCosts

/-- Section 144. -/
def useOfInvestmentProgramInformationProhibited (accessToFundOrPortfolioManagerProgram
    usesInformationForOwnBenefit tradesDerivativeIncludedInProgram : Prop) : Prop :=
  accessToFundOrPortfolioManagerProgram ∧ usesInformationForOwnBenefit ∧ tradesDerivativeIncludedInProgram

/-- Section 145. The input role is a covered relationship to the adviser. -/
inductive AdviserRelationship where
  | partner | affiliate | officerOrDirectorOfAdviserOrAffiliate | staffOfAdviserOrAffiliate

def adviserRelatedPersonDeemedInformed (_role : AdviserRelationship)
    (participatesInFormulation knowsBeforeImplementation : Prop) : Prop :=
  participatesInFormulation ∨ knowsBeforeImplementation

end QuebecLaw.Derivatives.InvestigationsAndRemedies
