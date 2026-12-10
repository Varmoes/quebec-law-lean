namespace QuebecLaw.QuebecPensionPlan.Provisions289To360

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-9, s. 138. Statutory base monthly amount before adjustment. -/
def baseChildPensionCents : Nat :=
  5000

/-- R-9, s. 139. Ordinary application and authorization prerequisite. -/
def ordinaryBenefitAuthorization (compliantApplication authorizedPayment : Prop) : Prop :=
  compliantApplication ∧ authorizedPayment

/-- R-9, s. 139.1. Ordinary cancellation requires timely repayment. -/
def ordinaryCancellationGate (benefitsRepaid withinSixMonthsOfFirstPayment : Prop) : Prop :=
  benefitsRepaid ∧ withinSixMonthsOfFirstPayment

/-- R-9, s. 139.2. Automatic previous-month receipt rule. -/
def deemedPreviousMonthReceipt (firstWorkingDayOfMonth previousMonthLastDayNonworking : Prop) : Prop :=
  firstWorkingDayOfMonth ∧ previousMonthLastDayNonworking

/-- R-9, s. 140. Written decision notice includes review rights and time limit. -/
def ordinaryDecisionNotice (written decisionStated reviewRightAndLimitStated : Prop) : Prop :=
  written ∧ decisionStated ∧ reviewRightAndLimitStated

/-- R-9, s. 141. Discretion to approve interim benefit. -/
def interimBenefitAllowed (paymentApproved finalAmountUndetermined : Prop) : Prop :=
  paymentApproved ∧ finalAmountUndetermined

/-- R-9, s. 142. Additional payment when final benefit exceeds interim payments. -/
def benefitUnderpaymentTrueUp (finalTotal interimTotal : Nat) : Nat :=
  finalTotal - interimTotal

/-- R-9, s. 142.1. Alternate instalments or equivalent single payment under regulation. -/
def alternatePaymentScheduleAllowed (prescribedCase prescribedTerms : Prop) : Prop :=
  prescribedCase ∧ prescribedTerms

/-- R-9, s. 143. Ordinary arrears payment by end of payable month. -/
def ordinaryMonthlyPaymentWindow (payableMonth paymentMonth : Nat) (paidByLastDay : Prop) : Prop :=
  paymentMonth = payableMonth ∧ paidByLastDay

/-- R-9, s. 143.0.1. Unpaid benefit interest commencement in linear calendar months. -/
def interestStartMonth (payableMonth applicationMonth : Nat) : Nat :=
  max (payableMonth + 1) (applicationMonth + 5)

/-- R-9, s. 143.0.2. Beneficiary duty to report a material change. -/
def changeNoticeDuty (beneficiary changeCanAffectEntitlementOrAmount : Prop) : Prop :=
  beneficiary ∧ changeCanAffectEntitlementOrAmount

/-- R-9, s. 143.1. Representative's duty to supply benefit-use information upon request. -/
def representativeInformationDuty (paidForBeneficiary requestedUseInformation : Prop) : Prop :=
  paidForBeneficiary ∧ requestedUseInformation

/-- R-9, s. 143.2. Permits suspension during inquiry on qualification or benefit use. -/
def suspensionDuringInquiry (qualificationInquiry benefitUseInquiry : Prop) : Prop :=
  qualificationInquiry ∨ benefitUseInquiry

/-- R-9, s. 144. Five-year limitation period for monthly and death benefits. -/
def ordinaryPrescriptionPeriodYears : Nat :=
  5

/-- R-9, s. 145. Support-enforcement seizure exception. -/
def supportSeizureException (retirementOrDisabilityPension unpaidSupport procedureSatisfied : Prop) : Prop :=
  retirementOrDisabilityPension ∧ unpaidSupport ∧ procedureSatisfied

/-- R-9, s. 145.1. Prescribed costs withheld from pension seized for support. -/
def seizedPensionCostsWithheld (pensionPaid supportSeizureInThirdPartyHands : Prop) : Prop :=
  pensionPaid ∧ supportSeizureInThirdPartyHands

/-- R-9, s. 146. Specified payments excluded from succession and matrimonial property sources. -/
def survivorPaymentOutsideEstate (deathBenefit survivorPension orphanPension : Prop) : Prop :=
  deathBenefit ∨ survivorPension ∨ orphanPension

/-- R-9, s. 147. Repayment of unauthorized amounts with reasonable-notice exception. -/
def overpaymentRepaymentDuty (receivedWithoutEntitlement unnoticeableAdministrativeError : Prop) : Prop :=
  receivedWithoutEntitlement ∧ ¬ unnoticeableAdministrativeError

/-- R-9, s. 148. Ordinary three-year recovery bar subject to exceptions. -/
def ordinaryRecoveryBar (yearsPreviously : Nat) (statutoryException : Prop) : Prop :=
  3 < yearsPreviously ∧ ¬ statutoryException

