namespace QuebecLaw.ForestryPermits2018.Provisions025To036

/-- Section 60. Date is YYYYMMDD, with historical applicability supplied independently. -/
def originalForestryPermitRulesApply (date : Nat)
    (verifiedOriginalVersionApplies : Prop) : Prop :=
  20180816 ≤ date ∧ verifiedOriginalVersionApplies

variable (date : Nat) (verifiedOriginalVersionApplies : Prop)

/-- Original s. 25. Both report parts must meet their respective deadlines and contents. -/
def sugarBushAnnualReportComplies (firstPartDate secondPartDate : Nat)
    (requiredFirstPartContents requiredSecondPartContents : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    date / 10000 * 10000 + 101 ≤ firstPartDate ∧
    firstPartDate ≤ date / 10000 * 10000 + 601 ∧
    date / 10000 * 10000 + 101 ≤ secondPartDate ∧
    secondPartDate ≤ date / 10000 * 10000 + 1231 ∧
    requiredFirstPartContents ∧ requiredSecondPartContents

/-- Original s. 26. Transfer application prerequisites and separate quota condition. -/
def sugarBushTransferApplicationCore
    (writtenToMinisterByApplicant applicantAndPermitInformation holderSworeFullRenunciation
      workDetailsRequired workDetailsProvided permitLinkedToQuota quotaTransferred
      otherAtLeastEquivalentQuota : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    writtenToMinisterByApplicant ∧ applicantAndPermitInformation ∧ holderSworeFullRenunciation ∧
    (workDetailsRequired → workDetailsProvided) ∧
    (permitLinkedToQuota → quotaTransferred ∨ otherAtLeastEquivalentQuota)

/-- Original s. 27. A prior public-utility nonrenewal is excluded from the five-year bar. -/
def sugarBushTransferConditionsMet
    (holderComplied authorizedWorkAndInfrastructureCompleted allRequiredPropertyRemovedOrTransferred
      priorCancellationWithinFiveYears priorNonrenewalWithinFiveYears
      priorNonrenewalForPublicUtility : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧ holderComplied ∧
    authorizedWorkAndInfrastructureCompleted ∧ allRequiredPropertyRemovedOrTransferred ∧
    ¬ priorCancellationWithinFiveYears ∧
    (priorNonrenewalWithinFiveYears → priorNonrenewalForPublicUtility)

/-- Original s. 28. Discretionary refusal to transfer, distinct from the section 27 bar. -/
def sugarBushTransferDiscretionaryRefusalAvailable
    (priorSection73Permit suspended cancelled nonrenewed nonrenewalForPublicUtility : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧ priorSection73Permit ∧
    (suspended ∨ cancelled ∨ (nonrenewed ∧ ¬ nonrenewalForPublicUtility))

/-- Original s. 29. Eligibility for a Canadian yew harvest permit. -/
def canadianYewShrubPermitEligibility
    (holdsOperatingPermitInSpecifiedPharmaceuticalProcessingClassUnderRegulation : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    holdsOperatingPermitInSpecifiedPharmaceuticalProcessingClassUnderRegulation

/-- Original s. 30. Eligibility for a forest biomass permit to supply a wood processing plant. -/
def forestBiomassPermitEligibility (personOrBodyAppliesForCoveredBiomassPermit : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    personOrBodyAppliesForCoveredBiomassPermit

/-- Original s. 31. Written application and required particulars, including known information. -/
def woodProcessingHarvestPermitApplicationCore
    (writtenToMinister applicantParticulars activityParticulars destinationKnown destinationProvided
      otherWorkerIdentityRequiredAndKnown workerParticularsProvided : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    writtenToMinister ∧ applicantParticulars ∧ activityParticulars ∧
    (destinationKnown → destinationProvided) ∧
    (otherWorkerIdentityRequiredAndKnown → workerParticularsProvided)

/-- Original s. 32. Discretionary refusal to issue a permit based on qualifying permit history. -/
def woodProcessingHarvestPermitRefusalAvailable
    (priorSection73Permit suspended cancelled nonrenewed nonrenewalForPublicUtility : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧ priorSection73Permit ∧
    (suspended ∨ cancelled ∨ (nonrenewed ∧ ¬ nonrenewalForPublicUtility))

/-- Original s. 33. Permit contents. Yearly terms apply to the timber permit. -/
def woodProcessingHarvestPermitContentsCore
    (numberAndTerm holderParticulars authorizedActivityParticulars applicableConditions
      timberPermit yearlyHarvestingTerms : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    numberAndTerm ∧ holderParticulars ∧ authorizedActivityParticulars ∧ applicableConditions ∧
    (timberPermit → yearlyHarvestingTerms)

/-- Original s. 34. Base amount in cents per green metric ton, before section 36 adjustment. -/
def canadianYewBaseDuesRate (centsPerGreenMetricTon : Nat)
    (coveredShrubHarvestPermit : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    coveredShrubHarvestPermit ∧ centsPerGreenMetricTon = 10095

/-- Original s. 35. Base amount in cents per green metric ton, before section 36 adjustment. -/
def forestBiomassBaseDuesRate (centsPerGreenMetricTon : Nat)
    (coveredSection86Point2BiomassPermit : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    coveredSection86Point2BiomassPermit ∧ centsPerGreenMetricTon = 10

/-- Original s. 36. Adjustment and publication both follow section 7. -/
def woodProcessingHarvestDuesAdjustmentComplies
    (duesUnder34Or35 adjustedUnder7 publishedUnder7 : Prop) : Prop :=
  originalForestryPermitRulesApply date verifiedOriginalVersionApplies ∧
    (duesUnder34Or35 → adjustedUnder7 ∧ publishedUnder7)

end QuebecLaw.ForestryPermits2018.Provisions025To036
