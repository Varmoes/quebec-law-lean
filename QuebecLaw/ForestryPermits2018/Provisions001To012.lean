namespace QuebecLaw.ForestryPermits2018.Provisions001To012

/-- Section 60. Sections 1–12 began to apply fifteen days after Gazette publication.
    Verify separately that the original version governs the relevant event. -/
def originalEditionApplies (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedOriginalEdition ∧ 20180816 ≤ dateYYYYMMDD

/-- Section 1. The overlapping-permit restriction is on the natural person route. -/
def domesticPermitEligible (originalEdition naturalPerson otherDomesticPermitOverlaps
    managesCoveredOutfittingOperationControlledZoneOrWildlifeReserve : Prop) : Prop :=
  originalEdition ∧ ((naturalPerson ∧ ¬ otherDomesticPermitOverlaps) ∨
    managesCoveredOutfittingOperationControlledZoneOrWildlifeReserve)

/-- Section 2. The enterprise's economic activities include both conversion and sale. -/
def commercialPermitEligible (originalEdition enterprise processesTimberIntoFirewood
    sellsThatFirewood : Prop) : Prop :=
  originalEdition ∧ enterprise ∧ processesTimberIntoFirewood ∧ sellsThatFirewood

/-- Section 3. Core filing requirements for either permit category. -/
def permitApplicationComplies (originalEdition inWritingToMinister
    applicableApplicantInformation activityNatureLocationPeriodAndVolume : Prop) : Prop :=
  originalEdition ∧ inWritingToMinister ∧ applicableApplicantInformation ∧
    activityNatureLocationPeriodAndVolume

/-- Section 3(3). Positive denominator represents an exact nonnegative rational volume.
    A request of n/d apparent cubic metres meets the limit exactly when 2n ≤ 45d. -/
def naturalPersonDomesticVolumeWithinLimit (originalEdition : Prop)
    (apparentCubicMetresNumerator denominator : Nat) : Prop :=
  originalEdition ∧ 0 < denominator ∧ 2 * apparentCubicMetresNumerator ≤ 45 * denominator

/-- Section 3(4). Minister-required engineering and scaling items are separate conditions. -/
def requestedCommercialMaterialComplies (originalEdition
    engineerAssessmentRequired engineerAssessmentProvided scalingRequired
    article70ScalingPerformed engineerPrescriptionRequired engineerPrescriptionProvided :
    Prop) : Prop :=
  originalEdition ∧ (engineerAssessmentRequired → engineerAssessmentProvided) ∧
    (scalingRequired → article70ScalingPerformed) ∧
    (engineerPrescriptionRequired → engineerPrescriptionProvided)

/-- Section 4. Public utility qualifies the prior renewal-refusal branch only. -/
def priorPermitGroundForDiscretionaryRefusal (originalEdition priorSection73ActivityPermit
    previouslySuspended previouslyCancelled previouslyRefusedRenewal forPublicUtility : Prop) :
    Prop :=
  originalEdition ∧ priorSection73ActivityPermit ∧
    (previouslySuspended ∨ previouslyCancelled ∨ (previouslyRefusedRenewal ∧ ¬ forPublicUtility))

/-- Section 5. The dues amount appears on a permit when scaling is not required. -/
def permitContentComplies (originalEdition statesNumberAndTerm identifiesHolder
    describesAuthorizedActivityAndTimber statesActivityConditions scalingRequired
    statesDues : Prop) : Prop :=
  originalEdition ∧ statesNumberAndTerm ∧ identifiesHolder ∧
    describesAuthorizedActivityAndTimber ∧ statesActivityConditions ∧
    (¬ scalingRequired → statesDues)

/-- Section 6. Amount in cents per apparent cubic metre in the original text. -/
def baseDomesticCentsPerApparentCubicMetre : Nat := 150

def baseDomesticRateApplies (originalEdition domesticFirewoodPermit : Prop) : Prop :=
  originalEdition ∧ domesticFirewoodPermit

/-- Section 7. Publication of the adjusted rate can use any of the three channels. -/
def indexedRatePublicationComplies (originalEdition publishedPartOneGazette
    publishedTimberMarketingWebsite otherAppropriateMeans : Prop) : Prop :=
  originalEdition ∧
    (publishedPartOneGazette ∨ publishedTimberMarketingWebsite ∨ otherAppropriateMeans)

def indexationDeferralMayEnd (originalEdition : Prop)
    (increaseFromCumulativePostponedRatesCents : Nat) : Prop :=
  originalEdition ∧ 5 ≤ increaseFromCumulativePostponedRatesCents

/-- Section 8. Distinct payment triggers and non-reimbursement when no scaling is required. -/
def noScalingDuesComply (originalEdition noScalingRequired basedOnSubmittedAssessment
    dueOnIssuance nonReimbursable : Prop) : Prop :=
  originalEdition ∧ noScalingRequired ∧ basedOnSubmittedAssessment ∧ dueOnIssuance ∧ nonReimbursable

def requiredScalingDuesPayable (originalEdition scalingRequired
    asOfBillingOrAccordingToPermitDirections : Prop) : Prop :=
  originalEdition ∧ scalingRequired ∧ asOfBillingOrAccordingToPermitDirections

/-- Section 9. Domestic location modification requires resource depletion. -/
def domesticLocationChangeMayBeRequested (originalEdition domesticPermit
    permittedVolumeCannotBeFullyHarvestedAtOriginalLocationBecauseOfDepletion : Prop) : Prop :=
  originalEdition ∧ domesticPermit ∧
    permittedVolumeCannotBeFullyHarvestedAtOriginalLocationBecauseOfDepletion

/-- Section 10. Commercial volume and location modification are distinct grounds. -/
def commercialChangeMayBeRequested (originalEdition commercialPermit requestedVolumeIncrease
    requestedLocationChangeDueToQualifyingDepletion : Prop) : Prop :=
  originalEdition ∧ commercialPermit ∧
    (requestedVolumeIncrease ∨ requestedLocationChangeDueToQualifyingDepletion)

/-- Section 11. The commercial volume-increase route includes section 3(4). -/
def modificationApplicationComplies (originalEdition writtenToMinister permitAndActivity
    applicantInformation changesDescribed commercialVolumeIncrease compliedWithSection3Paragraph4 :
    Prop) : Prop :=
  originalEdition ∧ writtenToMinister ∧ permitAndActivity ∧ applicantInformation ∧
    changesDescribed ∧ (commercialVolumeIncrease → compliedWithSection3Paragraph4)

/-- Section 12. Dues already payable when the holder applied must have been paid. -/
def modificationBarredForUnpaidDues (originalEdition duesPayableAtApplication unpaidByHolder :
    Prop) : Prop :=
  originalEdition ∧ duesPayableAtApplication ∧ unpaidByHolder

end QuebecLaw.ForestryPermits2018.Provisions001To012
