namespace QuebecLaw.PublicContracting.ConstructionContracts057To111

/-- C-65.1, r. 5, s. 32. -/
def qualityEvaluationResultsNoticeDue (verifiedApplicableVersion : Prop) (tendererParticipatedInQualityEvaluationStage : Prop) : Prop :=
  verifiedApplicableVersion ∧ (tendererParticipatedInQualityEvaluationStage)

/-- C-65.1, r. 5, s. 33. -/
def oneAcceptableTenderQualityCondition (verifiedApplicableVersion : Prop) (numberOfAcceptableTenders : Nat) : Prop :=
  verifiedApplicableVersion ∧ (numberOfAcceptableTenders = 1)

/-- C-65.1, r. 5, s. 35. -/
def foreignRepresentationConstructionScope
    (verifiedApplicableVersion : Prop) (quebecRepresentationAbroad constructionForForeignActivities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecRepresentationAbroad ∧ constructionForForeignActivities)

/-- C-65.1, r. 5, s. 36. -/
def qualificationApplicationLeadTime (verifiedApplicableVersion : Prop) (daysAfterNoticePublication : Nat) : Prop :=
  verifiedApplicableVersion ∧ (25 ≤ daysAfterNoticePublication)

/-- C-65.1, r. 5, s. 37. -/
def qualityBasedQualificationSelectionCommitteeRequired
    (verifiedApplicableVersion : Prop) (evaluatesQualityOfQualificationApplications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (evaluatesQualityOfQualificationApplications)

/-- C-65.1, r. 5, s. 38. -/
def qualifiedContractorRestrictedAwardScope
    (verifiedApplicableVersion : Prop) (contractForWorkWithQualifiedContractors : Prop) (sectionThirteenException : Bool) (expenditure tenderThreshold : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contractForWorkWithQualifiedContractors ∧
    sectionThirteenException = false ∧ tenderThreshold ≤ expenditure)

/-- C-65.1, r. 5, s. 38.1. -/
def qualifiedContractorPriceRequestNoticeDue
    (verifiedApplicableVersion : Prop) (publicBodyRequestsPriceFromQualifiedContractors : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicBodyRequestsPriceFromQualifiedContractors)

/-- C-65.1, r. 5, s. 38.2. -/
def priceRequestNoticeAvailableOnlyThroughSystem (verifiedApplicableVersion : Prop) (noticeUnderSectionThirtyEightOne : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noticeUnderSectionThirtyEightOne)

/-- C-65.1, r. 5, s. 38.3. -/
def latePriceDocumentAutomaticallyRejected
    (verifiedApplicableVersion : Prop) (receivedAfterClosing : Prop) (delaySolelyAttributableToPublicBody : Bool) : Prop :=
  verifiedApplicableVersion ∧ (receivedAfterClosing ∧ delaySolelyAttributableToPublicBody = false)

/-- C-65.1, r. 5, s. 38.4. -/
def electronicRulesApplyToPriceDocuments (verifiedApplicableVersion : Prop) (isDocumentRelatedToTenderedPrice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (isDocumentRelatedToTenderedPrice)

/-- C-65.1, r. 5, s. 38.5. -/
def priceDocumentOpeningRequirements
    (verifiedApplicableVersion : Prop) (witnessPresent designatedPlace designatedDateAndTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (witnessPresent ∧ designatedPlace ∧ designatedDateAndTime)

/-- C-65.1, r. 5, s. 38.6. -/
def priceDocumentComplianceEvaluationRequired (verifiedApplicableVersion : Prop) (priceDocumentReceived : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priceDocumentReceived)

/-- C-65.1, r. 5, s. 38.7. -/
def lowestPriceAwardRule (verifiedApplicableVersion : Prop) (contractorSubmittedLowestPrice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractorSubmittedLowestPrice)

/-- C-65.1, r. 5, s. 38.8. -/
def directAwardPublicationRulesApply (verifiedApplicableVersion : Prop) (contractConcludedFollowingPriceRequest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractConcludedFollowingPriceRequest)

/-- C-65.1, r. 5, s. 40. -/
def qualityAssuranceOrSustainabilitySpecificationPower
    (verifiedApplicableVersion : Prop) (qualityAssuranceSystem sustainabilityOrEnvironmentalSpecification : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualityAssuranceSystem ∨ sustainabilityOrEnvironmentalSpecification)

/-- C-65.1, r. 5, s. 40.1. -/
def taxCertificateThreshold (verifiedApplicableVersion : Prop) (expenditureDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (25000 ≤ expenditureDollars)

/-- C-65.1, r. 5, s. 40.2. -/
def taxCertificateIssuanceQualification
    (verifiedApplicableVersion : Prop) (requiredReturnsAndReportsFiled qualifyingTaxAccountStatus : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredReturnsAndReportsFiled ∧ qualifyingTaxAccountStatus)

/-- C-65.1, r. 5, s. 40.3. -/
def taxCertificateIssueBeforeRelevantCutoff
    (verifiedApplicableVersion : Prop) (issueOnOrBeforeApplicableTenderCloseOrDirectAward : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issueOnOrBeforeApplicableTenderCloseOrDirectAward)

/-- C-65.1, r. 5, s. 40.6. -/
def falseCertificateSubmissionProhibited
    (verifiedApplicableVersion : Prop) (certificateContainsFalseOrInaccurateInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateContainsFalseOrInaccurateInformation)

/-- C-65.1, r. 5, s. 40.7. -/
def certificateViolationAssistanceProhibited
    (verifiedApplicableVersion : Prop) (assistsOrInducesSection40Point6Violation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assistsOrInducesSection40Point6Violation)

/-- C-65.1, r. 5, s. 40.8. -/
def taxCertificateExemption
    (verifiedApplicableVersion : Prop) (noQualifyingQuebecEstablishment safetyOrPropertyEmergencyRequiresConstructionContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noQualifyingQuebecEstablishment ∨ safetyOrPropertyEmergencyRequiresConstructionContract)

/-- C-65.1, r. 5, s. 41. -/
def publicTenderAwardPublicationDeadline (verifiedApplicableVersion : Prop) (daysAfterConclusion : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysAfterConclusion ≤ 30)

/-- C-65.1, r. 5, s. 41.1. -/
def publicTenderAmendmentPublicationTrigger (verifiedApplicableVersion : Prop) (initialExpenditure increase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (initialExpenditure < 10 * increase)

/-- C-65.1, r. 5, s. 41.2. -/
def publicTenderFinalDescriptionDeadline (verifiedApplicableVersion : Prop) (daysAfterEndOfContract : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysAfterEndOfContract ≤ 90)

/-- C-65.1, r. 5, s. 41.3. -/
def publicTenderTaskOrderAlternativePublicationScope
    (verifiedApplicableVersion : Prop) (multipleContractorTaskOrder priceListCannotBePublishedInOrdinaryManner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (multipleContractorTaskOrder ∧ priceListCannotBePublishedInOrdinaryManner)

/-- C-65.1, r. 5, s. 42. -/
def mutualAgreementOrInvitationPublicationGate
    (verifiedApplicableVersion : Prop) (directAwardOrInvitationToTender : Prop) (expenditureDollars daysAfterConclusion : Nat) : Prop :=
  verifiedApplicableVersion ∧ (directAwardOrInvitationToTender ∧ 25000 ≤ expenditureDollars ∧ daysAfterConclusion ≤ 30)

/-- C-65.1, r. 5, s. 42.1. -/
def directAwardAmendmentPublicationTrigger (verifiedApplicableVersion : Prop) (initialExpenditure increase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (initialExpenditure < 10 * increase)

/-- C-65.1, r. 5, s. 42.2. -/
def directAwardFinalDescriptionDeadline (verifiedApplicableVersion : Prop) (daysAfterEndOfContract : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysAfterEndOfContract ≤ 90)

/-- C-65.1, r. 5, s. 42.3. -/
def directAwardTaskOrderAlternativePublicationScope
    (verifiedApplicableVersion : Prop) (multipleContractorTaskOrder priceListCannotBePublishedInOrdinaryManner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (multipleContractorTaskOrder ∧ priceListCannotBePublishedInOrdinaryManner)

/-- C-65.1, r. 5, s. 43. -/
def confidentialContractPublicationExemption
    (verifiedApplicableVersion : Prop) (confidentialOrProtectedInformationUnderActSectionThirteenThree : Prop) : Prop :=
  verifiedApplicableVersion ∧ (confidentialOrProtectedInformationUnderActSectionThirteenThree)

/-- C-65.1, r. 5, s. 44. -/
def publicBodyMayIssueChangeOrder (verifiedApplicableVersion : Prop) (coveredPublicBody changeToContractWork : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicBody ∧ changeToContractWork)

/-- C-65.1, r. 5, s. 45. -/
def contractorPerformedCostBasedMarkup
    (verifiedApplicableVersion : Prop) (contractorPerformsWork noLumpOrUnitPriceEstimate : Prop) (markupPercent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contractorPerformsWork ∧ noLumpOrUnitPriceEstimate ∧ markupPercent = 15)

/-- C-65.1, r. 5, s. 46. -/
def publicBodyDeterminesEstimateAfterFirstNegotiationFails
    (verifiedApplicableVersion : Prop) (firstNegotiationFailedToAgreeChangeValue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (firstNegotiationFailedToAgreeChangeValue)

/-- C-65.1, r. 5, s. 49. -/
def changeProhibitedAfterAcceptanceWithReservation (verifiedApplicableVersion : Prop) (workAcceptedWithReservation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workAcceptedWithReservation)

/-- C-65.1, r. 5, s. 50. -/
def partiesMustAttemptAmicableSettlement (verifiedApplicableVersion : Prop) (difficultyRegardingContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (difficultyRegardingContract)

/-- C-65.1, r. 5, s. 55. -/
def unsatisfactoryPerformanceMustBeReported
    (verifiedApplicableVersion : Prop) (performanceConsideredUnsatisfactory : Prop) (onlyRankingChangeOrTaskOrderNonsolicitation : Bool) : Prop :=
  verifiedApplicableVersion ∧ (performanceConsideredUnsatisfactory ∧ onlyRankingChangeOrTaskOrderNonsolicitation = false)

/-- C-65.1, r. 5, s. 56. -/
def performanceEvaluationCompletionDeadline (verifiedApplicableVersion : Prop) (daysAfterEndOfContract : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysAfterEndOfContract ≤ 60)

/-- C-65.1, r. 5, s. 57. -/
def contractorCommentsTimely (verifiedApplicableVersion : Prop) (writtenComments : Prop) (daysAfterReportReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenComments ∧ daysAfterReportReceipt ≤ 30)

/-- C-65.1, r. 5, s. 58. -/
def performanceDeemedSatisfactory (verifiedApplicableVersion : Prop) (chiefExecutiveFailedToActWithinApplicablePeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefExecutiveFailedToActWithinApplicablePeriod)

/-- C-65.1, r. 5, s. 58.1. -/
def taxCertificateViolationConstitutesOffence
    (verifiedApplicableVersion : Prop) (violatesSection40Point6 violatesSection40Point7 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (violatesSection40Point6 ∨ violatesSection40Point7)

/-- C-65.1, r. 5, s. 61. -/
def formerConstructionGrantRegulationRevoked
    (verifiedApplicableVersion : Prop) (formerConstructionGrantsRegulationRRQ1981A6R29 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formerConstructionGrantsRegulationRRQ1981A6R29)

/-- C-65.1, r. 5, s. 61.1. -/
def revenueMinisterEnforcementScope (verifiedApplicableVersion : Prop) (isSection40Point2Or40Point6Or40Point7Or58Point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (isSection40Point2Or40Point6Or40Point7Or58Point1)

end QuebecLaw.PublicContracting.ConstructionContracts057To111
