namespace QuebecLaw.AutomobileInsurance.FundAndInformation

/-- Section 149.7. Models the six claimant exclusions. -/
def excludedFromSAAQApplication
    (assignedOrSubrogatedInsurer workplaceCompensationEligible debtorChildOrSpouse
    transportedObjectOwner successorToExcludedPerson noEquivalentRightsAtDomicile : Prop) : Prop
    :=
  assignedOrSubrogatedInsurer ∨ workplaceCompensationEligible ∨ debtorChildOrSpouse ∨
    transportedObjectOwner ∨ successorToExcludedPerson ∨ noEquivalentRightsAtDomicile

/-- Section 149.8. Models the notice condition for specified judgments. -/
def judgmentNoticeRequirementMet
    (qualifyingProceduralJudgment thirtyDayNoticeOfIntentGiven : Prop) : Prop :=
  qualifyingProceduralJudgment → thirtyDayNoticeOfIntentGiven

/-- Section 149.9. Models the preliminary notice and action against the Société. -/
def maySueSAAQAfterUnidentifiedAccident
    (claimCouldSupportApplication identityCannotBeAscertained detailedNoticeGiven
    noSettlementWithinSixtyDays : Prop) : Prop :=
  claimCouldSupportApplication ∧ identityCannotBeAscertained ∧ detailedNoticeGiven ∧
    noSettlementWithinSixtyDays

/-- Section 149.10. Models one statutory power to compensate from the Société's funds. -/
def mayPayUnsatisfiedJudgment
    (unsatisfiedAccidentDamagesJudgment withinPrescribedExtent : Prop) : Prop :=
  unsatisfiedAccidentDamagesJudgment ∧ withinPrescribedExtent

/-- Section 151. Models the regulatory power for licence insurance contributions. -/
def maySetLicenceContribution
    (byRegulation actuariallyValued authorizedFactorBasis : Prop) : Prop :=
  byRegulation ∧ actuariallyValued ∧ authorizedFactorBasis

/-- Section 151.1. Models the registration contribution authority and risk basis. -/
def maySetRegistrationContribution
    (byRegulation actuariallyValued basedOnAccidentRiskOfVehicleType : Prop) : Prop :=
  byRegulation ∧ actuariallyValued ∧ basedOnAccidentRiskOfVehicleType

/-- Section 151.2. Models some statutory calculation factors for insurance contributions on licence issue. -/
def mayPrescribeLicenceIssueCalculationOnFactor
    (byRegulation coveredLicenceIssue timeToScheduledPayment timeSincePreviousExpiry
    previousLicenceCancellation holderRequestedCancellation partialRefundEntitlement
    otherAuthorizedFactor : Prop) : Prop :=
  byRegulation ∧ coveredLicenceIssue ∧ (timeToScheduledPayment ∨ timeSincePreviousExpiry ∨
    previousLicenceCancellation ∨ holderRequestedCancellation ∨ partialRefundEntitlement ∨
    otherAuthorizedFactor)

/-- Section 151.3. Models the types of authorized contribution relief. -/
def mayPrescribeContributionRelief
    (byRegulation coveredLicenceExemptionOrReduction coveredVehicleReduction
    classBasedOwnerExemption : Prop) : Prop :=
  byRegulation ∧ (coveredLicenceExemptionOrReduction ∨ coveredVehicleReduction ∨
    classBasedOwnerExemption)

/-- Section 151.3.1. Models the contribution authority and alternative payers. -/
def maySetPassengerTransportContribution
    (byRegulation actuarialValuation accidentRiskBasis authorizedAutomobileOwner
    transportationSystemOperator : Prop) : Prop :=
  byRegulation ∧ actuarialValuation ∧ accidentRiskBasis ∧ (authorizedAutomobileOwner ∨
    transportationSystemOperator)

/-- Section 155.1. Models the fixed payment to the Consolidated Revenue Fund. -/
def healthServicesPayment1998
    (fiscalYear amountDollars : Nat) : Prop :=
  fiscalYear = 1998 ∧ amountDollars = 88654360

/-- Section 155.2. Models the fallback amount where the required agreement condition fails. -/
def fallbackHealthServicesPayment
    (fiscalYear amountDollars : Nat) (statutoryFallbackTriggered : Prop) : Prop :=
  1999 ≤ fiscalYear ∧ statutoryFallbackTriggered ∧ amountDollars = 88654360

/-- Section 155.3. Models full or partial reimbursement under the agreement. -/
def mayReimburseHealthServicesOnBilling
    (ministerAndSocieteAgree costsPaidUnder155_2SecondParagraph servicesBilled : Prop) : Prop :=
  ministerAndSocieteAgree ∧ costsPaidUnder155_2SecondParagraph ∧ servicesBilled

/-- Section 155.4. Models the agreement, safeguards and review gate for personal information exchange. -/
def mayExchangeNecessaryHealthCostInformation
    (partiesCovered necessaryForChapter effectiveAgreement
    specifiesInformationConfidentialityAndSecurity submittedForOpinion unfavourableOpinion
    governmentApproved : Prop) : Prop :=
  partiesCovered ∧ necessaryForChapter ∧ effectiveAgreement ∧
    specifiesInformationConfidentialityAndSecurity ∧ submittedForOpinion ∧ (unfavourableOpinion
    → governmentApproved)

end QuebecLaw.AutomobileInsurance.FundAndInformation