/-- R-9, s. 149. Required repayment notice contents under section 149. -/
def formalNoticeContents (reasons debtAmount reviewRightAndLimit qualifiedTribunalContestRight : Prop) : Prop :=
  reasons ∧ debtAmount ∧ reviewRightAndLimit ∧ qualifiedTribunalContestRight

/-- R-9, s. 150. Prescribed or agreed repayment terms. -/
def ordinaryRepaymentTerms (prescribedTerms alternateTermsAgreed : Prop) : Prop :=
  prescribedTerms ∨ alternateTermsAgreed

/-- R-9, s. 151. Filing a valid certificate renders the decision executory. -/
def enforceableCertificateGate (unrecovered identifyingDetails debtAmount statutoryFinality certifiedFiledWithCourt : Prop) : Prop :=
  unrecovered ∧ identifyingDetails ∧ debtAmount ∧ statutoryFinality ∧ certifiedFiledWithCourt

/-- R-9, s. 152. Discretion to remit even an executory debt. -/
def remissionAllowed (agencyConsidersRecoveryInappropriate : Prop) : Prop :=
  agencyConsidersRecoveryInappropriate

/-- R-9, s. 156.1. Maximum advance filing of 12 months before pension payability. -/
def retirementApplicationAdvanceLimit (monthsBeforePayable : Nat) : Prop :=
  monthsBeforePayable ≤ 12

/-- R-9, s. 157.1. Latest of ordinary under-65 commencement months. -/
def ordinaryUnder65StartMonth (sixtiethBirthdayMonth monthAfterApplication designatedFirstMonth : Nat) : Nat :=
  max sixtiethBirthdayMonth (max monthAfterApplication designatedFirstMonth)

/-- R-9, s. 158. Retirement pension ceases at end of death month. -/
def retirementLastPayableMonth (deathMonth : Nat) : Nat :=
  deathMonth

/-- R-9, s. 158.3. Written request gates by relationship for the first two numbered branches. -/
def writtenPartitionRequest (marriedNotSeparatedOrCivilUnion writtenByEither eligibleDeFacto jointlyWritten : Prop) : Prop :=
  (marriedNotSeparatedOrCivilUnion ∧ writtenByEither) ∨ (eligibleDeFacto ∧ jointlyWritten)

/-- R-9, s. 158.4. Notice to the other spouse only where payment could fall. -/
def otherSpouseNoticeGate (otherSpousePaymentCouldDecrease : Prop) : Prop :=
  otherSpousePaymentCouldDecrease

/-- R-9, s. 158.5. Exact ratio using half the cohabitation months. -/
def partitionAmountRatio (allocation unpartitionedPension livedTogetherMonths combinedPeriodMonths : Nat) : Prop :=
  0 < combinedPeriodMonths ∧ 2 * combinedPeriodMonths * allocation = unpartitionedPension * livedTogetherMonths

/-- R-9, s. 158.6. Cohabitation months restricted to combined period and eligible months. -/
def cohabitationMonthCounts (withinCombinedBasePeriod countedCohabitation notDisallowedDeFactoMonth : Prop) : Prop :=
  withinCombinedBasePeriod ∧ countedCohabitation ∧ notDisallowedDeFactoMonth

/-- R-9, s. 158.7. Later of approval-following month and requested month. -/
def pensionPartitionStartMonth (monthAfterApproval designatedMonth : Nat) : Nat :=
  max monthAfterApproval designatedMonth

/-- R-9, s. 158.8. End-of-month cessation event classes. -/
def partitionCessationEvent (death qualifyingContributorNotice specifiedDocument separation12MonthNotice : Prop) : Prop :=
  death ∨ qualifyingContributorNotice ∨ specifiedDocument ∨ separation12MonthNotice

/-- R-9, s. 165. Ordinary fourth-month start and qualifying recurrent disability next-month start. -/
def disabilityWaitingMonths (sameCauseReturnWithinFiveYears : Bool) : Nat :=
  if sameCauseReturnWithinFiveYears then 1 else 4

/-- R-9, s. 166. Earliest last payable month where all cessation dates are supplied, in one-based linear months. -/
def disabilityTerminationMonth (age65Month indemnityPayableMonth cessationMonth deathMonth : Nat) : Nat :=
  min (min (age65Month - 1) (indemnityPayableMonth - 1)) (min cessationMonth deathMonth)

/-- R-9, s. 168. Funeral payer priority on timely application and proof. -/
def timelyFuneralPriority (paidExpenses applicationWithin60Days vouchersWithin60Days : Prop) : Prop :=
  paidExpenses ∧ applicationWithin60Days ∧ vouchersWithin60Days

/-- R-9, s. 169. Allows heir or liquidator to apply for the heirs. -/
def deathBenefitHeirsRepresentative (oneOfHeirs liquidator : Prop) : Prop :=
  oneOfHeirs ∨ liquidator

