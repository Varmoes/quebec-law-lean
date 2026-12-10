namespace QuebecLaw.PublicContracting.SupplyContracts053To104

/-- C-65.1, r. 2, s. 26. -/
def tenderQualityResultsTimely (verifiedHistoricalApplicability : Prop) (daysAfterAward : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterAward ≤ 15)

/-- C-65.1, r. 2, s. 26.1. -/
def secondStageAwardPrice (verifiedHistoricalApplicability : Prop) (priceOnly : Bool) (bid adjustedBid competingPrice : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (if priceOnly then bid ≤ competingPrice else adjustedBid ≤ competingPrice)

/-- C-65.1, r. 2, s. 26.2. -/
def firstStageOpeningCompliant
    (verifiedHistoricalApplicability : Prop) (onlySecretaryOrRepresentative presentAtRequiredTimeAndPlace : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (onlySecretaryOrRepresentative ∧ presentAtRequiredTimeAndPlace)

/-- C-65.1, r. 2, s. 26.3. -/
def stageResultsTimely
    (verifiedHistoricalApplicability : Prop) (firstStage : Bool) (sentWithSecondStageInvitation : Prop) (daysAfterAward : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (if firstStage then sentWithSecondStageInvitation else daysAfterAward ≤ 15)

/-- C-65.1, r. 2, s. 27. -/
def aggregateMaterialDirectAwardAvailable (verifiedHistoricalApplicability : Prop) (listedMaterial : Prop) (expenditure : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (listedMaterial ∧ expenditure < 200000)

/-- C-65.1, r. 2, s. 28. -/
def researchTeachingDirectAwardAvailable
    (verifiedHistoricalApplicability : Prop) (researchOrTeaching technicalOrScientificSoleSupplier alternativeOrSubstitute : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (researchOrTeaching ∧ technicalOrScientificSoleSupplier ∧ ¬ alternativeOrSubstitute)

/-- C-65.1, r. 2, s. 29. -/
def foreignRepresentationDirectAwardAvailable
    (verifiedHistoricalApplicability : Prop) (qualifyingForeignRepresentation coveredActivities principlesSatisfied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingForeignRepresentation ∧ coveredActivities ∧ principlesSatisfied)

/-- C-65.1, r. 2, s. 30. -/
def goodsCertificationRequired
    (verifiedHistoricalApplicability : Prop) (priorVerificationExpedient recognizedStandardOrSpecification : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (priorVerificationExpedient ∧ recognizedStandardOrSpecification)

/-- C-65.1, r. 2, s. 31. -/
def certificationComplaintMinimumWindows (verifiedHistoricalApplicability : Prop) (daysFromNotice gapBusinessDays : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (10 ≤ daysFromNotice ∧ 4 ≤ gapBusinessDays)

/-- C-65.1, r. 2, s. 32. -/
def certifiedGoodsAwardCompliant
    (verifiedHistoricalApplicability : Prop) (section13Exception certifiedGoods atOrAboveTenderThreshold restrictedPublicTender : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ section13Exception → certifiedGoods ∧ (atOrAboveTenderThreshold → restrictedPublicTender))

/-- C-65.1, r. 2, s. 32.1. -/
def qualificationNoticeMinimum (verifiedHistoricalApplicability : Prop) (daysForApplications : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (25 ≤ daysForApplications)

/-- C-65.1, r. 2, s. 32.2. -/
def qualificationQualityEvaluationCompliant
    (verifiedHistoricalApplicability : Prop) (committeeUnderSection24 scheduleConditionsApplied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (committeeUnderSection24 ∧ scheduleConditionsApplied)

/-- C-65.1, r. 2, s. 32.3. -/
def aboveThresholdQualifiedAwardCompliant
    (verifiedHistoricalApplicability : Prop) (restrictedCallToQualified restrictedPriceRequestToQualified : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (restrictedCallToQualified ∨ restrictedPriceRequestToQualified)

/-- C-65.1, r. 2, s. 32.4. -/
def priceRequestNoticeCore
    (verifiedHistoricalApplicability : Prop) (goodsAndConditions optionsRequired optionsDescribed closingAndOpeningTimes : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (goodsAndConditions ∧ (optionsRequired → optionsDescribed) ∧ closingAndOpeningTimes)

/-- C-65.1, r. 2, s. 32.5. -/
def priceNoticeObtainedLawfully (verifiedHistoricalApplicability : Prop) (obtainedThroughElectronicTenderSystem : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (obtainedThroughElectronicTenderSystem)

/-- C-65.1, r. 2, s. 32.6. -/
def priceDocumentAutomaticallyRejected
    (verifiedHistoricalApplicability : Prop) (late solelyPublicBodyDelay electronicChannelMissing unreadableAfterIntegrityCheck multipleDistinctSubmissions paperDuplicate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((late ∧
    ¬ solelyPublicBodyDelay) ∨ electronicChannelMissing ∨ unreadableAfterIntegrityCheck ∨ multipleDistinctSubmissions ∨ paperDuplicate)

/-- C-65.1, r. 2, s. 32.7. -/
def priceDocumentCrossReferenceApplies (verifiedHistoricalApplicability : Prop) (documentRelatesToTenderedPrice : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (documentRelatesToTenderedPrice)

/-- C-65.1, r. 2, s. 32.8. -/
def priceOpeningNamesPublicationTimely (verifiedHistoricalApplicability : Prop) (businessDaysAfterOpening : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (businessDaysAfterOpening ≤ 4)

/-- C-65.1, r. 2, s. 32.9. -/
def noncomplianceRejectionNoticeTimely (verifiedHistoricalApplicability : Prop) (daysAfterAward : Nat) (statesReason : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterAward ≤ 15 ∧ statesReason)

/-- C-65.1, r. 2, s. 32.10. -/
def priceRequestWinner (verifiedHistoricalApplicability : Prop) (chosen : Nat) (compliantPrices : List Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (chosen ∈ compliantPrices ∧ ∀ price ∈ compliantPrices, chosen ≤ price)

/-- C-65.1, r. 2, s. 32.11. -/
def publicationCrossReferenceApplies (verifiedHistoricalApplicability : Prop) (contractAfterPriceRequest : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (contractAfterPriceRequest)

/-- C-65.1, r. 2, s. 34. -/
def employmentEquityDivisionApplies (verifiedHistoricalApplicability : Prop) (section4Paragraph1Or2Body : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section4Paragraph1Or2Body)

/-- C-65.1, r. 2, s. 35. -/
def quebecEquityAttestationRequired
    (verifiedHistoricalApplicability : Prop) (quebecSupplierOrSubcontractor : Prop) (amount employees : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (quebecSupplierOrSubcontractor ∧ 100000 ≤ amount ∧ 100 < employees)

/-- C-65.1, r. 2, s. 36. -/
def contractingBarAfterAttestationCancellation
    (verifiedHistoricalApplicability : Prop) (attestationCancelled replacementAttestation coveredContract : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (attestationCancelled ∧ ¬ replacementAttestation ∧ coveredContract)

/-- C-65.1, r. 2, s. 37. -/
def preferenceMarginCompliant
    (verifiedHistoricalApplicability : Prop) (percent : Nat) (competitionUndulyReduced openToAnySupplier disclosedInTender : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (percent ≤ 10 ∧ competitionUndulyReduced ∧ openToAnySupplier ∧ disclosedInTender)

/-- C-65.1, r. 2, s. 37.1. -/
def taxCertificateRequired (verifiedHistoricalApplicability : Prop) (expenditure : Nat) (applicableExemption : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (25000 ≤ expenditure ∧ ¬ applicableExemption)

/-- C-65.1, r. 2, s. 37.2. -/
def taxCertificateIssuable (verifiedHistoricalApplicability : Prop) (requiredFilingsMade noDisqualifyingOverdueAccount : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredFilingsMade ∧ noDisqualifyingOverdueAccount)

/-- C-65.1, r. 2, s. 37.3. -/
def certificateTimingCompliant (verifiedHistoricalApplicability : Prop) (issuedByApplicableDeadline withinValidityPeriod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (issuedByApplicableDeadline ∧ withinValidityPeriod)

/-- C-65.1, r. 2, s. 37.4. -/
def certificateSubmissionProhibited
    (verifiedHistoricalApplicability : Prop) (falseOrInaccurateCertificate anotherSuppliersCertificate falselyDeniesHoldingRequiredCertificate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (falseOrInaccurateCertificate ∨ anotherSuppliersCertificate ∨ falselyDeniesHoldingRequiredCertificate)

/-- C-65.1, r. 2, s. 37.5. -/
def assistanceProhibited
    (verifiedHistoricalApplicability : Prop) (assistsByActOrOmission encouragesOrAuthorizes section374Contravention : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((assistsByActOrOmission ∨ encouragesOrAuthorizes) ∧ section374Contravention)

/-- C-65.1, r. 2, s. 37.6. -/
def taxCertificateExemption (verifiedHistoricalApplicability : Prop) (qualifyingQuebecEstablishment safetyOrPropertyEmergency : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ qualifyingQuebecEstablishment ∨ safetyOrPropertyEmergency)

/-- C-65.1, r. 2, s. 38. -/
def initialPublicTenderPublicationTimely (verifiedHistoricalApplicability : Prop) (daysAfterConclusion : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterConclusion ≤ 30)

/-- C-65.1, r. 2, s. 38.1. -/
def publicTenderAmendmentNoticeDue (verifiedHistoricalApplicability : Prop) (initial cumulativeIncrease : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (initial < 10 * cumulativeIncrease)

/-- C-65.1, r. 2, s. 38.2. -/
def publicTenderFinalPublicationTimely (verifiedHistoricalApplicability : Prop) (jointCall : Bool) (daysAfterEnd : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterEnd ≤ (if jointCall then 120 else 90))

/-- C-65.1, r. 2, s. 38.3. -/
def publicTenderResultsAccessNoticeRequired
    (verifiedHistoricalApplicability : Prop) (multiSupplierDelivery priceListPreventsPublication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (multiSupplierDelivery ∧ priceListPreventsPublication)

/-- C-65.1, r. 2, s. 39. -/
def initialPrivateRoutePublicationTimely
    (verifiedHistoricalApplicability : Prop) (noIntentNoticeSpecialRoute : Bool) (daysAfterConclusion : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterConclusion ≤ (if noIntentNoticeSpecialRoute then 5 else 30))

/-- C-65.1, r. 2, s. 39.1. -/
def privateRouteAmendmentPublicationTimely (verifiedHistoricalApplicability : Prop) (daysAfterAmendment : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterAmendment ≤ 120)

/-- C-65.1, r. 2, s. 39.2. -/
def finalSmallContractDisclosureRequired (verifiedHistoricalApplicability : Prop) (atConclusion actuallyPaid : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (atConclusion < 25000 ∧ 25000 ≤ actuallyPaid)

/-- C-65.1, r. 2, s. 39.3. -/
def privateRouteResultsAccessNoticeRequired
    (verifiedHistoricalApplicability : Prop) (multiSupplierDelivery priceListPreventsPublication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (multiSupplierDelivery ∧ priceListPreventsPublication)

/-- C-65.1, r. 2, s. 40. -/
def privateRoutePublicationExcused (verifiedHistoricalApplicability : Prop) (coveredConfidentialOrProtectedInformation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredConfidentialOrProtectedInformation)

/-- C-65.1, r. 2, s. 41. -/
def arbitrationAuthoritySatisfied (verifiedHistoricalApplicability : Prop) (coveredPublicBody ministerOfJusticeAuthorization : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPublicBody → ministerOfJusticeAuthorization)

/-- C-65.1, r. 2, s. 42. -/
def performanceReportRequired (verifiedHistoricalApplicability : Prop) (performanceConsideredUnsatisfactory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (performanceConsideredUnsatisfactory)

/-- C-65.1, r. 2, s. 43. -/
def performanceEvaluationTimely (verifiedHistoricalApplicability : Prop) (daysAfterEnd : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterEnd ≤ 60)

/-- C-65.1, r. 2, s. 44. -/
def supplierCommentsTimely (verifiedHistoricalApplicability : Prop) (written : Prop) (daysFromReceipt : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (written ∧ daysFromReceipt ≤ 30)

/-- C-65.1, r. 2, s. 45. -/
def performanceDeemedSatisfactory
    (verifiedHistoricalApplicability : Prop) (daysFromApplicableTrigger : Nat) (ceoActedWithinPrescribedTime : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (30 < daysFromApplicableTrigger ∧ ¬ ceoActedWithinPrescribedTime)

/-- C-65.1, r. 2, s. 45.1. -/
def certificateOffenceProvisionApplies (verifiedHistoricalApplicability : Prop) (violatesSection374 violatesSection375 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (violatesSection374 ∨ violatesSection375)

/-- C-65.1, r. 2, s. 46.1. -/
def revenueMinisterEnforcement (verifiedHistoricalApplicability : Prop) (provision372 provision374 provision375 provision451 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (provision372 ∨ provision374 ∨ provision375 ∨ provision451)

/-- C-65.1, r. 2, s. 46.2. -/
def section92ElectronicTenderException
    (verifiedHistoricalApplicability : Prop) (cagSupplyCall electronicallyTransmitted priceListCannotIdentifyTotal : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (cagSupplyCall ∧ electronicallyTransmitted ∧ priceListCannotIdentifyTotal)

end QuebecLaw.PublicContracting.SupplyContracts053To104
