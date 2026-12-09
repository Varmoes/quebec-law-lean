namespace QuebecLaw.CourtsOfJustice.JudicialPensionIndexingAndTransfers

/-- Section 246.13. Expanded chief judge designation for sections 246.3–246.12. -/
def chiefJudgeForIndexingSections
    (isChiefJudge isSeniorAssociateChiefJudge isAssociateChiefJudge : Prop) : Prop :=
  isChiefJudge ∨ isSeniorAssociateChiefJudge ∨ isAssociateChiefJudge

/-- Section 246.14. Annual indexing class for pre-cutoff retirements. -/
def earlyRetirementIndexing
    (retiredBeforeMayThirtyFirst1978 judgeOrSurvivingSpouseReceivesPlanPension : Prop) : Prop :=
  retiredBeforeMayThirtyFirst1978 ∧ judgeOrSurvivingSpouseReceivesPlanPension

/-- Section 246.14.1. Conditional indexing of other plan pensions. -/
def otherPensionIndexing
    (requirementsOf1990ActSections25To29Met : Prop) : Prop :=
  requirementsOf1990ActSections25To29Met

/-- Section 246.14.2. Refund route for departing judge with no pension or transfer. -/
def departingJudgeRefund
    (ceasedOffice noAnnualPlanPension serviceYearsTransferredUnder246Point24 : Prop) : Prop :=
  ceasedOffice ∧ noAnnualPlanPension ∧ ¬ serviceYearsTransferredUnder246Point24

/-- Section 246.14.3. Six percent annual compounding and temporal bounds. -/
def indexingRefundInterestTerms
    (annualRatePercent : Nat)
    (compoundsAnnually startsAtPaymentYearMidpoint endsAtApplicableStatutoryDate : Prop) : Prop :=
  annualRatePercent = 6 ∧ compoundsAnnually ∧ startsAtPaymentYearMidpoint ∧ endsAtApplicableStatutoryDate

/-- Section 246.14.4. Eligibility to restore indexing after repayment. -/
def renewedIndexing
    (monthsSinceNewOfficeStart : Nat)
    (refundPreviouslyReceived reappointedToCoveredOffice writtenNoticeToRetraiteQuebec : Prop)
    (repaidRefundWithRequiredInterest : Prop) : Prop :=
  refundPreviouslyReceived ∧ reappointedToCoveredOffice ∧ monthsSinceNewOfficeStart ≤ 12 ∧ writtenNoticeToRetraiteQuebec ∧ repaidRefundWithRequiredInterest

/-- Section 246.14.5. Share protected from seizure under the listed exceptions. -/
def protectedFraction
    (protectedPercent : Nat)
    (coveredFamilyPartitionOrDebt : Bool) : Prop :=
  protectedPercent = (if coveredFamilyPartitionOrDebt then 50 else 100)

/-- Section 246.15. Ninety-day challenge window with subject exclusion. -/
def decisionContest
    (daysAfterMailing : Nat)
    (properEligibleApplicant excludedEstablishmentOrValuationDecision : Prop) : Prop :=
  properEligibleApplicant ∧ ¬ excludedEstablishmentOrValuationDecision ∧ daysAfterMailing ≤ 90

/-- Section 246.16. Gate for statement of accumulated rights. -/
def partitionStatementRequest
    (qualifyingProceedingOrMediationOrNotarialDissolution prescribedRequestToRetraiteQuebec : Prop) : Prop :=
  qualifyingProceedingOrMediationOrNotarialDissolution ∧ prescribedRequestToRetraiteQuebec

/-- Section 246.16.1. Cohabitation cessation agreement, twelve-month window and half-value cap. -/
def formerPartnerPartition
    (monthsSinceSeparation awardedValue accruedValue : Nat)
    (qualifiesUnder224Point14Paragraph2 commonLifeEnded statedConditionsMet : Prop) : Prop :=
  qualifiesUnder224Point14Paragraph2 ∧ commonLifeEnded ∧ monthsSinceSeparation ≤ 12 ∧ statedConditionsMet ∧ 2 * awardedValue ≤ accruedValue

/-- Section 246.17. Establishment and valuation of rights under regulation. -/
def regulatedValuation
    (rightsEstablishedUnderRegulation actuarialAssessmentUnderRegulation applicableDateUsed : Prop) : Prop :=
  rightsEstablishedUnderRegulation ∧ actuarialAssessmentUnderRegulation ∧ applicableDateUsed

/-- Section 246.18. Retraite Québec settlement on prescribed request. -/
def paymentToSpouse
    (prescribedRequest sumAwardedToSpouse retraiteQuebecSettlesAward : Prop) : Prop :=
  prescribedRequest ∧ sumAwardedToSpouse → retraiteQuebecSettlesAward

/-- Section 246.19. Inalienability and immunity from seizure category. -/
def paidSpouseSumProtection
    (sumPaidToSpouseOrYieldedInterestOrResultingBenefit : Prop) : Prop :=
  sumPaidToSpouseOrYieldedInterestOrResultingBenefit

