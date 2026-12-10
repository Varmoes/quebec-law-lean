import Std.Internal.Rat

namespace QuebecLaw.SupplementalPensions.Provisions001To115

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Captures the Québec establishment reporting route. -/
def quebecWorkplaceScope (c : Context) (reportsForWorkAtQuebecEstablishment : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (reportsForWorkAtQuebecEstablishment)

/-- Section 2. Captures the ordinary exclusion and its linked-plan exception. -/
def noEmployerContributionExclusion (c : Context) (employerContributionRequired linkedToEmployerContributoryPlan : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (¬ employerContributionRequired ∧ ¬ linkedToEmployerContributoryPlan)

/-- Section 2.1. Captures three applicable whole sections retained despite exclusion. -/
def listedProvisionsRemainApplicable (c : Context) (verifiedExcludedPlan : Prop) (sectionNumber : Nat) : Prop :=
  c.sectionApplies "2.1" ∧
    (verifiedExcludedPlan ∧ (sectionNumber = 6 ∨ sectionNumber = 64 ∨ sectionNumber = 107))

/-- Section 3. Captures statutory actuarial qualification. -/
def actuaryQualification (c : Context) (instituteMember fellowOrRecognizedEquivalent : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (instituteMember ∧ fellowOrRecognizedEquivalent)

/-- Section 4. Captures deemed employer conditions for a nonemployee worker. -/
def nonemployeeEmployerDeeming (c : Context) (usesWorkerServices workerIsEmployee contributesForWorker : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (usesWorkerServices ∧ ¬ workerIsEmployee ∧ contributesForWorker)

/-- Section 5. Captures trigger for ineffectiveness. -/
def incompatibleProvisionIneffective (c : Context) (incompatibleWithAct : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (incompatibleWithAct)

/-- Section 6. Captures contract and funding features. -/
def pensionPlanContract (c : Context) (contractProvidesRetirementBenefits contributionFunded : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (contractProvidesRetirementBenefits ∧ contributionFunded)

/-- Section 7. Captures specification of contributions or their calculation method. -/
def definedContributionFeature (c : Context) (contributionRatesOrMethodsFixed : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (contributionRatesOrMethodsFixed)

/-- Section 7.1. Captures prohibition on mixing defined and target benefit provisions. -/
def incompatiblePlanFeatures (c : Context) (definedBenefit targetBenefit : Prop) : Prop :=
  c.sectionApplies "7.1" ∧
    (¬ (definedBenefit ∧ targetBenefit))

/-- Section 8. Captures member payment criterion. -/
def contributoryPlan (c : Context) (membersPayMemberContributions : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (membersPayMemberContributions)

/-- Section 9. Captures continuous insurer guarantee criterion. -/
def insuredPlan (c : Context) (insurerAlwaysGuaranteesRefundsAndBenefits : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (insurerAlwaysGuaranteesRefundsAndBenefits)

/-- Section 10. Captures territorial authorization alternatives. -/
def eligibleLifeInsurer (c : Context) (authorizedInQuebec authorizedElsewhereInCanada section249AgreementApplies : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (authorizedInQuebec ∨ authorizedElsewhereInCanada ∧ section249AgreementApplies)

/-- Section 11. Captures employer count baseline. -/
def multiEmployerBaseline (c : Context) (nEmployers : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (2 ≤ nEmployers)

/-- Section 12. Captures parent and subsidiary relationship by control. -/
def parentCompanyControl (c : Context) (legalPersonControlsOther : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (legalPersonControlsOther)

/-- Section 13. Captures earlier-of effective date. -/
def planEffectiveDate (c : Context) (verifiedServiceStart verifiedOtherStatutoryDate effectiveDay : Nat) : Prop :=
  c.sectionApplies "13" ∧
    (effectiveDay = min verifiedServiceStart verifiedOtherStatutoryDate)

/-- Section 14. Captures ordinary 90-day deadline for written plan. -/
def writtenPlanDeadline (c : Context) (noExtension : Prop) (effectiveDay writingDay : Nat) : Prop :=
  c.sectionApplies "14" ∧
    (noExtension ∧ writingDay ≤ effectiveDay + 90)

/-- Section 14.1. Captures prohibited conditionality trigger. -/
def extrinsicConditionRestriction (c : Context) (definedOrTargetBenefit conditionsProtectedFeatureOnExtrinsicFactor expressStatutoryException : Prop) : Prop :=
  c.sectionApplies "14.1" ∧
    (definedOrTargetBenefit ∧ conditionsProtectedFeatureOnExtrinsicFactor ∧ ¬ expressStatutoryException)

/-- Section 15. Captures integration of the guarantee contract. -/
def guaranteeContractIntegral (c : Context) (refundAndBenefitGuaranteeContract : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (refundAndBenefitGuaranteeContract)

/-- Section 16. Captures trigger for interim responsibilities. -/
def preRegistrationFiduciaryPeriod (c : Context) (effectiveBeforeRegistration : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (effectiveBeforeRegistration)

/-- Section 18. Captures cessation on revocation date. -/
def revocationCessation (c : Context) (revokedUnder32 : Prop) (revocationDay endDay : Nat) : Prop :=
  c.sectionApplies "18" ∧
    (revokedUnder32 ∧ endDay = revocationDay)

/-- Section 19. Captures ordinary no-pre-registration-effect boundary. -/
def ordinaryAmendmentStartRestriction (c : Context) (noException : Prop) (registeredOn effectiveOn : Nat) : Prop :=
  c.sectionApplies "19" ∧
    (noException ∧ registeredOn ≤ effectiveOn)

/-- Section 20. Identifies categories subject to protective restrictions. -/
def adverseAmendmentCategory (c : Context) (cancelsBenefits restrictsEligibility reducesAmountOrValue : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (cancelsBenefits ∨ restrictsEligibility ∨ reducesAmountOrValue)

/-- Section 21. Captures temporal gate for prohibition on reductions. -/
def pensionAlreadyPaidProtection (c : Context) (paymentStartedDay amendmentEffectiveDay : Nat) : Prop :=
  c.sectionApplies "21" ∧
    (paymentStartedDay < amendmentEffectiveDay)

/-- Section 22. Captures amendment classes subject to special rules. -/
def conversionOrSubstitutionAmendment (c : Context) (convertsPlanType substitutesEmployer : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (convertsPlanType ∨ substitutesEmployer)

/-- Section 23. Captures recognition of work or remuneration inputs from before conversion or substitution. -/
def preAmendmentServiceInputs (c : Context) (section22Amendment preAmendmentRemunerationOrHours : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (section22Amendment ∧ preAmendmentRemunerationOrHours)

/-- Section 24. Captures required registration for a plan or amendment. -/
def registrationRequired (c : Context) (newPlan amendment : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (newPlan ∨ amendment)

/-- Section 25. Captures ordinary application deadline for original plan. -/
def registrationApplicationDeadline (c : Context) (noExtension : Prop) (effectiveDay filingDay : Nat) : Prop :=
  c.sectionApplies "25" ∧
    (noExtension ∧ filingDay ≤ effectiveDay + 90)

/-- Section 26. Captures member notice for proposed amendment registration. -/
def memberWrittenNotice (c : Context) (committeeProposesApplication writtenNoticeToEachMember : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (committeeProposesApplication ∧ writtenNoticeToEachMember)

/-- Section 27. Captures dated acknowledgment where application complies. -/
def acknowledgmentDuty (c : Context) (applicationComplies acknowledgmentShowingReceiptDate : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (applicationComplies ∧ acknowledgmentShowingReceiptDate)

/-- Section 28. Captures pre-refusal opportunity. -/
def refusalObservations (c : Context) (opportunityForInterestedPartiesToPresentObservations : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (opportunityForInterestedPartiesToPresentObservations)

/-- Section 29. Captures notice to applicant upon registration. -/
def registrationNotice (c : Context) (registered applicantNotified : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (registered ∧ applicantNotified)

/-- Section 30. Captures deeming after 90 days without any specified response. -/
def deemedRegistrationAfterAcknowledgment (c : Context) (disqualifyingResponseReceived : Prop) (acknowledgmentDay reviewDay : Nat) : Prop :=
  c.sectionApplies "30" ∧
    (acknowledgmentDay + 90 ≤ reviewDay ∧ ¬ disqualifyingResponseReceived)

/-- Section 31. Captures limited evidentiary effect of registration. -/
def registrationNoComplianceProof (c : Context) (registered treatedAsProofOfConformity : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (registered ∧ ¬ treatedAsProofOfConformity)

/-- Section 32. Captures one route to revocation. -/
def mergerRelatedRevocationClass (c : Context) (section32QualifyingChapterXIIMerger : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (section32QualifyingChapterXIIMerger)

/-- Section 32.1. Captures 60-day rule measured from the later statutory trigger. -/
def terminatedPlanDeemedRevocation (c : Context) (terminated : Prop) (verifiedFirstDate verifiedSecondDate revocationDay : Nat) : Prop :=
  c.sectionApplies "32.1" ∧
    (terminated ∧ revocationDay = max verifiedFirstDate verifiedSecondDate + 60)

/-- Section 33. Captures earliest triggering event rule for membership. -/
def firstMembershipTrigger (c : Context) (eligible : Prop) (verifiedEarliestTrigger actualMembershipDay : Nat) : Prop :=
  c.sectionApplies "33" ∧
    (eligible ∧ actualMembershipDay = verifiedEarliestTrigger)

/-- Section 34. Captures either 35% earnings or 700 hours in preceding calendar year. -/
def ordinaryEmployeeEligibility (c : Context) (similarEmployment eligibleForComparableOtherPlan : Prop) (precedingYearRemuneration maximumPensionableEarnings : Rat) (precedingYearHours : Nat) : Prop :=
  c.sectionApplies "34" ∧
    (similarEmployment ∧ ¬ eligibleForComparableOtherPlan ∧ (maximumPensionableEarnings * 35 ≤ precedingYearRemuneration * 100 ∨ 700 ≤ precedingYearHours))

/-- Section 35. Captures eligibility prerequisite for Retraite Québec order. -/
def orderToAcceptEligibleMember (c : Context) (section34Satisfied verifiedOrderGround : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (section34Satisfied ∧ verifiedOrderGround)

/-- Section 36. Captures active membership absent an externally verified end trigger. -/
def activeMembershipRetention (c : Context) (planMember recognizedWithdrawalOrOtherEndTrigger : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (planMember ∧ ¬ recognizedWithdrawalOrOtherEndTrigger)

/-- Section 37. Captures required member contribution category. -/
def requiredMemberContribution (c : Context) (activeMember requiredToPay : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (activeMember ∧ requiredToPay)

/-- Section 38. Captures purpose of current service contribution. -/
def currentServiceContributionPurpose (c : Context) (ensuresCurrentFiscalYearRefundsAndBenefits : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (ensuresCurrentFiscalYearRefundsAndBenefits)

/-- Section 38.1. Captures technical amortization category. -/
def technicalAmortizationCategory (c : Context) (amortizesStatutoryUnfundedActuarialLiability : Prop) : Prop :=
  c.sectionApplies "38.1" ∧
    (amortizesStatutoryUnfundedActuarialLiability)

/-- Section 38.2. Captures special improvement payment subject matter. -/
def improvementSpecialPaymentCategory (c : Context) (arisesFromAdditionalPlanAmendmentObligations : Prop) : Prop :=
  c.sectionApplies "38.2" ∧
    (arisesFromAdditionalPlanAmendmentObligations)

/-- Section 39. Captures insured plan minimum contribution. -/
def insuredContributionMinimum (c : Context) (insuredPlan : Prop) (contribution currentServiceContribution : Rat) : Prop :=
  c.sectionApplies "39" ∧
    (insuredPlan ∧ currentServiceContribution ≤ contribution)

/-- Section 39.1. Captures employer and plan-type authorization gate. -/
def nonTargetEmployerAuthorizationGate (c : Context) (partyEmployer targetBenefitPlan authorizedByRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "39.1" ∧
    (partyEmployer ∧ ¬ targetBenefitPlan ∧ authorizedByRetraiteQuebec)

/-- Section 40. Captures alignment with guaranteed benefit premium. -/
def insuredServiceContributionPremium (c : Context) (insuredPlan : Prop) (currentServiceContribution insurerPremium : Rat) : Prop :=
  c.sectionApplies "40" ∧
    (insuredPlan ∧ currentServiceContribution = insurerPremium)

/-- Section 41. Captures amounts excluded from ordinary instalments. -/
def ordinaryEmployerInstalmentRemainder (c : Context) (yearlyEmployerContribution relievedPortion specialPayment ordinaryAmount : Rat) : Prop :=
  c.sectionApplies "41" ∧
    (ordinaryAmount = yearlyEmployerContribution - relievedPortion - specialPayment)

/-- Section 42. Captures midyear proration trigger. -/
def midyearAmortizationTrigger (c : Context) (amortizationPeriodBeginsInFiscalYear : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (amortizationPeriodBeginsInFiscalYear)

/-- Section 42.1. Captures letter-of-credit relief prerequisites. -/
def letterOfCreditGate (c : Context) (qualifyingLetterOfCreditProvidedToCommittee regulatoryConditionsVerified : Prop) : Prop :=
  c.sectionApplies "42.1" ∧
    (qualifyingLetterOfCreditProvidedToCommittee ∧ regulatoryConditionsVerified)

/-- Section 42.2. Captures payment categories subject to special handling. -/
def separateAmortizationPayments (c : Context) (technicalOrStabilizationAmortization paidByLetterOfCredit : Prop) : Prop :=
  c.sectionApplies "42.2" ∧
    (technicalOrStabilizationAmortization ∧ ¬ paidByLetterOfCredit)

/-- Section 43. Captures end-of-following-month deadline at sequential-month granularity. -/
def collectedContributionRemittanceMonth (c : Context) (collectedMonth remittanceMonth : Nat) : Prop :=
  c.sectionApplies "43" ∧
    (remittanceMonth ≤ collectedMonth + 1)

/-- Section 44. Captures three contribution categories earning interest. -/
def mandatoryInterestContributionClasses (c : Context) (memberContribution additionalVoluntaryContribution definedContributionEmployerPayment : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (memberContribution ∨ additionalVoluntaryContribution ∨ definedContributionEmployerPayment)

/-- Section 45. Captures plan-authorized treatment of interest on defined contribution employer payments. -/
def definedContributionInterestOption (c : Context) (definedContributionEmployerPayment providedByPlan : Prop) : Prop :=
  c.sectionApplies "45" ∧
    (definedContributionEmployerPayment ∧ providedByPlan)

/-- Section 45.1. Captures loss trigger when credited interest follows investment return. -/
def investmentLossAdjustmentTrigger (c : Context) (interestBasedOnActualInvestmentReturn investmentLoss : Prop) : Prop :=
  c.sectionApplies "45.1" ∧
    (interestBasedOnActualInvestmentReturn ∧ investmentLoss)

/-- Section 46. Captures statutory method trigger when plan is silent. -/
def defaultInterestMethodGate (c : Context) (planProvidesOwnMethod : Prop) : Prop :=
  c.sectionApplies "46" ∧
    (¬ planProvidesOwnMethod)

/-- Section 47. Captures entitlement trigger for special interest accounting. -/
def benefitEntitlementInterestContext (c : Context) (memberOrBeneficiaryEntitledToBenefit : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (memberOrBeneficiaryEntitledToBenefit)

/-- Section 48. Captures default rate branch for unpaid contribution. -/
def defaultInterestOnUnpaidContribution (c : Context) (unpaidContribution higherRateInPlanOrInsuredContract : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (unpaidContribution ∧ ¬ higherRateInPlanOrInsuredContract)

/-- Section 49. Captures trust until payment to fund or insurer. -/
def contributionsDeemedHeldInTrust (c : Context) (contributionAndInterestPaidToFundOrInsurer : Prop) : Prop :=
  c.sectionApplies "49" ∧
    (¬ contributionAndInterestPaidToFundOrInsurer)

/-- Section 50. Captures statement of reason for significant contribution change. -/
def significantRemittanceChangeNotice (c : Context) (significantChangeOnRemittance reasonDisclosedToCommitteeOrInsurer : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (significantChangeOnRemittance ∧ reasonDisclosedToCommitteeOrInsurer)

/-- Section 51. Captures 60-day notification deadline. -/
def unpaidContributionReportDeadline (c : Context) (contributionUnpaid : Prop) (dueDay notifyDay : Nat) : Prop :=
  c.sectionApplies "51" ∧
    (contributionUnpaid ∧ dueDay ≤ notifyDay ∧ notifyDay ≤ dueDay + 60)

/-- Section 52. Captures one defense branch for a director. -/
def directorDueCareDefense (c : Context) (exercisedReasonablePrudenceDiligenceAndCare : Prop) : Prop :=
  c.sectionApplies "52" ∧
    (exercisedReasonablePrudenceDiligenceAndCare)

/-- Section 53. Captures the prosecution and unsatisfied judgment branch. -/
def prosecutionAndUnsatisfiedJudgmentBranch (c : Context) (prosecutedWithinTwoYearsAfterDueDate judgmentNotFullySatisfiedUponExecution : Prop) : Prop :=
  c.sectionApplies "53" ∧
    (prosecutedWithinTwoYearsAfterDueDate ∧ judgmentNotFullySatisfiedUponExecution)

/-- Section 54. Captures inclusion of temporary interruption in continuous employment. -/
def temporaryInterruptionContinuity (c : Context) (inEmploymentPeriod temporaryInterruption : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (inEmploymentPeriod ∧ temporaryInterruption)

/-- Section 55. Captures recognition purposes of credited service. -/
def creditedServicePurpose (c : Context) (countsForVesting countsForBenefitComputation : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (countsForVesting ∨ countsForBenefitComputation)

/-- Section 57. Captures approval exception gate. -/
def approvalExceptionForRestrictedFunds (c : Context) (fundsSubjectToRestriction approvedByRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "57" ∧
    (fundsSubjectToRestriction ∧ approvedByRetraiteQuebec)

/-- Section 58. Captures ordinary required life pension form. -/
def defaultLifePension (c : Context) (verifiedException lifePension : Prop) : Prop :=
  c.sectionApplies "58" ∧
    (¬ verifiedException ∧ lifePension)

/-- Section 59. Captures equal periodic amounts absent exceptions. -/
def ordinaryEqualPeriodicAmounts (c : Context) (exceptionIncludingSection672 : Prop) (periodAmounts : List Rat) (referenceAmount : Rat) : Prop :=
  c.sectionApplies "59" ∧
    (¬ exceptionIncludingSection672 ∧ ∀ amount ∈ periodAmounts, amount = referenceAmount)

/-- Section 60. Captures 50% funding ceiling for verified applicable amounts. -/
def memberContributionFundingCeiling (c : Context) (verifiedCoveredBenefitValue memberContributionValueUsed : Rat) : Prop :=
  c.sectionApplies "60" ∧
    (memberContributionValueUsed * 2 ≤ verifiedCoveredBenefitValue)

/-- Section 61. Captures ordinary vesting-date valuation. -/
def benefitValueDetermination (c : Context) (benefitWithin60 verifiedRegulatoryActuarialAssumptions : Prop) (vestingDay valueDay : Nat) : Prop :=
  c.sectionApplies "61" ∧
    (benefitWithin60 ∧ verifiedRegulatoryActuarialAssumptions ∧ valueDay = vestingDay)

/-- Section 63. Captures insurance coverage and service predicate. -/
def insuredCoverageServiceContext (c : Context) (insuredPlanOrUninsuredWithGuarantee serviceCompletedInRelevantPeriod : Prop) : Prop :=
  c.sectionApplies "63" ∧
    (insuredPlanOrUninsuredWithGuarantee ∧ serviceCompletedInRelevantPeriod)

/-- Section 63.1. Captures tax registration trigger. -/
def taxRegistrationLossSwitch (c : Context) (planCannotContinueTaxRegistration : Prop) : Prop :=
  c.sectionApplies "63.1" ∧
    (planCannotContinueTaxRegistration)

/-- Section 64. Captures incorporated designation and revocation rules. -/
def beneficiaryDesignationDependency (c : Context) (verifiedAdaptedCivilCode2445Through2459 : Prop) : Prop :=
  c.sectionApplies "64" ∧
    (verifiedAdaptedCivilCode2445Through2459)

/-- Section 65. Captures six whole-section exceptions to scope rule. -/
def divisionExceptionsSubset (c : Context) (sectionNumber : Nat) : Prop :=
  c.sectionApplies "65" ∧
    (sectionNumber = 63 ∨ sectionNumber = 64 ∨ sectionNumber = 67 ∨ sectionNumber = 83 ∨ sectionNumber = 84 ∨ sectionNumber = 86)

/-- Section 66. Captures strict 20% accrued value threshold. -/
def smallAccruedValueRefund (c : Context) (ceasedActiveMembership : Prop) (benefitValue maximumPensionableEarnings : Rat) : Prop :=
  c.sectionApplies "66" ∧
    (ceasedActiveMembership ∧ benefitValue * 5 < maximumPensionableEarnings)

/-- Section 66.1. Captures employment cessation and minimum nonresidency. -/
def nonresidentRefundGate (c : Context) (ceasedActiveMembership continuousEmploymentEnded outOfCanadaForAtLeastTwoYears : Prop) : Prop :=
  c.sectionApplies "66.1" ∧
    (ceasedActiveMembership ∧ continuousEmploymentEnded ∧ outOfCanadaForAtLeastTwoYears)

/-- Section 67. Captures ordinary withdrawal upon ceasing active membership. -/
def voluntaryContributionWithdrawalGate (c : Context) (ceasedActiveMembership verifiedException : Prop) : Prop :=
  c.sectionApplies "67" ∧
    (ceasedActiveMembership ∧ ¬ verifiedException)

/-- Section 67.1. Captures statutory compatibility requirement for refund provisions. -/
def statutoryRefundCompatibility (c : Context) (pensionPlanProvidesRefund contraryToAct : Prop) : Prop :=
  c.sectionApplies "67.1" ∧
    (pensionPlanProvidesRefund ∧ ¬ contraryToAct)

/-- Section 67.2. Captures plan class, authorization and application gates. -/
def phasedPensionAuthorizationGate (c : Context) (chapterXOr116Paragraph1 planProvides applied : Prop) : Prop :=
  c.sectionApplies "67.2" ∧
    (chapterXOr116Paragraph1 ∧ planProvides ∧ applied)

/-- Section 67.3. Captures annual pension cap. -/
def phasedPensionVerifiedCap (c : Context) (annualPension verifiedStatutoryMaximum : Rat) : Prop :=
  c.sectionApplies "67.3" ∧
    (annualPension ≤ verifiedStatutoryMaximum)

/-- Section 67.4. Identifies remuneration before or on the earlier of pension commencement or resumption and age 65. -/
def phasedPensionRemunerationPeriod (c : Context) (benefitStart pensionStartOrRestart age65Day paymentDay : Nat) : Prop :=
  c.sectionApplies "67.4" ∧
    (benefitStart ≤ paymentDay ∧ paymentDay ≤ min pensionStartOrRestart age65Day)

/-- Section 67.5. Identifies a qualifying plan type. -/
def nonDefinedContributionWithEquivalentTerms (c : Context) (definedContributionPlan hasEquivalentProvisions : Prop) : Prop :=
  c.sectionApplies "67.5" ∧
    (¬ definedContributionPlan ∧ hasEquivalentProvisions)

/-- Section 68. Captures normal retirement age as payment start. -/
def deferredPensionStartsAtNormalAge (c : Context) (retirementPension : Prop) (paymentAge normalAge : Nat) : Prop :=
  c.sectionApplies "68" ∧
    (retirementPension ∧ paymentAge = normalAge)

/-- Section 69. Captures minimum entitlement upon ceasing active membership. -/
def deferredPensionMinimum (c : Context) (ceasedActiveMembership : Prop) (normalPension deferredPension : Rat) : Prop :=
  c.sectionApplies "69" ∧
    (ceasedActiveMembership ∧ normalPension ≤ deferredPension)

/-- Section 69.1. Captures working-time agreement and age band. -/
def reducedWorkNearNormalAge (c : Context) (activeMember workReducedUnderAgreement : Prop) (normalAge memberAge : Nat) : Prop :=
  c.sectionApplies "69.1" ∧
    (activeMember ∧ workReducedUnderAgreement ∧ normalAge ≤ memberAge + 10)

/-- Section 70. Captures payment start below normal age. -/
def earlyRetirementPensionDefinition (c : Context) (retirementPension : Prop) (paymentAge normalAge : Nat) : Prop :=
  c.sectionApplies "70" ∧
    (retirementPension ∧ paymentAge < normalAge)

/-- Section 71. Captures 10-year proximity to normal retirement age. -/
def earlyPensionEmploymentEndGate (c : Context) (employmentEnded : Prop) (ageAtEnd normalAge : Nat) : Prop :=
  c.sectionApplies "71" ∧
    (employmentEnded ∧ ageAtEnd ≤ normalAge ∧ normalAge ≤ ageAtEnd + 10)

/-- Section 72. Captures discounted normal pension floor. -/
def earlyPensionValueFloor (c : Context) (earlyValue discountedNormalValue : Rat) : Prop :=
  c.sectionApplies "72" ∧
    (discountedNormalValue ≤ earlyValue)

/-- Section 73. Captures first day of month following attainment of 65 as latest normal age at month granularity. -/
def latestNormalRetirementMonth (c : Context) (monthTurns65 normalMonth : Nat) : Prop :=
  c.sectionApplies "73" ∧
    (normalMonth ≤ monthTurns65 + 1)

/-- Section 74. Captures ordinary entitlement gate. -/
def normalPensionEntitlementGate (c : Context) (activeMember previouslyReceivedDisqualifyingPension postponementRequired : Prop) : Prop :=
  c.sectionApplies "74" ∧
    (activeMember ∧ ¬ previouslyReceivedDisqualifyingPension ∧ ¬ postponementRequired)

/-- Section 75. Captures payment after normal retirement age. -/
def postponedPensionDefinition (c : Context) (retirementPension : Prop) (normalAge startsAtAge : Nat) : Prop :=
  c.sectionApplies "75" ∧
    (retirementPension ∧ normalAge < startsAtAge)

/-- Section 76. Captures mandatory postponement trigger. -/
def postponementContinuedEmployment (c : Context) (remainedWithSameEmployerAfterNormalAge : Prop) : Prop :=
  c.sectionApplies "76" ∧
    (remainedWithSameEmployerAfterNormalAge)

/-- Section 77. Captures application and offset limit during postponement. -/
def postponementOffsetPayment (c : Context) (applied duringPostponement : Prop) (amount lossToOffset : Rat) : Prop :=
  c.sectionApplies "77" ∧
    (applied ∧ duringPostponement ∧ amount ≤ lossToOffset)

/-- Section 78. Captures minimum additional pension value. -/
def postponementContributionBenefitFloor (c : Context) (contributionsPaidDuringPostponement : Prop) (additionalValue correspondingBenefitValue : Rat) : Prop :=
  c.sectionApplies "78" ∧
    (contributionsPaidDuringPostponement ∧ correspondingBenefitValue ≤ additionalValue)

/-- Section 79. Captures adjustment timing for postponed unpaid amount. -/
def unpaidPostponedPensionAdjustment (c : Context) (normalPensionPartPostponed : Prop) (postponementEnd adjustmentDate : Nat) : Prop :=
  c.sectionApplies "79" ∧
    (normalPensionPartPostponed ∧ adjustmentDate = postponementEnd)

/-- Section 80. Captures one termination event for postponement. -/
def postponementEndsOnEmploymentEnd (c : Context) (continuousEmploymentWithRetirementAgeEmployerEnded : Prop) : Prop :=
  c.sectionApplies "80" ∧
    (continuousEmploymentWithRetirementAgeEmployerEnded)

/-- Section 81. Captures routes for special pension value treatment. -/
def specialPensionReplacementContext (c : Context) (normalPensionPostponed permittedReplacementOfPayablePension : Prop) : Prop :=
  c.sectionApplies "81" ∧
    (normalPensionPostponed ∨ permittedReplacementOfPayablePension)

/-- Section 82. Captures employer and disability grounds for valuation rule. -/
def disabilityPensionContext (c : Context) (disabled employmentEndedBecauseDisabled employerPartyToPlan : Prop) : Prop :=
  c.sectionApplies "82" ∧
    (disabled ∧ employmentEndedBecauseDisabled ∧ employerPartyToPlan)

/-- Section 82.1. Captures plan-authorized interruption when disability ceases. -/
def paymentInterruptionGate (c : Context) (planPermitsInterruption noLongerDisabledUnderPlan : Prop) : Prop :=
  c.sectionApplies "82.1" ∧
    (planPermitsInterruption ∧ noLongerDisabledUnderPlan)

/-- Section 83. Captures excess contribution branch for additional pension. -/
def excessContributionPensionGate (c : Context) (definedContributionPlan : Prop) (memberContributionsWithInterest section60Limit : Rat) : Prop :=
  c.sectionApplies "83" ∧
    (¬ definedContributionPlan ∧ section60Limit < memberContributionsWithInterest)

/-- Section 84. Captures applicable actuarial assumptions for additional pension. -/
def additionalPensionAssumptions (c : Context) (usesContemporaneousSection61Assumptions : Prop) : Prop :=
  c.sectionApplies "84" ∧
    (usesContemporaneousSection61Assumptions)

/-- Section 85. Captures formal status at statutory reference day. -/
def formalSpouseCategoryOnReferenceDay (c : Context) (marriedOnReferenceDay civilUnionOnReferenceDay : Prop) : Prop :=
  c.sectionApplies "85" ∧
    (marriedOnReferenceDay ∨ civilUnionOnReferenceDay)

/-- Section 86. Captures death before payment condition. -/
def prePaymentDeathBenefitGate (c : Context) (memberDied coveredPensionOrBridgingBenefitAlreadyPaid : Prop) : Prop :=
  c.sectionApplies "86" ∧
    (memberDied ∧ ¬ coveredPensionOrBridgingBenefitAlreadyPaid)

/-- Section 87. Captures one route to survivor pension. -/
def receivingRetirementOrDisabilityPensionBranch (c : Context) (verifiedSpouse memberDied receivingRetirementDisabilityOrReplacementBeforeDeath : Prop) : Prop :=
  c.sectionApplies "87" ∧
    (verifiedSpouse ∧ memberDied ∧ receivingRetirementDisabilityOrReplacementBeforeDeath)

/-- Section 88. Captures death during postponement trigger. -/
def postponementSurvivorBenefitGate (c : Context) (spouse memberDiedDuringPostponement : Prop) : Prop :=
  c.sectionApplies "88" ∧
    (spouse ∧ memberDiedDuringPostponement)

/-- Section 88.1. Captures waiver by transmitting prescribed statement. -/
def spousalWaiverForm (c : Context) (eligibleSpouse transmittedPrescribedStatementToCommittee : Prop) : Prop :=
  c.sectionApplies "88.1" ∧
    (eligibleSpouse ∧ transmittedPrescribedStatementToCommittee)

/-- Section 89. Captures three formal marital trigger events. -/
def maritalEventTerminationBranch (c : Context) (spouseEntitlement separationFromBedAndBoard divorce marriageAnnulment : Prop) : Prop :=
  c.sectionApplies "89" ∧
    (spouseEntitlement ∧ (separationFromBedAndBoard ∨ divorce ∨ marriageAnnulment))

/-- Section 89.1. Captures termination trigger for previously established pension. -/
def postTerminationRecalculationTrigger (c : Context) (pensionEstablishedWithSection87SpouseRight spouseRightTerminatedUnder89 : Prop) : Prop :=
  c.sectionApplies "89.1" ∧
    (pensionEstablishedWithSection87SpouseRight ∧ spouseRightTerminatedUnder89)

end QuebecLaw.SupplementalPensions.Provisions001To115