/-- R-9, s. 170. Survivor commencement with ordinary retroactivity cap, in one-based linear months. -/
def ordinarySurvivorStartMonth (deathMonth monthAfterReceipt : Nat) : Nat :=
  max (deathMonth + 1) (monthAfterReceipt - 12)

/-- R-9, s. 171. Ordinary last survivor benefit month is beneficiary death month. -/
def survivorLastPayableMonth (deathMonth : Nat) : Nat :=
  deathMonth

/-- R-9, s. 172. First potential month for a qualifying viable child born within 300 days of death. -/
def lateBornOrphanStartMonth (birthMonth : Nat) : Nat :=
  birthMonth + 1

/-- R-9, s. 172.1. Agency may use related application date when circumstances justify it. -/
def childBenefitAlternateFilingDate (justifyingCircumstances relatedDeathOrDisabilityApplication : Prop) : Prop :=
  justifyingCircumstances ∧ relatedDeathOrDisabilityApplication

/-- R-9, s. 173. Existing orphan entitlement bars duplicate orphan or disabled contributor child pension. -/
def orphanReceiptBlocksDuplicateBenefits (orphanPensionPayableUnderThisOrSimilarPlan : Prop) : Prop :=
  orphanPensionPayableUnderThisOrSimilarPlan

/-- R-9, s. 174. Ordinary age and death cutoffs, using one-based linear month numbers. -/
def childPensionOrdinaryLastMonth (eighteenthBirthdayMonth deathMonth : Nat) : Nat :=
  min (eighteenthBirthdayMonth - 1) deathMonth

/-- R-9, s. 175. Regulation-qualified supporting person receives child's pension. -/
def supportingPersonPayeePriority (maintainsBeneficiaryUnderRegulation : Prop) : Prop :=
  maintainsBeneficiaryUnderRegulation

/-- R-9, s. 176. Application by the child or a person acting on their behalf. -/
def childPensionApplicationAuthorized (byChild onChildBehalf : Prop) : Prop :=
  byChild ∨ onChildBehalf

/-- R-9, s. 176.1. Gate for retroactivity beyond 12 months after disappearance or absence. -/
def extendedSurvivorRetroactivityGate (contributorMissing timelyFollowingDeathDetermination dueDiligenceIfJudgment : Prop) : Prop :=
  contributorMissing ∧ timelyFollowingDeathDetermination ∧ dueDiligenceIfJudgment

/-- R-9, s. 177. With agreement, one plan pays the whole benefit. -/
def singlePlanEntireBenefit (coordinationAgreement : Prop) : Prop :=
  coordinationAgreement

/-- R-9, s. 177.1. Covered partition requests governed by similar-plan agreement. -/
def partitionsGovernedByAgreement (similarPlanAgreement qualifyingPartition : Prop) : Prop :=
  similarPlanAgreement ∧ qualifyingPartition

/-- R-9, s. 178. Interplan agreement must provide for necessary adjustments. -/
def agreementFinancialAdjustment (providesRequiredFinancialAdjustments : Prop) : Prop :=
  providesRequiredFinancialAdjustments

/-- R-9, s. 179. Exact Québec benefit proportion when no qualifying agreement exists. -/
def noAgreementBenefitProportion (share unscaledBenefit quebecEarnings totalEarnings : Nat) : Prop :=
  0 < totalEarnings ∧ share * totalEarnings = unscaledBenefit * quebecEarnings

/-- R-9, s. 180. Annual exact earnings attribution from combined base and second additional inputs. -/
def ordinaryYearEarningsAttribution (attributed unadjusted quebecContributionEarnings combinedContributionEarnings : Nat) : Prop :=
  0 < combinedContributionEarnings ∧ attributed * combinedContributionEarnings = unadjusted * quebecContributionEarnings

/-- R-9, s. 180.1. Attribution when qualifying partitions under both plans use allotted earnings. -/
def partitionYearEarningsAttribution (attributed unadjusted quebecAllotted similarPlanAllotted : Nat) : Prop :=
  0 < quebecAllotted + similarPlanAllotted ∧ attributed * (quebecAllotted + similarPlanAllotted) = unadjusted * quebecAllotted

/-- R-9, s. 180.2. Retraite Québec and CNESST agreement covers required information and documents. -/
def informationSharingAgreementDuty (requiredForEnumeratedStatutoryPurposes : Prop) : Prop :=
  requiredForEnumeratedStatutoryPurposes

/-- R-9, s. 180.3. Monthly aggregate of section 105.1-blocked pension amounts due to SAAQ. -/
def monthlyVehicleInsurerTransfer (blockedDisabilityAmounts : List Nat) : Nat :=
  blockedDisabilityAmounts.sum

end QuebecLaw.QuebecPensionPlan.Provisions289To360
