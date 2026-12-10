namespace QuebecLaw.HistoricalLandTransfer.Provisions031To059

/-- Verify historical applicability independently of the last Quebec transfer date. -/
def historicalQuebecTransferScope (historicalApplicabilityVerified : Prop) (transferDate : Nat) :
    Prop :=
  historicalApplicabilityVerified ∧ transferDate ≤ 19960509

/-- D-17, s. 29: Residence undertaking branch for individual Canadian citizen. -/
def historicalCanadianCitizenResidenceUndertakingDeferralGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (individualCanadianCitizen undertakesResidenceInCanadaBeforeFiveYearExpiry : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (individualCanadianCitizen ∧ undertakesResidenceInCanadaBeforeFiveYearExpiry)

/-- D-17, s. 30: Whole-land declaration for covered ten-year citizen branch. -/
def historicalCitizenWholeLandAcquisitionDeferralGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (individualCanadianCitizen declaresWholeLandAcquiredForCoveredPurposeWithinTenYears : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (individualCanadianCitizen ∧ declaresWholeLandAcquiredForCoveredPurposeWithinTenYears)

/-- D-17, s. 31: Declaration, qualifying whole-land purpose and reasonableness gate. -/
def historicalCommercialIndustrialLandDeferralPositiveGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (declaresAgriculturalZoneConditionSatisfied wholeLandAcquiredForQualifyingPurpose reasonableAreaAndValue : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (declaresAgriculturalZoneConditionSatisfied ∧ wholeLandAcquiredForQualifyingPurpose ∧ reasonableAreaAndValue)

/-- D-17, s. 32: Required registration disclosures for ordinary transfer deferral. -/
def historicalRegisteredTransferDeferralDocumentationGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (registrationApplicationIncludesRequiredUndertakingOrStatement includesOtherRequiredParticulars : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (registrationApplicationIncludesRequiredUndertakingOrStatement ∧ includesOtherRequiredParticulars)

/-- D-17, s. 33: Notarial act en minute and required content for deemed transfer. -/
def historicalDeemedTransferDeferralNotarialGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (deemedTransfer section27StatementByNotarialActEnMinute containsRequiredParticulars : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (deemedTransfer ∧ section27StatementByNotarialActEnMinute ∧ containsRequiredParticulars)

/-- D-17, s. 34: Release or surrender of rank at ministerial discretion. -/
def historicalDeferredDutyHypothecReleaseAvailable (historicalApplicabilityVerified : Prop) (transferDate : Nat) (hypothecUnder32Or33 ministerConsidersReleaseOrSubordinationAppropriate : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (hypothecUnder32Or33 ∧ ministerConsidersReleaseOrSubordinationAppropriate)

/-- D-17, s. 35: Minister determines deferred amount and sends assessment. -/
def historicalDeferredDutyAssessmentNoticeRequired (historicalApplicabilityVerified : Prop) (transferDate : Nat) (paymentDeferred : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (paymentDeferred)

/-- D-17, s. 36: New assessment cancels duty when conditions fulfilled on time. -/
def historicalDeferredDutyCancellationRequired (historicalApplicabilityVerified : Prop) (transferDate : Nat) (paymentDeferred conditionsFulfilledOnTime : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (paymentDeferred ∧ conditionsFulfilledOnTime)

/-- D-17, s. 37: Ordinary immediate collection of duty and interest after condition failure. -/
def historicalDeferredDutyOrdinaryCollectionRequired (historicalApplicabilityVerified : Prop) (transferDate : Nat) (paymentDeferred conditionsNotFulfilled statutoryExceptionApplies : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (paymentDeferred ∧ conditionsNotFulfilled ∧ ¬ statutoryExceptionApplies)

/-- D-17, s. 37.1: Deemed fulfillment and new assessment on request under qualifying agricultural branch. -/
def historicalAgriculturalRestrictionDeferralCancellationGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (section31Deferral qualifyingAgriculturalFacts transfereeRequested : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (section31Deferral ∧ qualifyingAgriculturalFacts ∧ transfereeRequested)

/-- D-17, s. 37.2: Discretionary cancellation or reduction after excused inability. -/
def historicalDeferredDutyReliefDiscretionAvailable (historicalApplicabilityVerified : Prop) (transferDate : Nat) (paymentDeferred conditionsNotFulfilled requestedByTransferee provedInabilityBeyondControl : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (paymentDeferred ∧ conditionsNotFulfilled ∧ requestedByTransferee ∧ provedInabilityBeyondControl)

/-- D-17, s. 38: Conditional ruling where qualifying request established. -/
def historicalAdvanceDeferralOrExemptionDecisionRequired (historicalApplicabilityVerified : Prop) (transferDate : Nat) (transfereeApplied establishesMeritsForPotentialDeferralOrExemption : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (transfereeApplied ∧ establishesMeritsForPotentialDeferralOrExemption)

/-- D-17, s. 39: Exemption subject to statutory chapter conditions. -/
def historicalLandDutyExemptionChapterGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (caseAndConditionsSpecifiedByChapterMet : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (caseAndConditionsSpecifiedByChapterMet)

/-- D-17, s. 40: Secured lender exemption and relationship, purpose and disclosure conditions. -/
def historicalSecuredLenderTransferExemptionConditions (historicalApplicabilityVerified : Prop) (transferDate : Nat) (securedLoanBusiness qualifyingRecoveryOrProtection transferorRelated avoidanceTransactions registrationApplicationMentionsConditions : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (securedLoanBusiness ∧ qualifyingRecoveryOrProtection ∧ ¬ transferorRelated ∧ ¬ avoidanceTransactions ∧ registrationApplicationMentionsConditions)

/-- D-17, s. 41: Covered transferee and stated statutory description. -/
def historicalListedTransfereeExemptionStatementGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (transfereeWithinSubsection2 applicationMentionsStatutoryDescription : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (transfereeWithinSubsection2 ∧ applicationMentionsStatutoryDescription)

/-- D-17, s. 42: Closely related corporations and registration statement. -/
def historicalCloselyRelatedCorporationTransferExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (closelyRelatedCorporations applicationMentionsRelationship : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (closelyRelatedCorporations ∧ applicationMentionsRelationship)

/-- D-17, s. 43: Two corporate-individual transfer exemption branches qualified by registration statement. -/
def historicalCorporationIndividualTransferExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (conditionsOfEitherStatutoryBranch applicationMentionsQualifyingFacts : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (conditionsOfEitherStatutoryBranch ∧ applicationMentionsQualifyingFacts)

/-- D-17, s. 44: Consideration below $500 as one disclosed exemption branch. -/
def historicalSmallConsiderationTransferExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (applicationMentionsConsideration : Prop) (considerationDollars : Nat) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (applicationMentionsConsideration ∧ considerationDollars < 500)

/-- D-17, s. 44.0.1: Duty based only on positive market value difference in covered exchange. -/
def historicalExchangeDutyLimitedToExcessValue (historicalApplicabilityVerified : Prop) (transferDate : Nat) (exchangeUnderSection44ParagraphH : Prop) (transfereeLandValue transferorLandValue dutyBase : Nat) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (exchangeUnderSection44ParagraphH ∧ transferorLandValue < transfereeLandValue ∧ dutyBase = transfereeLandValue - transferorLandValue)

/-- D-17, s. 44.1: Key operating business, expansion, adjacency, agricultural and disclosure conditions. -/
def historicalBusinessExpansionTransferExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (activeNonfarmingIndustrialOrCommercialBusiness acquiredForReasonableExpansion adjacentOrNearlyAdjacent agriculturalConditionSatisfied applicationMentionsConditions : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (activeNonfarmingIndustrialOrCommercialBusiness ∧ acquiredForReasonableExpansion ∧ adjacentOrNearlyAdjacent ∧ agriculturalConditionSatisfied ∧ applicationMentionsConditions)

/-- D-17, s. 44.2: New cancelling assessment based on deemed exemption from December 21, 1983. -/
def historicalExpansionDeferralDeemedExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (expansionDutyDeferredUnder31 landCoveredBy44Point1Conditions transfereeApplied : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (expansionDutyDeferredUnder31 ∧ landCoveredBy44Point1Conditions ∧ transfereeApplied)

/-- D-17, s. 45: Sections 40 through 44.1 excluded for deemed transfer. -/
def historicalOrdinaryTransferExemptionsExcludedForDeemedTransfer (historicalApplicabilityVerified : Prop) (transferDate : Nat) (deemedTransfer : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (deemedTransfer)

/-- D-17, s. 46: Prior-agreement exemption, reasonable timing and attachment. -/
def historicalPriorWrittenAgreementExemptionGate (historicalApplicabilityVerified : Prop) (transferDate : Nat) (ministerSatisfiedWrittenAgreementBeforeMay12Of1976 transferTimelyAfterMay11 agreementMentionedAndAttached : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (ministerSatisfiedWrittenAgreementBeforeMay12Of1976 ∧ transferTimelyAfterMay11 ∧ agreementMentionedAndAttached)

/-- D-17, s. 47: Authority to require details in statutory documents by regulation. -/
def historicalLandDutyGovernmentDocumentRegulationPower (historicalApplicabilityVerified : Prop) (transferDate : Nat) (wouldRequireParticularsInActDocuments : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (wouldRequireParticularsInActDocuments)

/-- D-17, s. 48: Gazette publication or later fixed date. -/
def historicalLandDutyRegulationOrdinaryCommencementSatisfied (historicalApplicabilityVerified : Prop) (transferDate : Nat) (publishedInGazette : Prop) (publicationDate commencementDate : Nat) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (publishedInGazette ∧ publicationDate ≤ commencementDate)

/-- D-17, s. 49: Historical deed window for special regulations. -/
def historicalLandDutyTransitionalRegulationTransferWindow (historicalApplicabilityVerified : Prop) (transferDate : Nat) (deedDate : Nat) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (19760511 < deedDate ∧ deedDate < 19760901)

/-- D-17, s. 49.1: Act ceases to apply to transfers of Québec land after May 9, 1996. -/
def historicalLandTransferActCessationApplies (landInQuebec : Prop) (transferDate : Nat) : Prop :=
  landInQuebec ∧ 19960509 < transferDate

/-- D-17, s. 50: Minister of Revenue administers Act. -/
def historicalMinisterRevenueAdministersLandTransferAct (historicalApplicabilityVerified : Prop) (transferDate : Nat) (actorIsMinisterOfRevenue : Prop) : Prop :=
  historicalQuebecTransferScope historicalApplicabilityVerified transferDate ∧ (actorIsMinisterOfRevenue)

end QuebecLaw.HistoricalLandTransfer.Provisions031To059
