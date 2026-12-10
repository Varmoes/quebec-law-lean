import QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

namespace QuebecLaw.RealEstateBrokerage.OriginalSpecialAuthorizationAndFees

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

/-- Section 37. Timing, destination, required information and requested licence or title. -/
def ExaminationApplicationSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (sentToOrganization beforeSetDate requiredSectionFiveMaterialsIncluded licenceOrTitleSpecified : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (sentToOrganization ∧ beforeSetDate ∧ requiredSectionFiveMaterialsIncluded ∧ licenceOrTitleSpecified)

/-- Section 38. Three supplemental applications within twelve months of initial exam failure. -/
def SupplementalExamApplicationAvailable
    (verifiedApplicableVersion : Prop) (date : Nat)
    (failedInitialExam : Prop) (supplementalApplicationsAlreadyMade monthsSinceInitialExam : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (failedInitialExam ∧ supplementalApplicationsAlreadyMade < 3 ∧ monthsSinceInitialExam ≤ 12)

/-- Section 39. Alternative grounds for discretionary cancellation. -/
def ExamCancellationAvailable
    (verifiedApplicableVersion : Prop) (date : Nat)
    (falseRepresentationInApplication seriouslyAndRepeatedlyOrContinuouslyDisrupted : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (falseRepresentationInApplication ∨ seriouslyAndRepeatedlyOrContinuouslyDisrupted)

/-- Section 40. Discretionary authorization gate with application, outside-Québec certificate and three payments. -/
def SpecialAuthorizationCoreEligibility
    (verifiedApplicableVersion : Prop) (date : Nat)
    (otherThanBrokerOrAgency completeApplication outwardAuthorizationCertified chapterThreeFeesPaid indemnityContributionPaid liabilityPremiumPaid : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (otherThanBrokerOrAgency ∧ completeApplication ∧ outwardAuthorizationCertified ∧ chapterThreeFeesPaid ∧ indemnityContributionPaid ∧ liabilityPremiumPaid)

/-- Section 41. Authorization effective only for activities within stated limits and conditions. -/
def SpecialAuthorizationCoversActivity
    (verifiedApplicableVersion : Prop) (date : Nat)
    (issuedByOrganization activityWithinLimitsAndConditions : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (issuedByOrganization ∧ activityWithinLimitsAndConditions)

/-- Section 42. Special authorization of represented principal is required. -/
def RepresentativeSpecialAuthorizationGate
    (verifiedApplicableVersion : Prop) (date : Nat)
    (naturalPersonActingForPrincipal principalHasSpecialAuthorization : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (naturalPersonActingForPrincipal → principalHasSpecialAuthorization)

/-- Section 43. Ongoing outside authority, regulatory compliance, trust deposit and assistance duties. -/
def SpecialAuthorizationOngoingRequirementsSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (authorizationInForce stillAuthorizedOutsideQuebec compliesAsIfLicensed coveredFundsDepositedWithLicensee assistedByQualifyingLicensee : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (authorizationInForce → stillAuthorizedOutsideQuebec ∧ compliesAsIfLicensed ∧ coveredFundsDepositedWithLicensee ∧ assistedByQualifyingLicensee)

/-- Section 44. Marketing particulars and limits, plus prompt written notice to Québec brokerage counterparties. -/
def SpecialAuthorizationBusinessDisclosureSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (coveredMarketing jurisdictionAndQuebecAuthorizationAppearAfterName limitsStated quebecBusinessCounterparty informedPromptlyInWritingOfAuthorizationAndLimits : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ ((coveredMarketing → jurisdictionAndQuebecAuthorizationAppearAfterName ∧ limitsStated) ∧ (quebecBusinessCounterparty → informedPromptlyInWritingOfAuthorizationAndLimits))

/-- Section 45. Original annual base amounts for broker and agency licences, including the mortgage classes. -/
def OriginalAnnualLicenceBaseFeeEquals
    (verifiedApplicableVersion : Prop) (date : Nat)
    (brokerLicence : Bool) (dollars : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (dollars = (if brokerLicence then 850 else 500))

/-- Section 46. Original special authorization fee for natural person or represented entity/group. -/
def OriginalSpecialAuthorizationBaseFeeEquals
    (verifiedApplicableVersion : Prop) (date : Nat)
    (naturalPerson : Bool) (dollars : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (dollars = (if naturalPerson then 850 else 500))

/-- Section 47. Round down below fifty cents and up from fifty cents on the adjusted amount. -/
def IndexedFeeRoundedAsRequired
    (verifiedApplicableVersion : Prop) (date : Nat)
    (adjustedCents roundedDollars : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (roundedDollars = (adjustedCents + 50) / 100)

/-- Section 48. Professional skills purpose of additional training. -/
def AdditionalTrainingPurposeSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (developsMaintainsUpdatesImprovesOrBroadensProfessionalSkills : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (developsMaintainsUpdatesImprovesOrBroadensProfessionalSkills)

/-- Section 49. Required minimum subject-matter scope for additional training. -/
def AdditionalTrainingTopicsCovered
    (verifiedApplicableVersion : Prop) (date : Nat)
    (applicableEnumeratedTopicsIncluded : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (applicableEnumeratedTopicsIncluded)

/-- Section 50. Organization approves content, sets time requirements and specifies qualified providers. -/
def TrainingActivityOversightSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (contentApproved durationAndCompletionWindowSet qualifiedProvidersSpecified : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (contentApproved ∧ durationAndCompletionWindowSet ∧ qualifiedProvidersSpecified)

/-- Section 51. Single commencement date of May 1, 2010. -/
def OriginalRegulationCommencedBy (date : Nat) : Prop :=
  20100501 ≤ date

end QuebecLaw.RealEstateBrokerage.OriginalSpecialAuthorizationAndFees