/-- Section 246.20. Reduction after payment to spouse. -/
def postPaymentReduction
    (spouseAwardPaid planPaymentReducedUnderRegulation : Prop) : Prop :=
  spouseAwardPaid → planPaymentReducedUnderRegulation

/-- Section 246.21. Extinction of other spousal plan entitlements. -/
def extinguishmentAfterPartition
    (separationFromBedAndBoard planRightsIncludedInShareableValue spouseObtainedFamilyPatrimonyPartition : Prop)
    (resumedCommonLife : Prop) : Prop :=
  separationFromBedAndBoard ∧ planRightsIncludedInShareableValue ∧ spouseObtainedFamilyPatrimonyPartition ∧ ¬ resumedCommonLife

/-- Section 246.22. Possible effective date before Gazette publication. -/
def regulationRetroactivity
    (regulationUnderSection earlierDateSpecified : Prop) : Prop :=
  regulationUnderSection ∧ earlierDateSpecified

/-- Section 246.22.1. Priority of Part VI.4 for listed Parts. -/
def compensationPartPriority
    (subjectToPartSixPointFour : Prop) : Prop :=
  subjectToPartSixPointFour

/-- Section 246.23. Application required for plan benefit or refund. -/
def benefitApplicationGate
    (requestedFromRetraiteQuebec : Prop) : Prop :=
  requestedFromRetraiteQuebec

/-- Section 246.23.1. Eligibility and 180-day application deadline for prior-plan transfer. -/
def priorPlanTransfer
    (daysAfterAppointment : Nat)
    (coveredRecipientPlan transferablePreAppointmentBenefitsUnderRegisteredPlan coveredBy246Point24Agreement : Prop) : Prop :=
  coveredRecipientPlan ∧ transferablePreAppointmentBenefitsUnderRegisteredPlan ∧ ¬ coveredBy246Point24Agreement ∧ daysAfterAppointment ≤ 180

/-- Section 246.23.2. Pre-amendment rule for previously acquired pensions. -/
def earlierIndexingRule
    (deferredPensionAcquiredBeforeMaySixth2008 : Prop) : Prop :=
  deferredPensionAcquiredBeforeMaySixth2008

/-- Section 246.23.3. Early or postponed start within statutory bounds. -/
def alternativeDeferredStart
    (ageYears : Nat)
    (retiresOnOrBeforeStart noLaterThanEndOfYearAgeSixtyNine : Prop) : Prop :=
  55 ≤ ageYears ∧ retiresOnOrBeforeStart ∧ noLaterThanEndOfYearAgeSixtyNine

/-- Section 246.23.4. Section 245 arbitration scope. -/
def transferArbitration
    (disputeBetweenJudgeAndRetraiteQuebec arisesUnder246Point23Point1To3 : Prop) : Prop :=
  disputeBetweenJudgeAndRetraiteQuebec ∧ arisesUnder246Point23Point1To3

/-- Section 246.24. Historical deadline and authority for municipal transfer agreements. -/
def municipalTransferAgreement
    (concludedBeforeAprilFirst2024 governmentAuthorized eligibleMunicipalParty : Prop)
    (qualifyingPlansAndService : Prop) : Prop :=
  concludedBeforeAprilFirst2024 ∧ governmentAuthorized ∧ eligibleMunicipalParty ∧ qualifyingPlansAndService

/-- Section 246.25. Payment periods and conditions prescribed by regulation. -/
def pensionPaymentTerms
    (paymentFollowsRegulationUnderR10Section148 : Prop) : Prop :=
  paymentFollowsRegulationUnderR10Section148

/-- Section 246.26. At least triennial actuarial valuation. -/
def actuarialValuationFrequency
    (yearsBetweenValuations : Nat)
    (preparesForJusticeMinister retraiteQuebecDesignatedActuaries : Prop) : Prop :=
  yearsBetweenValuations ≤ 3 ∧ preparesForJusticeMinister ∧ retraiteQuebecDesignatedActuaries

/-- Section 246.26.1. Municipal rate intervals and basis. -/
def municipalRateOrder
    (yearsBetweenOrders : Nat)
    (ratesBasedOnLatestValuation : Prop) : Prop :=
  3 ≤ yearsBetweenOrders ∧ ratesBasedOnLatestValuation

/-- Section 246.27. Annual reporting deadline for participating municipalities and Minister. -/
def annualInformation
    (priorYearDataProvidedToRetraiteQuebec providedByMarchFirst : Prop) : Prop :=
  priorYearDataProvidedToRetraiteQuebec ∧ providedByMarchFirst

/-- Section 246.28. Consolidated Revenue Fund flows. -/
def consolidatedFund
    (collectionsPaidIntoFund requiredAmountsDrawnFromFund : Prop) : Prop :=
  collectionsPaidIntoFund ∧ requiredAmountsDrawnFromFund

end QuebecLaw.CourtsOfJustice.JudicialPensionIndexingAndTransfers
