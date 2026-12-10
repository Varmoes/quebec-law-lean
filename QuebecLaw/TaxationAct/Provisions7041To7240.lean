import Std
import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.TaxationAct.Provisions7041To7240

private def ratMin (x y : Rat) : Rat := if x ≤ y then x else y

private def ratMax (x y : Rat) : Rat := if x ≤ y then y else x

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 1029.8.116.25. Determine amount and issue notice for qualifying period. -/
def paymentPeriodNoticeDuty (a : Applicability) (eligibleIndividual coveredPaymentPeriod deemedOverpayment : Prop) : Prop :=
  a.verified ∧ (eligibleIndividual ∧ coveredPaymentPeriod ∧ deemedOverpayment)

/-- Section 1029.8.116.26. At 800 dollars or higher, one-twelfth is paid within first five days of each month. -/
def monthlyHighTierPayment (a : Applicability) (determinedAmount installment : Rat) (paymentDay : Nat) (qualifyingIndividualAndMonth : Prop) : Prop :=
  a.verified ∧ (qualifyingIndividualAndMonth ∧ 800 ≤ determinedAmount ∧ 1 ≤ paymentDay ∧ paymentDay ≤ 5 ∧ installment = determinedAmount / 12)

/-- Section 1029.8.116.26.1. No entitlement in covered months after death or loss of Québec residence, or for confinement immediately before month. -/
def paymentBlockedAfterDeathOrDeparture (a : Applicability) (monthAfterDeath monthAfterCeasingQuebecResidence confinedImmediatelyBeforePaymentMonth : Prop) : Prop :=
  a.verified ∧ (monthAfterDeath ∨ monthAfterCeasingQuebecResidence ∨ confinedImmediatelyBeforePaymentMonth)

/-- Section 1029.8.116.26.2. Potential spouse payment on ordinary application route subject to fourth following year deadline. -/
def spouseSpecialPaymentPower (a : Applicability) (exclusionOfEligibleIndividual cohabitingSpouseAtBaseYearEnd timelyApplication spouseOtherwiseEligible spouseSubjectToExclusion : Prop) : Prop :=
  a.verified ∧ (exclusionOfEligibleIndividual ∧ cohabitingSpouseAtBaseYearEnd ∧ timelyApplication ∧ spouseOtherwiseEligible ∧ ¬ spouseSubjectToExclusion)

/-- Section 1029.8.116.26.3. Excluded amount loses deemed overpayment status unless paid under spouse exception. -/
def excludedPaymentLosesOverpaymentStatus (a : Applicability) (excludedUnder116_26_1 paidUnderSpouseException : Prop) : Prop :=
  a.verified ∧ (excludedUnder116_26_1 ∧ ¬ paidUnderSpouseException)

/-- Section 1029.8.116.27. Minister may redirect to eligible spouse in exceptional family-interest circumstances. -/
def exceptionalFamilyPaymentPower (a : Applicability) (exceptionalCircumstances ministerConvincedFamilyInterest cohabitingSpouseAtBaseYearEnd spouseEligibleForPeriod : Prop) : Prop :=
  a.verified ∧ (exceptionalCircumstances ∧ ministerConvincedFamilyInterest ∧ cohabitingSpouseAtBaseYearEnd ∧ spouseEligibleForPeriod)

/-- Section 1029.8.116.28. Discretionary suspension when requested eligibility evidence remains unavailable after the statutory deadline. -/
def eligibilityDocumentSuspensionPower (a : Applicability) (elapsedDays : Nat) (documentsRequired documentsStillMissing : Prop) : Prop :=
  a.verified ∧ (documentsRequired ∧ documentsStillMissing ∧ 45 ≤ elapsedDays)

/-- Section 1029.8.116.29. Payment not obligatory for determinations under two dollars. -/
def smallDeterminationNoPaymentDuty (a : Applicability) (determinedAmount : Rat) (eligibleIndividual : Prop) : Prop :=
  a.verified ∧ (eligibleIndividual ∧ determinedAmount < 2)

/-- Section 1029.8.116.29.1. Payment deadline after filing direct deposit document, subject to prescribed consent limits. -/
def restoredConsentDeadline (a : Applicability) (filingDay deadlineDay : Nat) (withheldDueToDirectDepositConsent statutoryDocumentFiled : Prop) : Prop :=
  a.verified ∧ (withheldDueToDirectDepositConsent ∧ statutoryDocumentFiled ∧ deadlineDay = filingDay + 45)

/-- Section 1029.8.116.30. Two mandatory lower bounds on refund-interest start date. -/
def refundInterestStartLowerBound (a : Applicability) (paymentMonthSixthDay applicationDay startDay : Nat) (eligibleRefundOrAllocation : Prop) : Prop :=
  a.verified ∧ (eligibleRefundOrAllocation ∧ paymentMonthSixthDay ≤ startDay ∧ applicationDay + 46 ≤ startDay)

/-- Section 1029.8.116.30.1. No interest on specified application for period starting July 1, 2019. -/
def july2019PeriodInterestException (a : Applicability) (refundOrAllocation aroseFrom116_18_1Application periodBeginningJuly1_2019 : Prop) : Prop :=
  a.verified ∧ (refundOrAllocation ∧ aroseFrom116_18_1Application ∧ periodBeginningJuly1_2019)

/-- Section 1029.8.116.31. Positive difference deemed tax payable on determination date. -/
def excessCreditDeemedTax (a : Applicability) (paid properPayment excess : Rat) (qualifyingDeemedOverpayment : Prop) : Prop :=
  a.verified ∧ (qualifyingDeemedOverpayment ∧ properPayment < paid ∧ excess = paid - properPayment)

/-- Section 1029.8.116.32. Ordinarily cohabiting spouse at base-year end shares solidary liability. -/
def spousalSolidaryExcessLiability (a : Applicability) (qualifyingExcessRefundOrAllocation ordinarilyCohabitingSpouseAtBaseYearEnd : Prop) : Prop :=
  a.verified ∧ (qualifyingExcessRefundOrAllocation ∧ ordinarilyCohabitingSpouseAtBaseYearEnd)

/-- Section 1029.8.116.33. Minister may assess spouse at any time for covered excess. -/
def spouseExcessAssessmentPower (a : Applicability) (cohabitingSpouse owesAmountUnder116_32 : Prop) : Prop :=
  a.verified ∧ (cohabitingSpouse ∧ owesAmountUnder116_32)

/-- Section 1029.8.116.34. Debt allocation capped at one-half of protected monthly amount. -/
def coveredDebtorAllocationCap (a : Applicability) (monthlyPayment allocated : Rat) (definedDebtor describedRecipient : Prop) : Prop :=
  a.verified ∧ (definedDebtor ∧ describedRecipient ∧ allocated ≤ monthlyPayment / 2)

/-- Section 1029.8.116.35. Accuracy disputes about covered Retraite Québec information follow linked review procedure. -/
def retirementInformationContestationRoute (a : Applicability) (disputeAccuracy linkedRetraiteQuebecInformation usedForDivision : Prop) : Prop :=
  a.verified ∧ (disputeAccuracy ∧ linkedRetraiteQuebecInformation ∧ usedForDivision)

/-- Section 1029.8.116.36. Determine positive net active-business income as one component. -/
def workIncomeBusinessComponent (a : Applicability) (activeBusinessIncome losses excess : Rat) : Prop :=
  a.verified ∧ (excess = ratMax 0 (activeBusinessIncome - losses))

/-- Section 1029.8.116.37. Exclude prior office/employment income composed solely of benefit values. -/
def formerEmploymentBenefitExcluded (a : Applicability) (incomeFromPreviousOfficeOrEmployment entirelyPriorEmploymentBenefitValue : Prop) : Prop :=
  a.verified ∧ (incomeFromPreviousOfficeOrEmployment ∧ entirelyPriorEmploymentBenefitValue)

/-- Section 1029.8.116.38. Pre-2026 formula conditional on Québec residence and required returns. -/
def historicalWorkCreditFormula (a : Applicability) (year : Nat) (componentA componentB componentC componentD amount : Rat) (residentAtApplicableYearEnd individualAndApplicableSpouseFiled : Prop) : Prop :=
  a.verified ∧ (year < 2026 ∧ residentAtApplicableYearEnd ∧ individualAndApplicableSpouseFiled ∧ amount = (componentA - componentB) + (componentC - componentD))

/-- Section 1029.8.116.39. Current-year work income deemed zero on confinement at relevant time and more than 183 total days. -/
def eligibleWorkIncomeZeroByConfinement (a : Applicability) (confinedDays : Nat) (confinedAtRelevantTime : Prop) : Prop :=
  a.verified ∧ (confinedAtRelevantTime ∧ 183 < confinedDays)

/-- Section 1029.8.116.40. Joint cap equals credit payable if only one spouse claimed. -/
def eligibleSpouseCreditCap (a : Applicability) (first second singleAmount : Rat) (mutuallyEligibleSpouses : Prop) : Prop :=
  a.verified ∧ (mutuallyEligibleSpouses ∧ first + second ≤ singleAmount)

/-- Section 1029.8.116.41. Age or parental/emancipated status prerequisite for historical credit. -/
def oneTimeCreditAgeGate (a : Applicability) (ageAtEndOf2021 : Nat) (emancipatedMinor minorResidesWithOwnChild : Prop) : Prop :=
  a.verified ∧ (18 ≤ ageAtEndOf2021 ∨ emancipatedMinor ∨ minorResidesWithOwnChild)

/-- Section 1029.8.116.42. 500 dollars less ten percent of income excess over 100,000 for qualifying 2021 taxpayer. -/
def oneTime2021CreditFormula (a : Applicability) (income amount : Rat) (eligibleIndividual residentOnDecember31_2021 filed2021Return : Prop) : Prop :=
  a.verified ∧ (eligibleIndividual ∧ residentOnDecember31_2021 ∧ filed2021Return ∧ amount = 500 - ratMax 0 (income - 100000) / 10)

/-- Section 1029.8.116.43. No interest on one-time 2021 credit refund or allocation. -/
def oneTime2021CreditInterestException (a : Applicability) (refundOrLiabilityAllocation arisingFrom116_42 : Prop) : Prop :=
  a.verified ∧ (refundOrLiabilityAllocation ∧ arisingFrom116_42)

/-- Section 1029.8.117. Residence, age and 2,500-dollar qualifying income gate. -/
def medicalSupplementIncomeAndAgeGate (a : Applicability) (ageByYearEnd : Nat) (qualifyingIncome : Rat) (nonTrust residentThroughoutRequiredPeriod : Prop) : Prop :=
  a.verified ∧ (nonTrust ∧ residentThroughoutRequiredPeriod ∧ 18 ≤ ageByYearEnd ∧ 2500 ≤ qualifyingIncome)

/-- Section 1029.8.118. Component A capped at 1,000 using verified expense factor and section 358.0.1 aggregate. -/
def medicalSupplementCapComponent (a : Applicability) (expenseComponent deductionBase componentA : Rat) : Prop :=
  a.verified ∧ (componentA = ratMin 1000 (expenseComponent + deductionBase / 4))

/-- Section 1029.8.119. Certification of qualifying performance and participation. -/
def certifiedAthleteEligibility (a : Applicability) (holdsMinisterialCertificate certifiesExcellenceEliteOrReleve certifiesParticipationInYear : Prop) : Prop :=
  a.verified ∧ (holdsMinisterialCertificate ∧ certifiesExcellenceEliteOrReleve ∧ certifiesParticipationInYear)

/-- Section 1029.8.120. Residence and return attachment gates for athlete credit. -/
def athleteCreditFilingPrerequisites (a : Applicability) (eligibleAthlete residentQuebecDecember31 enclosedCertificateWithFiscalReturn : Prop) : Prop :=
  a.verified ∧ (eligibleAthlete ∧ residentQuebecDecember31 ∧ enclosedCertificateWithFiscalReturn)

/-- Section 1029.8.121. Specified tax exemption prevents deemed payment. -/
def athleteCreditBlockedByExemption (a : Applicability) (eligibleAthlete exemptFromTaxUnderSpecifiedProvisions : Prop) : Prop :=
  a.verified ∧ (eligibleAthlete ∧ exemptFromTaxUnderSpecifiedProvisions)

/-- Section 1029.8.126. Contribution date, subscriber, retention and prior-year age gates. -/
def eligibleContributionPrerequisites (a : Applicability) (beneficiaryAgeAtPriorYearEnd : Nat) (madeInYearByOrForSubscriber forBeneficiary withdrawnBeforeIncentivePaid : Prop) : Prop :=
  a.verified ∧ (madeInYearByOrForSubscriber ∧ forBeneficiary ∧ ¬ withdrawnBeforeIncentivePaid ∧ beneficiaryAgeAtPriorYearEnd < 17)

/-- Section 1029.8.127. Prior-year family income aggregate for one qualifying recipient. -/
def singleRecipientFamilyIncome (a : Applicability) (recipientPriorIncome spousePriorIncome familyIncome : Rat) (oneQualifyingRecipientForFirstFollowingMonth : Prop) : Prop :=
  a.verified ∧ (oneQualifyingRecipientForFirstFollowingMonth ∧ familyIncome = recipientPriorIncome + spousePriorIncome)

/-- Section 1029.8.128. Ten percent eligible contribution limit on first incentive component. -/
def educationIncentiveContributionComponent (a : Applicability) (contribution component : Rat) (trustAndBeneficiaryResidentQuebecAtYearEnd statutoryEligibility : Prop) : Prop :=
  a.verified ∧ (trustAndBeneficiaryResidentQuebecAtYearEnd ∧ statutoryEligibility ∧ component ≤ contribution / 10)

/-- Section 1029.8.129. Residence, establishment and applicable-law prerequisites for deemed Québec residence. -/
def deemedQuebecTrustResidencePrerequisites (a : Applicability) (trustResidentElsewhereInCanadaAtYearEnd trusteeQuebecEstablishment agreementSubjectToQuebecLaw : Prop) : Prop :=
  a.verified ∧ (trustResidentElsewhereInCanadaAtYearEnd ∧ trusteeQuebecEstablishment ∧ agreementSubjectToQuebecLaw)

/-- Section 1029.8.130. Unused room equals 250 dollars per qualifying year less verified statutory prior amounts. -/
def unusedEducationGrantRoom (a : Applicability) (qualifiedYears previousGrantAggregate room : Rat) : Prop :=
  a.verified ∧ (room = 250 * qualifiedYears - previousGrantAggregate)

/-- Section 1029.8.131. Overall 3,600-dollar cap after prior amounts net of statutory adjustments. -/
def educationIncentiveLifetimeCap (a : Applicability) (netPriorAggregate payment : Rat) : Prop :=
  a.verified ∧ (payment ≤ 3600 - netPriorAggregate)

/-- Section 1029.8.132. Aggregate across eligible trusts limited to hypothetical combined single-trust claim. -/
def multiTrustEducationIncentiveCap (a : Applicability) (aggregate singleTrustHypotheticalMaximum : Rat) (sameBeneficiary sameTaxationYear : Prop) : Prop :=
  a.verified ∧ (sameBeneficiary ∧ sameTaxationYear ∧ aggregate ≤ singleTrustHypotheticalMaximum)

/-- Section 1029.8.133. Trigger proportional or other allocation procedures for excessive timely applications. -/
def overCapMultipleTimelyApplications (a : Applicability) (aggregate maximum : Rat) (multipleTrusts timelyAgreementCompliantApplications sameBeneficiary : Prop) : Prop :=
  a.verified ∧ (multipleTrusts ∧ timelyAgreementCompliantApplications ∧ sameBeneficiary ∧ maximum < aggregate)

/-- Section 1029.8.134. Alternate application deadline and multi-plan conditions. -/
def alternateDeadlineMultiplePlansGate (a : Applicability) (beneficiaryUnderMultipleRegisteredPlans applicationCompliesWithAgreement timelyUnder128SecondParagraphAii : Prop) : Prop :=
  a.verified ∧ (beneficiaryUnderMultipleRegisteredPlans ∧ applicationCompliesWithAgreement ∧ timelyUnder128SecondParagraphAii)

/-- Section 1029.8.135. Recognized replacement attributes current-year contribution to new beneficiary. -/
def replacementBeneficiarySameYearContributions (a : Applicability) (sameYearSubscriberContribution forFormerBeneficiary recognizedReplacement : Prop) : Prop :=
  a.verified ∧ (sameYearSubscriberContribution ∧ forFormerBeneficiary ∧ recognizedReplacement)

/-- Section 1029.8.136. Current-year contributions before authorized transfer deemed made to transferee plan where applicable. -/
def authorizedPlanTransferContributionGate (a : Applicability) (authorizedRegisteredPlanTransfer contributionMadeEarlierInSameYear applicableBeneficiaryTransferConditions : Prop) : Prop :=
  a.verified ∧ (authorizedRegisteredPlanTransfer ∧ contributionMadeEarlierInSameYear ∧ applicableBeneficiaryTransferConditions)

/-- Section 1029.8.136.1. 2011 authorized all-property transfer route prerequisites. -/
def historicalEducationTransferConditions (a : Applicability) (transferYear : Nat) (quebecResidentTransferorTrust transfersAllProperty authorizedTransfer betweenRegisteredPlans : Prop) : Prop :=
  a.verified ∧ (transferYear = 2011 ∧ quebecResidentTransferorTrust ∧ transfersAllProperty ∧ authorizedTransfer ∧ betweenRegisteredPlans)

/-- Section 1029.8.137. Simultaneous debit and credit of statutory amount between incentive accounts. -/
def authorizedTransferIncentivePosting (a : Applicability) (statutoryAmount debited credited : Rat) (authorizedTransfer : Prop) : Prop :=
  a.verified ∧ (authorizedTransfer ∧ debited = statutoryAmount ∧ credited = statutoryAmount)

/-- Section 1029.8.137.1. Requirement of no mandated proportional assistance transfer on partial property transfers. -/
def provincialPlanAssistanceTransferCondition (a : Applicability) (designatedProvincialProgram requiresProportionalTransferOfAssistanceOnPartialPropertyTransfer : Prop) : Prop :=
  a.verified ∧ (designatedProvincialProgram ∧ ¬ requiresProportionalTransferOfAssistanceOnPartialPropertyTransfer)

/-- Section 1029.8.138. Scope gate excluding protected accounts from partial transfer rules. -/
def partialTransferExcludedAccountGate (a : Applicability) (partialRegisteredPlanTransfer fromCLBAccount fromCompliantDesignatedProgramAccount : Prop) : Prop :=
  a.verified ∧ (partialRegisteredPlanTransfer ∧ ¬ fromCLBAccount ∧ ¬ fromCompliantDesignatedProgramAccount)

/-- Section 1029.8.139. Current-year contributions withdrawn first and in contribution order. -/
def sameYearWithdrawalPriority (a : Applicability) (firstContributionDay secondContributionDay : Nat) (bothMadeInWithdrawalTaxYear : Prop) : Prop :=
  a.verified ∧ (bothMadeInWithdrawalTaxYear ∧ firstContributionDay < secondContributionDay)

/-- Section 1029.8.140. Written trustee agreement and specified information and record undertakings. -/
def educationTrusteeAgreementElements (a : Applicability) (writtenAgreement ministerAndTrustee trusteeUndertakesProvideInformation trusteeUndertakesKeepRecordsAndAccount : Prop) : Prop :=
  a.verified ∧ (writtenAgreement ∧ ministerAndTrustee ∧ trusteeUndertakesProvideInformation ∧ trusteeUndertakesKeepRecordsAndAccount)

/-- Section 1029.8.141. Promoter contract includes information sharing and protected account fee restriction. -/
def educationPromoterAgreementTerms (a : Applicability) (writtenAgreement ministerAndPromoter promoterProvidesTrusteeBeneficiaryInformation promoterAgreesNotToChargeFeesOnIncentiveBalance : Prop) : Prop :=
  a.verified ∧ (writtenAgreement ∧ ministerAndPromoter ∧ promoterProvidesTrusteeBeneficiaryInformation ∧ promoterAgreesNotToChargeFeesOnIncentiveBalance)

/-- Section 1029.8.142. Lesser-of payment attribution using statutory components and remaining 3,600-dollar room. -/
def educationAssistanceIncentivePortion (a : Applicability) (componentA componentB componentC previouslyAttributed amount : Rat) (trustReceivedIncentive : Prop) : Prop :=
  a.verified ∧ (trustReceivedIncentive ∧ componentC ≠ 0 ∧ amount = ratMin (componentA * componentB / componentC) (3600 - previouslyAttributed))

/-- Section 1029.8.143. Debit attributable incentive amount at assistance payment time. -/
def assistancePaymentIncentiveAccountDebit (a : Applicability) (attributed debit : Rat) (paymentMadeToPlanBeneficiary incentiveAttributionApplies : Prop) : Prop :=
  a.verified ∧ (paymentMadeToPlanBeneficiary ∧ incentiveAttributionApplies ∧ debit = attributed)

/-- Section 1029.8.144. Debit plan account by amount of covered tax when paid. -/
def planTaxIncentiveDebit (a : Applicability) (taxPayment debit : Rat) (taxPaidUnderPartIII_15_1ForPlan : Prop) : Prop :=
  a.verified ∧ (taxPaidUnderPartIII_15_1ForPlan ∧ debit = taxPayment)

/-- Section 1029.8.144.1. Claim assignment route with transfer of all plan property and prior-year amount. -/
def educationIncentiveClaimAssignmentPrerequisites (a : Applicability) (authorizedAllPropertyTransfer twoRegisteredPlans claimedAmountForPriorTaxationYear : Prop) : Prop :=
  a.verified ∧ (authorizedAllPropertyTransfer ∧ twoRegisteredPlans ∧ claimedAmountForPriorTaxationYear)

/-- Section 1029.8.145. Use fiscal-return rules with required modifications unless division provides otherwise. -/
def educationApplicationFiscalReturnTreatment (a : Applicability) (applicationUnder128SecondParagraph divisionProvidesOtherwise : Prop) : Prop :=
  a.verified ∧ (applicationUnder128SecondParagraph ∧ ¬ divisionProvidesOtherwise)

/-- Section 1029.8.153. Agreement dates are strictly after October 7, 2013 and before November 1, 2014. -/
def earlyEcoRenovationAgreementDates (a : Applicability) (date : Nat) (qualifiedContractor recognizedWorkForEligibleDwelling : Prop) : Prop :=
  a.verified ∧ (qualifiedContractor ∧ recognizedWorkForEligibleDwelling ∧ 20131007 < date ∧ date < 20141101)

/-- Section 1029.8.154. Small-supplier merchant deemed to hold sales-tax registration number for linked expenditures. -/
def earlyEcoMerchantRegistrationDeemed (a : Applicability) (merchant notRegisteredBecauseSmallSupplier : Prop) : Prop :=
  a.verified ∧ (merchant ∧ notRegisteredBecauseSmallSupplier)

/-- Section 1029.8.155. Permanent installation gate for manufactured or mobile dwelling. -/
def earlyEcoManufacturedDwellingInstallation (a : Applicability) (manufacturedOrMobileHome permanentFoundation compliantWaterAndWasteConnections permanentElectricalConnection : Prop) : Prop :=
  a.verified ∧ (manufacturedOrMobileHome ∧ permanentFoundation ∧ compliantWaterAndWasteConnections ∧ permanentElectricalConnection)

/-- Section 1029.8.156. Reduce qualified expenditure by separately deductible amount. -/
def earlyEcoDeductibleExpenseReduction (a : Applicability) (gross countedBusinessDeduction reduced : Rat) (expenseDeductibleFromBusinessOrPropertyIncome : Prop) : Prop :=
  a.verified ∧ (expenseDeductibleFromBusinessOrPropertyIncome ∧ reduced = gross - countedBusinessDeduction)

/-- Section 1029.8.157. 2013 eligible expense formula with 10,000-dollar cap and 2,500-dollar floor. -/
def earlyEcoCredit2013 (a : Applicability) (expenditure amount : Rat) (eligibleNonTrustResidentQuebecDecember31_2013 prescribedReturnAttachment : Prop) : Prop :=
  a.verified ∧ (eligibleNonTrustResidentQuebecDecember31_2013 ∧ prescribedReturnAttachment ∧ amount = ratMin 10000 (ratMax 0 (expenditure - 2500) / 5))

/-- Section 1029.8.158. Simultaneous joint-owner cap based on sole owner amount. -/
def earlyEcoSimultaneousJointOwnerCap (a : Applicability) (jointAmount soleClaimAmount : Rat) (jointOwners acquiredOwnershipSimultaneously : Prop) : Prop :=
  a.verified ∧ (jointOwners ∧ acquiredOwnershipSimultaneously ∧ jointAmount ≤ soleClaimAmount)

/-- Section 1029.8.159. Construction date, ownership, location and main residence prerequisites. -/
def homeRenovation2014DwellingGate (a : Applicability) (locatedQuebec completedBefore2014 ownedWhenCostsIncurred principalResidenceAtTime excludedHome : Prop) : Prop :=
  a.verified ∧ (locatedQuebec ∧ completedBefore2014 ∧ ownedWhenCostsIncurred ∧ principalResidenceAtTime ∧ ¬ excludedHome)

/-- Section 1029.8.160. Deemed sales-tax registration number for specified home renovation expense routes. -/
def homeRenovationMerchantRegistrationDeemed (a : Applicability) (merchant notRegisteredBecauseSmallSupplier : Prop) : Prop :=
  a.verified ∧ (merchant ∧ notRegisteredBecauseSmallSupplier)

/-- Section 1029.8.161. Permanent installation requirements for manufactured or mobile homes. -/
def homeRenovationManufacturedDwellingInstallation (a : Applicability) (manufacturedOrMobileHome permanentFoundation compliantWaterAndWasteConnections permanentElectricalConnection : Prop) : Prop :=
  a.verified ∧ (manufacturedOrMobileHome ∧ permanentFoundation ∧ compliantWaterAndWasteConnections ∧ permanentElectricalConnection)

/-- Section 1029.8.162. Maintenance-only work excluded for agreement before November 1, 2014. -/
def preNovember2014MaintenanceExcluded (a : Applicability) (agreementBeforeNovember2014 exclusivelyMaintenanceOrOngoingRepair : Prop) : Prop :=
  a.verified ∧ (agreementBeforeNovember2014 ∧ exclusivelyMaintenanceOrOngoingRepair)

/-- Section 1029.8.163. Payment to acquire property previously used under lease excluded. -/
def priorLeaseAcquisitionExcluded (a : Applicability) (amountPaidUnderHomeRenovationAgreement acquiresPropertyPreviouslyUsedUnderLease : Prop) : Prop :=
  a.verified ∧ (amountPaidUnderHomeRenovationAgreement ∧ acquiresPropertyPreviouslyUsedUnderLease)

/-- Section 1029.8.164. 20 percent of excess over 3,000 capped at 2,500 under verified eligibility. -/
def homeRenovationCredit2014 (a : Applicability) (expenditure amount : Rat) (eligibleNonTrustResidentQuebecDecember31_2014 prescribedReturnAttachment : Prop) : Prop :=
  a.verified ∧ (eligibleNonTrustResidentQuebecDecember31_2014 ∧ prescribedReturnAttachment ∧ amount = ratMin 2500 (ratMax 0 (expenditure - 3000) / 5))

/-- Section 1029.8.165. Independent unit deemed separate home on prescribed election in statutory ownership period. -/
def intergenerationalHome2014Election (a : Applicability) (ownsThroughoutCoveredPeriod principalResidenceThroughoutPeriod independentUnitBuiltInHome prescribedElection : Prop) : Prop :=
  a.verified ∧ (ownsThroughoutCoveredPeriod ∧ principalResidenceThroughoutPeriod ∧ independentUnitBuiltInHome ∧ prescribedElection)

/-- Section 1029.8.166. Combined claims capped at sole claim for simultaneous acquisition. -/
def homeRenovationJointOwnerCap (a : Applicability) (aggregate soleClaim : Rat) (eligibleJointOwners acquiredSimultaneously : Prop) : Prop :=
  a.verified ∧ (eligibleJointOwners ∧ acquiredSimultaneously ∧ aggregate ≤ soleClaim)

/-- Section 1029.8.167. Later eligible agreement window is after March 17, 2016 and before April 1, 2019. -/
def laterEcoRenovationAgreementDates (a : Applicability) (date : Nat) (qualifiedContractor recognizedWorkForEligibleDwelling : Prop) : Prop :=
  a.verified ∧ (qualifiedContractor ∧ recognizedWorkForEligibleDwelling ∧ 20160317 < date ∧ date < 20190401)

/-- Section 1029.8.168. Merchant not registered because small supplier deemed to hold registration number. -/
def laterEcoMerchantRegistrationDeemed (a : Applicability) (merchant notRegisteredBecauseSmallSupplier : Prop) : Prop :=
  a.verified ∧ (merchant ∧ notRegisteredBecauseSmallSupplier)

/-- Section 1029.8.169. Permanent installation tests for dwelling under later renovation credit. -/
def laterEcoManufacturedDwellingInstallation (a : Applicability) (manufacturedOrMobileHome permanentFoundation compliantWaterAndWasteConnections permanentElectricalConnection : Prop) : Prop :=
  a.verified ∧ (manufacturedOrMobileHome ∧ permanentFoundation ∧ compliantWaterAndWasteConnections ∧ permanentElectricalConnection)

/-- Section 1029.8.170. Financing cost is excluded from qualified expenditure. -/
def laterEcoWorkFinancingExcluded (a : Applicability) (fundsUsedToFinanceRecognizedEcoRenovationCost : Prop) : Prop :=
  a.verified ∧ (fundsUsedToFinanceRecognizedEcoRenovationCost)

/-- Section 1029.8.171. 2016 resident’s 20 percent over 2,500 up to 10,000. -/
def laterEcoCredit2016 (a : Applicability) (expenditure amount : Rat) (eligibleNonTrustResidentQuebecDecember31_2016 prescribedReturnAttachment : Prop) : Prop :=
  a.verified ∧ (eligibleNonTrustResidentQuebecDecember31_2016 ∧ prescribedReturnAttachment ∧ amount = ratMin 10000 (ratMax 0 (expenditure - 2500) / 5))

/-- Section 1029.8.172. Later eco-credit election counts independent unit as a separate dwelling during the statutory period. -/
def laterIntergenerationalDwellingElection (a : Applicability) (ownsThroughoutPeriodBetween2016And2019 principalResidenceThroughout independentDwelling prescribedElection : Prop) : Prop :=
  a.verified ∧ (ownsThroughoutPeriodBetween2016And2019 ∧ principalResidenceThroughout ∧ independentDwelling ∧ prescribedElection)

/-- Section 1029.8.173. Limit simultaneous joint owners to combined sole-owner amount. -/
def laterEcoJointOwnerCap (a : Applicability) (aggregate soleClaim : Rat) (eligibleJointOwners acquiredSimultaneously : Prop) : Prop :=
  a.verified ∧ (eligibleJointOwners ∧ acquiredSimultaneously ∧ aggregate ≤ soleClaim)

/-- Section 1029.8.174. Qualifying construction date, ownership, Quebec situs and isolated dwelling requirements. -/
def septicDwellingGate (a : Applicability) (locatedInQuebec finishedBefore2017 ownedWhenExpensesIncurred coveredIsolatedDwelling excludedDwelling : Prop) : Prop :=
  a.verified ∧ (locatedInQuebec ∧ finishedBefore2017 ∧ ownedWhenExpensesIncurred ∧ coveredIsolatedDwelling ∧ ¬ excludedDwelling)

/-- Section 1029.8.175. Deemed sales-tax registration number for septic repair expenses. -/
def septicRepairMerchantRegistrationDeemed (a : Applicability) (merchant notRegisteredBecauseSmallSupplier : Prop) : Prop :=
  a.verified ∧ (merchant ∧ notRegisteredBecauseSmallSupplier)

/-- Section 1029.8.176. Financing cost excluded from qualified septic repair expenditure. -/
def septicRepairFinancingExcluded (a : Applicability) (fundsUsedToFinanceRecognizedSepticWork : Prop) : Prop :=
  a.verified ∧ (fundsUsedToFinanceRecognizedSepticWork)

/-- Section 1029.8.177. 2017 qualifying expense formula with 5,500-dollar cap and 2,500-dollar base. -/
def septicRepair2017Credit (a : Applicability) (expenditure amount : Rat) (eligibleNonTrustResidentQuebecDecember31_2017 prescribedReturnAttachment : Prop) : Prop :=
  a.verified ∧ (eligibleNonTrustResidentQuebecDecember31_2017 ∧ prescribedReturnAttachment ∧ amount = ratMin 5500 (ratMax 0 (expenditure - 2500) / 5))

/-- Section 1029.8.178. Simultaneous joint owners combined cap. -/
def septicRepairJointOwnerCap (a : Applicability) (aggregate soleClaim : Rat) (eligibleJointOwners acquiredSimultaneously : Prop) : Prop :=
  a.verified ∧ (eligibleJointOwners ∧ acquiredSimultaneously ∧ aggregate ≤ soleClaim)

/-- Section 1029.8.179. Covered flood, Québec situs and dual ownership moments. -/
def floodRestorationDwellingGate (a : Applicability) (locatedInQuebec excludedDwelling damagedByCovered2017Flood ownedAtDisaster ownedAtExpenditure : Prop) : Prop :=
  a.verified ∧ (locatedInQuebec ∧ ¬ excludedDwelling ∧ damagedByCovered2017Flood ∧ ownedAtDisaster ∧ ownedAtExpenditure)

/-- Section 1029.8.180. Small supplier deemed registered for site-restoration expenditure. -/
def restorationMerchantRegistrationDeemed (a : Applicability) (merchant notRegisteredBecauseSmallSupplier : Prop) : Prop :=
  a.verified ∧ (merchant ∧ notRegisteredBecauseSmallSupplier)

/-- Section 1029.8.181. Exclude financing costs for expert services or recognized work. -/
def restorationCostFinancingExcluded (a : Applicability) (financesDamageAssessmentExpert financesRecognizedWork : Prop) : Prop :=
  a.verified ∧ (financesDamageAssessmentExpert ∨ financesRecognizedWork)

/-- Section 1029.8.182. Historical residency and filing gates for flood restoration deemed payment. -/
def restoration2017FilingGate (a : Applicability) (eligibleNonTrustResidentQuebecDecember31_2017 prescribedFormWithFiscalReturn : Prop) : Prop :=
  a.verified ∧ (eligibleNonTrustResidentQuebecDecember31_2017 ∧ prescribedFormWithFiscalReturn)

/-- Section 1029.8.183. Aggregate flood restoration claims capped at deemed sole claim for dwelling. -/
def restorationJointOwnerCap (a : Applicability) (aggregate soleClaim : Rat) (eligibleJointOwners sameEligibleDwelling : Prop) : Prop :=
  a.verified ∧ (eligibleJointOwners ∧ sameEligibleDwelling ∧ aggregate ≤ soleClaim)

/-- Section 1029.8.184. Advance application in prescribed form due on or before December 1 of that year. -/
def restorationAdvanceApplicationTime (a : Applicability) (filingDay decemberFirst : Nat) (prescribedApplication : Prop) : Prop :=
  a.verified ∧ (prescribedApplication ∧ filingDay ≤ decemberFirst)

/-- Section 1029.8.185. Minister may request additional material necessary to evaluate advance application. -/
def restorationAdvanceAdditionalInformationPower (a : Applicability) (advanceApplication ministerConsidersAdditionalInformationNecessary : Prop) : Prop :=
  a.verified ∧ (advanceApplication ∧ ministerConsidersAdditionalInformationNecessary)

/-- Section 1029.8.186. No obligation to grant advance where prior payment recipient’s 2017 return is unfiled. -/
def advance2018PriorReturnException (a : Applicability) (advanceApplication2018 applicantOrSpouseReceived2017Advance relevantReturnStillUnfiledWhenProcessed : Prop) : Prop :=
  a.verified ∧ (advanceApplication2018 ∧ applicantOrSpouseReceived2017Advance ∧ relevantReturnStillUnfiledWhenProcessed)

/-- Section 1029.8.187. Minister may suspend, reduce or cease advance where evidence warrants. -/
def alterRestorationAdvancePower (a : Applicability) (secondaryResidenceRestorationAdvance documentsOrInformationWarrantChange : Prop) : Prop :=
  a.verified ∧ (secondaryResidenceRestorationAdvance ∧ documentsOrInformationWarrantChange)

/-- Section 1029.9. Permit holder follows name on taxi driver’s permit. -/
def taxiDriverHolderDefinition (a : Applicability) (driverPermit issuedInPersonsName : Prop) : Prop :=
  a.verified ∧ (driverPermit ∧ issuedInPersonsName)

/-- Section 1029.9.1. Historical 2019–2021 period and personal filing and residence prerequisites. -/
def taxiCreditYearsGate (a : Applicability) (year : Nat) (quebecResidentDecember31 coveredTaxpayer requiredFilingOrWouldFileIfTaxPayable : Prop) : Prop :=
  a.verified ∧ (2019 ≤ year ∧ year ≤ 2021 ∧ quebecResidentDecember31 ∧ coveredTaxpayer ∧ requiredFilingOrWouldFileIfTaxPayable)

/-- Section 1029.9.2. Owner’s permit, fiscal timing, fuel costs and return attachment gates. -/
def taxiOwnerPermitCreditPrerequisites (a : Applicability) (yearWithinStatutoryWindow inForcePermitsAtSpecifiedDate assumedAllOrAlmostAllFuelCost prescribedFormEnclosed : Prop) : Prop :=
  a.verified ∧ (yearWithinStatutoryWindow ∧ inForcePermitsAtSpecifiedDate ∧ assumedAllOrAlmostAllFuelCost ∧ prescribedFormEnclosed)

/-- Section 1029.9.2.1. Partnership routes require in-force permits and fuel cost responsibility. -/
def taxiPartnershipCreditPrerequisites (a : Applicability) (periodWithinStatutoryWindow partnershipHoldsInForcePermits partnershipAssumesAllOrAlmostAllFuelCost : Prop) : Prop :=
  a.verified ∧ (periodWithinStatutoryWindow ∧ partnershipHoldsInForcePermits ∧ partnershipAssumesAllOrAlmostAllFuelCost)

/-- Section 1029.9.2.2. Nonresident individual at year end barred from partnership-based deemed credit. -/
def taxiPartnershipCreditNonResidentExclusion (a : Applicability) (individual individualNonResidentQuebecAtTaxationYearEnd : Prop) : Prop :=
  a.verified ∧ (individual ∧ individualNonResidentQuebecAtTaxationYearEnd)

/-- Section 1029.9.3. Two percent of verified employment, business and leasing amounts. -/
def taxiTaxpayerTwoPercentFormula (a : Applicability) (employmentIncome eligibleTaxiBusinessRevenue eligibleLeasingRevenue amount : Rat) : Prop :=
  a.verified ∧ (amount = (employmentIncome + eligibleTaxiBusinessRevenue + eligibleLeasingRevenue) / 50)

/-- Section 1029.9.3.1. Two percent of qualifying revenue categories for partnership. -/
def taxiPartnershipTwoPercentFormula (a : Applicability) (eligibleTaxiBusinessRevenue eligibleLeasingRevenue amount : Rat) : Prop :=
  a.verified ∧ (amount = (eligibleTaxiBusinessRevenue + eligibleLeasingRevenue) / 50)

/-- Section 1029.9.3.2. Interposed partnerships trigger statutory member and fiscal-period deeming. -/
def interposedPartnershipCreditGate (a : Applicability) (givenPartnershipFiscalPeriod oneOrMoreInterposedPartnerships : Prop) : Prop :=
  a.verified ∧ (givenPartnershipFiscalPeriod ∧ oneOrMoreInterposedPartnerships)

/-- Section 1029.9.3.3. Interposition rule unavailable on Minister’s purpose finding. -/
def interposedPartnershipAvoidanceExclusion (a : Applicability) (ministerFindsInterpositionHadPurposeOfIncreasingDeemedPayment : Prop) : Prop :=
  a.verified ∧ (ministerFindsInterpositionHadPurposeOfIncreasingDeemedPayment)

/-- Section 1029.9.4. Deemed payment does not constitute government assistance or inducement. -/
def taxiCreditDeemedNotGovernmentAssistance (a : Applicability) (taxPaymentDeemedUnder1029_9_1To2_1 : Prop) : Prop :=
  a.verified ∧ (taxPaymentDeemedUnder1029_9_1To2_1)

/-- Section 1031.1. Trust installment election gate for tax caused by deemed-disposition date. -/
def trustDeferredDispositionTaxElection (a : Applicability) (trustDeemedDispositionDayUnder653 excessTaxBecauseOfDisposition timelyPrescribedElection acceptableSecurity : Prop) : Prop :=
  a.verified ∧ (trustDeemedDispositionDayUnder653 ∧ excessTaxBecauseOfDisposition ∧ timelyPrescribedElection ∧ acceptableSecurity)

/-- Section 1032. Legal representative may elect up to ten equal consecutive annual installments. -/
def representativeInstallmentNumberLimit (a : Applicability) (installments : Nat) (qualifyingLegalRepresentative coveredExcessTax timelyPrescribedElection acceptableSecurity : Prop) : Prop :=
  a.verified ∧ (qualifyingLegalRepresentative ∧ coveredExcessTax ∧ timelyPrescribedElection ∧ acceptableSecurity ∧ 0 < installments ∧ installments ≤ 10)

/-- Section 1033. Legacy death-year inclusion is treated as covered for section 1032. -/
def legacyDeathYearInclusionTreatedFor1032 (a : Applicability) (includedUnderI4Section46c deathYear : Prop) : Prop :=
  a.verified ∧ (includedUnderI4Section46c ∧ deathYear)

/-- Section 1033.1. Adequate deposit-insurer security and covered excess require suspension for statutory period. -/
def memberInstitutionTaxSuspensionGate (a : Applicability) (memberInstitution adequateSecurityForDepositInsuranceCorporation coveredExcessTax : Prop) : Prop :=
  a.verified ∧ (memberInstitution ∧ adequateSecurityForDepositInsuranceCorporation ∧ coveredExcessTax)

/-- Section 1033.2. Emigration-year security election requires eligible deemed disposition and prescribed filing by balance-due day. -/
def emigrationSecurityElectionGate (a : Applicability) (deemedDispositionUnder785_2 employeeBenefitPlanInterestOrRight timelyPrescribedElection : Prop) : Prop :=
  a.verified ∧ (deemedDispositionUnder785_2 ∧ ¬ employeeBenefitPlanInterestOrRight ∧ timelyPrescribedElection)

/-- Section 1033.3. Deemed security for non-trust elector using lesser of verified amounts. -/
def emigrationDeemedSecurityLesserAmount (a : Applicability) (candidateA candidateB acceptedAmount : Rat) (nonTrustIndividual timelyElectionUnder1033_2 : Prop) : Prop :=
  a.verified ∧ (nonTrustIndividual ∧ timelyElectionUnder1033_2 ∧ acceptedAmount = ratMin candidateA candidateB)

/-- Section 1033.4. Maximum deemed accepted security given verified counterfactual taxes. -/
def emigrationAcceptedSecurityCap (a : Applicability) (taxWithoutLaterOffset statutoryComparator securedAmount : Rat) : Prop :=
  a.verified ∧ (securedAmount ≤ taxWithoutLaterOffset - statutoryComparator)

/-- Section 1033.5. After inadequacy determination, security covers only still satisfactory amount under ordinary route. -/
def inadequateEmigrationSecurityReduced (a : Applicability) (verifiedSatisfactoryPortion effectiveCoveredAmount : Rat) (originalEmigrationSecurityInadequate alternateRuleApplies : Prop) : Prop :=
  a.verified ∧ (originalEmigrationSecurityInadequate ∧ ¬ alternateRuleApplies ∧ effectiveCoveredAmount = verifiedSatisfactoryPortion)

/-- Section 1033.6. Minister may extend enumerated emigration security dates. -/
def emigrationSecurityExtensionPower (a : Applicability) (ministerFindsJustAndEquitable electionDeadline securityDeadline replacementSecurityDeadline : Prop) : Prop :=
  a.verified ∧ (ministerFindsJustAndEquitable ∧ (electionDeadline ∨ securityDeadline ∨ replacementSecurityDeadline))

/-- Section 1033.7. Distribution classification and election by balance-due day. -/
def trustDistributionSecurityElection (a : Applicability) (distributionOfTaxableCanadianProperty section692SoleReason688DoesNotApply timelyPrescribedElection : Prop) : Prop :=
  a.verified ∧ (distributionOfTaxableCanadianProperty ∧ section692SoleReason688DoesNotApply ∧ timelyPrescribedElection)

/-- Section 1033.8. Cap by statutory tax difference for trust distribution security. -/
def distributionAcceptedSecurityCap (a : Applicability) (taxWithoutLaterOffset statutoryComparator securedAmount : Rat) : Prop :=
  a.verified ∧ (securedAmount ≤ taxWithoutLaterOffset - statutoryComparator)

/-- Section 1033.9. Only satisfactory amount covered after inadequacy determination under ordinary rule. -/
def inadequateTrustSecurityReduced (a : Applicability) (verifiedSatisfactoryPortion effectiveCoveredAmount : Rat) (originalTrustSecurityInadequate alternateRuleApplies : Prop) : Prop :=
  a.verified ∧ (originalTrustSecurityInadequate ∧ ¬ alternateRuleApplies ∧ effectiveCoveredAmount = verifiedSatisfactoryPortion)

/-- Section 1033.10. Extension discretion for trust distribution security and election deadlines. -/
def trustSecurityExtensionPower (a : Applicability) (ministerFindsJustAndEquitable electionDeadline securityDeadline replacementSecurityDeadline : Prop) : Prop :=
  a.verified ∧ (ministerFindsJustAndEquitable ∧ (electionDeadline ∨ securityDeadline ∨ replacementSecurityDeadline))

/-- Section 1033.11. Hardship prerequisites for different or reduced security. -/
def alternativeSecurityHardshipGate (a : Applicability) (electionUnder1033_2Or7 inabilityToPayWithoutUndueHardship inabilityToProvideOrdinarySecurityWithoutUndueHardship ministerMakesFindings : Prop) : Prop :=
  a.verified ∧ (electionUnder1033_2Or7 ∧ inabilityToPayWithoutUndueHardship ∧ inabilityToProvideOrdinarySecurityWithoutUndueHardship ∧ ministerMakesFindings)

/-- Section 1033.12. Ignore listed transaction when reasonably intended to influence hardship determination. -/
def hardshipDisregardedTransaction (a : Applicability) (coveredVoluntaryRestrictionOrDisposition reasonablyIntendedToInfluenceDetermination : Prop) : Prop :=
  a.verified ∧ (coveredVoluntaryRestrictionOrDisposition ∧ reasonablyIntendedToInfluenceDetermination)

/-- Section 1033.13. Statutory prescription suspended during accepted or deemed accepted security. -/
def emigrationAndDistributionPrescriptionSuspended (a : Applicability) (securityAccepted securityDeemedAccepted : Prop) : Prop :=
  a.verified ∧ (securityAccepted ∨ securityDeemedAccepted)

/-- Section 1033.14. Québec place-of-work rule for full pay period. -/
def eligiblePayrollEmployee (a : Applicability) (employeeOfCorporation repeatedlyReportsForWorkAtQuebecEstablishmentThroughoutPayPeriod : Prop) : Prop :=
  a.verified ∧ (employeeOfCorporation ∧ repeatedlyReportsForWorkAtQuebecEstablishmentThroughoutPayPeriod)

/-- Section 1033.15. 365-day payroll scaling over verified taxation-year aggregate before associated corporation adjustments. -/
def annualizedQuebecPayroll (a : Applicability) (payroll totalDays base : Rat) : Prop :=
  a.verified ∧ (0 < totalDays ∧ base = payroll * 365 / totalDays)

/-- Section 1033.16. Aggregate corporate payroll base and verified associated-company amounts. -/
def associatedCorporationPayrollBase (a : Applicability) (ownBase associatedBaseAggregate combinedBase : Rat) (corporationsAssociatedInParticularYear : Prop) : Prop :=
  a.verified ∧ (corporationsAssociatedInParticularYear ∧ combinedBase = ownBase + associatedBaseAggregate)

/-- Section 1033.17. Estate election after eligible share disposition under section 436. -/
def deceasedShareholderSecurityElection (a : Applicability) (eligibleShareDeemedDisposedUnder436 legalRepresentativeElectsByBalanceDueDay prescribedElection : Prop) : Prop :=
  a.verified ∧ (eligibleShareDeemedDisposedUnder436 ∧ legalRepresentativeElectsByBalanceDueDay ∧ prescribedElection)

/-- Section 1033.18. Trust election for deemed eligible-share disposition. -/
def trustEligibleShareSecurityElection (a : Applicability) (eligibleShareDeemedDisposedUnder653 trustElectsByBalanceDueDay prescribedElection : Prop) : Prop :=
  a.verified ∧ (eligibleShareDeemedDisposedUnder653 ∧ trustElectsByBalanceDueDay ∧ prescribedElection)

/-- Section 1033.19. If no matching calendar day exists in the following month, the statutory month ends on its last day. -/
def specialCalendarMonthEnd (a : Applicability) (monthEnd lastDayNextMonth : Nat) (matchingCalendarDayMissing : Prop) : Prop :=
  a.verified ∧ (matchingCalendarDayMissing ∧ monthEnd = lastDayNextMonth)

/-- Section 1033.20. Accepted security cap of 120 percent of verified statutory tax difference. -/
def eligibleShareSecurityCap (a : Applicability) (statutoryTaxDifference securedAmount : Rat) : Prop :=
  a.verified ∧ (securedAmount ≤ 6 * statutoryTaxDifference / 5)

/-- Section 1033.21. Insufficient original security covers only satisfactory amount under ordinary rule. -/
def insufficientEligibleShareSecurity (a : Applicability) (satisfactoryAmount coveredAmount : Rat) (securityInadequate alternateHardshipRuleApplies : Prop) : Prop :=
  a.verified ∧ (securityInadequate ∧ ¬ alternateHardshipRuleApplies ∧ coveredAmount = satisfactoryAmount)

/-- Section 1033.22. Minister may extend three specified eligible-share deadlines. -/
def eligibleShareSecurityDeadlineExtension (a : Applicability) (ministerFindsJustAndEquitable electionDeadline securityDeadline replacementSecurityDeadline : Prop) : Prop :=
  a.verified ∧ (ministerFindsJustAndEquitable ∧ (electionDeadline ∨ securityDeadline ∨ replacementSecurityDeadline))

/-- Section 1033.23. Decline at twentieth anniversary and Minister’s finding trigger modified formula. -/
def twentiethAnniversaryDeclineGate (a : Applicability) (atDisposition atTwentiethAnniversary : Rat) (eligibleShare deemedDispositionUnder436Or653 ministerFindsReductionNotDueToDistribution : Prop) : Prop :=
  a.verified ∧ (eligibleShare ∧ deemedDispositionUnder436Or653 ∧ atTwentiethAnniversary < atDisposition ∧ ministerFindsReductionNotDueToDistribution)

/-- Section 1033.24. Later recovery triggers modified computation for anniversary year and following year. -/
def twentySecondAnniversaryRecoveryGate (a : Applicability) (atTwentiethAnniversary atTwentySecondAnniversary : Rat) (section1033_23AlreadyApplied : Prop) : Prop :=
  a.verified ∧ (section1033_23AlreadyApplied ∧ atTwentiethAnniversary < atTwentySecondAnniversary)

/-- Section 1033.25. Conditions for discretionary alternative estate or trust security. -/
def estateOrTrustSecurityHardship (a : Applicability) (eligibleRepresentativeOrTrustElection cannotPayWithoutUndueHardship cannotProvideSecurityWithoutUndueHardship ministerMakesFindings : Prop) : Prop :=
  a.verified ∧ (eligibleRepresentativeOrTrustElection ∧ cannotPayWithoutUndueHardship ∧ cannotProvideSecurityWithoutUndueHardship ∧ ministerMakesFindings)

/-- Section 1033.26. Disregard transactions aimed at influencing hardship finding. -/
def estateOrTrustHardshipDisregardedTransaction (a : Applicability) (coveredVoluntaryRestrictionOrDisposition reasonablePurposeToInfluenceHardshipDetermination : Prop) : Prop :=
  a.verified ∧ (coveredVoluntaryRestrictionOrDisposition ∧ reasonablePurposeToInfluenceHardshipDetermination)

/-- Section 1033.27. Suspend prescription while covered security is accepted or deemed accepted. -/
def eligibleSharePrescriptionSuspension (a : Applicability) (securityAcceptedUnderChapter securityDeemedAcceptedUnderChapter : Prop) : Prop :=
  a.verified ∧ (securityAcceptedUnderChapter ∨ securityDeemedAcceptedUnderChapter)

/-- Section 1034. Attribution-based excess tax jointly owed for qualifying property transfer. -/
def relatedTransferSolidaryAttributableTax (a : Applicability) (actualTax counterfactualTax jointAmount : Rat) (propertyTransferred coveredRecipient : Prop) : Prop :=
  a.verified ∧ (propertyTransferred ∧ coveredRecipient ∧ jointAmount = ratMax 0 (actualTax - counterfactualTax))

/-- Section 1034.0.0.1. Solidary portion for specified deemed disposition equals statutory A less B. -/
def deemedDispositionSolidaryTaxFormula (a : Applicability) (componentA componentB amount : Rat) (deemedDispositionUnder427_4 coveredPersonUnder427_4a : Prop) : Prop :=
  a.verified ∧ (deemedDispositionUnder427_4 ∧ coveredPersonUnder427_4a ∧ amount = componentA - componentB)

/-- Section 1034.0.0.2. Parent branch for specified individuals under 17, subject to statutory exception. -/
def splitIncomeMinorParentLiabilityGate (a : Applicability) (ageBeforeTaxYear : Nat) (specifiedIndividual splitIncomeTaxAddition qualifyingParent statutoryExclusion : Prop) : Prop :=
  a.verified ∧ (specifiedIndividual ∧ splitIncomeTaxAddition ∧ ageBeforeTaxYear < 17 ∧ qualifyingParent ∧ ¬ statutoryExclusion)

/-- Section 1034.0.0.3. Solidary liability for transferee tax increase due to joint retirement-income election. -/
def pensionSplitSolidaryLiability (a : Applicability) (taxWithSplit taxWithoutSplit amount : Rat) (qualifyingJointPensionElection : Prop) : Prop :=
  a.verified ∧ (qualifyingJointPensionElection ∧ amount = ratMax 0 (taxWithSplit - taxWithoutSplit))

/-- Section 1034.0.0.3.1. Federal election, Canadian residence of issuer and party classification for solidary route. -/
def intergenerationalShareTransferSolidaryTaxGate (a : Applicability) (qualifyingFederalJointElection sharesOfCanadianResidentCorporation qualifyingOtherTaxpayer : Prop) : Prop :=
  a.verified ∧ (qualifyingFederalJointElection ∧ sharesOfCanadianResidentCorporation ∧ qualifyingOtherTaxpayer)

/-- Section 1034.0.0.4. Trust and individual jointly liable for death-year tax increase from deemed trust amount. -/
def deathYearTrustIncomeSolidaryTax (a : Applicability) (taxWith taxWithout amount : Rat) (deemedPayableUnder663_0_1 : Prop) : Prop :=
  a.verified ∧ (deemedPayableUnder663_0_1 ∧ amount = ratMax 0 (taxWith - taxWithout))

/-- Section 1034.0.1. Tribunal-ordered spousal transfer gate for transfer liability exception. -/
def spousalOrderTransferExceptionGate (a : Applicability) (propertyTransferredToSpouse competentTribunalDecreeOrderOrJudgment linkedStatutoryConditions : Prop) : Prop :=
  a.verified ∧ (propertyTransferredToSpouse ∧ competentTribunalDecreeOrderOrJudgment ∧ linkedStatutoryConditions)

/-- Section 1034.0.2. Covered transfer after February 15, 1984 excludes linked attribution liability. -/
def spousalTransferPost1984NoAttributionLiability (a : Applicability) (date : Nat) (section1034_0_1Applies incomeOrGainFromTransferredOrSubstitutedProperty : Prop) : Prop :=
  a.verified ∧ (section1034_0_1Applies ∧ 19840215 < date ∧ incomeOrGainFromTransferredOrSubstitutedProperty)

/-- Section 1034.1. Non-annuitant registered plan receipt may trigger joint liability in death year. -/
def nonAnnuitantReceiptSolidaryGate (a : Applicability) (receivedRRSPAmount notAnnuitant otherwiseWouldBeStatutoryBenefit : Prop) : Prop :=
  a.verified ∧ (receivedRRSPAmount ∧ notAnnuitant ∧ otherwiseWouldBeStatutoryBenefit)

/-- Section 1034.2. Joint liability calculated from shortfall in consideration for non-arm’s-length corporate transfer. -/
def corporatePropertyTransferSolidaryTax (a : Applicability) (fairValue considerationValue amount : Rat) (corporationTransfersToNonArmsLengthTaxpayer deductionDeniedUnder346_3 : Prop) : Prop :=
  a.verified ∧ (corporationTransfersToNonArmsLengthTaxpayer ∧ deductionDeniedUnder346_3 ∧ amount = ratMax 0 (fairValue - considerationValue))

/-- Section 1034.3. Linked transfer invokes secondary solidary liability where preventing enforcement reasonably one purpose. -/
def secondaryTransferSolidaryTrigger (a : Applicability) (nonArmsLengthTransfer transferorAlreadyLiableUnder1034_2Or1034_3 reasonablyIntendedToPreventEnforcement : Prop) : Prop :=
  a.verified ∧ (nonArmsLengthTransfer ∧ transferorAlreadyLiableUnder1034_2Or1034_3 ∧ reasonablyIntendedToPreventEnforcement)

/-- Section 1034.3.1. Undivided right valued proportionately for covered transfer liability. -/
def undividedRightProportionateValue (a : Applicability) (propertyFairValue rightFraction rightValue : Rat) : Prop :=
  a.verified ∧ (rightValue = propertyFairValue * rightFraction)

/-- Section 1034.4. Historic section 1029.8.105 excess shared by spouses to extent reasonably related. -/
def historicCreditSpouseSolidaryGate (a : Applicability) (excessRefundOrAllocation eligibleSpouseForYear reasonablyRelatesToFormer1029_8_105 : Prop) : Prop :=
  a.verified ∧ (excessRefundOrAllocation ∧ eligibleSpouseForYear ∧ reasonablyRelatesToFormer1029_8_105)

/-- Section 1034.5. Import historically applicable spouse definition for section 1034.4 and related assessment. -/
def historicalEligibleSpouse101Reference (a : Applicability) (meets1029_8_101AsReadBeforeRepeal : Prop) : Prop :=
  a.verified ∧ (meets1029_8_101AsReadBeforeRepeal)

/-- Section 1034.6. Former sections 1029.8.114 and .114.1 excess shared by eligible spouses. -/
def historicOtherCreditSpouseSolidaryGate (a : Applicability) (excessRefundOrAllocation eligibleSpouseForYear reasonablyRelatesToFormer114Or114_1 : Prop) : Prop :=
  a.verified ∧ (excessRefundOrAllocation ∧ eligibleSpouseForYear ∧ reasonablyRelatesToFormer114Or114_1)

/-- Section 1034.7. Historical spouse definition for second support-credit liability rule. -/
def historicalEligibleSpouse110Reference (a : Applicability) (meets1029_8_110AsReadBeforeRepeal : Prop) : Prop :=
  a.verified ∧ (meets1029_8_110AsReadBeforeRepeal)

/-- Section 1034.8. Beneficiary’s solidary exposure limited by incentive-related excess and attributable assistance payment. -/
def educationBenefitSolidaryLiabilityLimits (a : Applicability) (excessRelated attributedPayment liable : Rat) (registeredEducationTrustOverpayment beneficiaryReceivedAssistancePayment : Prop) : Prop :=
  a.verified ∧ (registeredEducationTrustOverpayment ∧ beneficiaryReceivedAssistancePayment ∧ liable ≤ ratMin excessRelated attributedPayment)

/-- Section 1034.9. Import section 890.15 categories for education plan liability and assessment. -/
def educationLiabilityDefinitionReference (a : Applicability) (termIsBeneficiaryAssistancePaymentOrTrust classifiedUnder890_15 : Prop) : Prop :=
  a.verified ∧ (termIsBeneficiaryAssistancePaymentOrTrust ∧ classifiedUnder890_15)

/-- Section 1034.10. Taxpayer and immediate post-payment plan holder share verified A minus B amount. -/
def disabilityAssistanceSolidaryAmount (a : Applicability) (componentA componentB jointAmount : Rat) (coveredDeemedAssistanceIncluded holderImmediatelyAfterPayment : Prop) : Prop :=
  a.verified ∧ (coveredDeemedAssistanceIncluded ∧ holderImmediatelyAfterPayment ∧ jointAmount = componentA - componentB)

/-- Section 1035. Minister may assess enumerated liabilities at any time under adjusted Title II rules. -/
def solidaryAssessmentPower (a : Applicability) (amountPayableUnderEnumeratedProvision : Prop) : Prop :=
  a.verified ∧ (amountPayableUnderEnumeratedProvision)

/-- Section 1035.1. Minister may assess specified trust amounts at any time. -/
def trustLiabilityAssessmentPower (a : Applicability) (amountPayableUnder595g amountPayableUnder597_0_15 : Prop) : Prop :=
  a.verified ∧ (amountPayableUnder595g ∨ amountPayableUnder597_0_15)

/-- Section 1036. Particular taxpayer’s payment on own liability discharges solidary liability to amount paid. -/
def solidaryDebtorPartialDischarge (a : Applicability) (payment discharge : Rat) (listedSolidaryLiability particularTaxpayerPaidOnOwnLiability : Prop) : Prop :=
  a.verified ∧ (listedSolidaryLiability ∧ particularTaxpayerPaidOnOwnLiability ∧ discharge = payment)

/-- Section 1037. Ordinary unpaid tax interest starts on balance-due day and ends on payment. -/
def unpaidTaxInterestInterval (a : Applicability) (balanceDueDay paymentDay startDay endDay : Nat) (taxUnpaidOnBalanceDueDay : Prop) : Prop :=
  a.verified ∧ (taxUnpaidOnBalanceDueDay ∧ startDay = balanceDueDay ∧ endDay = paymentDay)

/-- Section 1038. Late instalment interest ends on earlier of payment and ordinary arrears interest. -/
def instalmentInterestEarlierEndpoint (a : Applicability) (paymentDay section1037InterestStart endDay : Nat) (coveredLateInstalment : Prop) : Prop :=
  a.verified ∧ (coveredLateInstalment ∧ endDay = min paymentDay section1037InterestStart)

/-- Section 1038.1. Cap instalment interest by counterfactual interest less prescribed daily capitalized interest on payments. -/
def instalmentInterestCounterfactualCap (a : Applicability) (noPaymentInterest interestCredit statutoryInterest : Rat) : Prop :=
  a.verified ∧ (statutoryInterest ≤ noPaymentInterest - interestCredit)

/-- Section 1039. Covered nonresident payment deemed instalment paid on first required day. -/
def nonresidentPaymentDeemedInstalmentTiming (a : Applicability) (firstInstalmentDueDay deemedPaymentDay : Nat) (qualifyingNonresidentPayment : Prop) : Prop :=
  a.verified ∧ (qualifyingNonresidentPayment ∧ deemedPaymentDay = firstInstalmentDueDay)

/-- Section 1040. 10 percent additional rate below verified corporate or individual minimum payment threshold. -/
def additionalInstalmentInterestThreshold (a : Applicability) (paid required annualRate : Rat) (corporation individual coveredUnpaidInstalment : Prop) : Prop :=
  a.verified ∧ (coveredUnpaidInstalment ∧ ((corporation ∧ paid < required * 9 / 10) ∨ (individual ∧ paid < required * 3 / 4)) ∧ annualRate = 1 / 10)

/-- Section 1040.1. Additional interest cap offsets daily-capitalized 10 percent amount. -/
def additionalInstalmentInterestCounterfactualCap (a : Applicability) (noPaymentInterest dailyTenPercentCredit claimedInterest : Rat) : Prop :=
  a.verified ∧ (claimedInterest ≤ noPaymentInterest - dailyTenPercentCredit)

/-- Section 1042.1. Interest-free period on qualifying Québec increase triggered by foreign tax adjustment. -/
def foreignTaxAdjustmentInterestExemptionGate (a : Applicability) (quebecTaxIncreasedByForeignIncomeOrProfitsTaxAdjustment statutoryInterestFreePeriod : Prop) : Prop :=
  a.verified ∧ (quebecTaxIncreasedByForeignIncomeOrProfitsTaxAdjustment ∧ statutoryInterestFreePeriod)

/-- Section 1043. Minister may postpone covered tax when foreign rules prevent transfer and hardship established. -/
def foreignExchangeRestrictionPostponementGate (a : Applicability) (foreignSourceIncome transferBlockedByForeignCurrencyOrExchangeControl ministerSatisfiedPaymentCausesExtremeHardship statutoryExclusion : Prop) : Prop :=
  a.verified ∧ (foreignSourceIncome ∧ transferBlockedByForeignCurrencyOrExchangeControl ∧ ministerSatisfiedPaymentCausesExtremeHardship ∧ ¬ statutoryExclusion)

/-- Section 1044. Subsequent option exercise exclusion is a case for deemed tax calculation for interest. -/
def laterOptionExerciseInterestRecomputation (a : Applicability) (exclusionUnder294To298 forOptionExerciseInLaterYear : Prop) : Prop :=
  a.verified ∧ (exclusionUnder294To298 ∧ forOptionExerciseInLaterYear)

/-- Section 1044.0.1. Use tax ignoring art inclusion for sections 1037–1040 interest computation. -/
def laterArtDispositionInterestTaxBase (a : Applicability) (taxIgnoringInclusion deemedTax : Rat) (qualifyingLaterArtDisposition incomeIncludedBecauseOfDisposition : Prop) : Prop :=
  a.verified ∧ (qualifyingLaterArtDisposition ∧ incomeIncludedBecauseOfDisposition ∧ deemedTax = taxIgnoringInclusion)

/-- Section 1044.0.2. Additional tax deemed paid at balance-due day for linked interest rules. -/
def renunciationDeemedTaxPayment (a : Applicability) (additionalTax deemedBalanceDuePayment : Rat) (additionalTaxFromSpecifiedRenunciationConsequence : Prop) : Prop :=
  a.verified ∧ (additionalTaxFromSpecifiedRenunciationConsequence ∧ deemedBalanceDuePayment = additionalTax)

/-- Section 1044.2. Accumulated overpayment includes refund interest accrued before allocation effective date. -/
def corporateAccumulatedOverpayment (a : Applicability) (overpayment accruedPreAllocationInterest accumulated : Rat) : Prop :=
  a.verified ∧ (accumulated = overpayment + accruedPreAllocationInterest)

/-- Section 1044.3. Written application for corporate overpayment allocation in qualifying period. -/
def corporateInterestOffsetApplicationGate (a : Applicability) (corporation appliedInWriting periodBeginsAfter1999 refundAndArrearsConditionsMet : Prop) : Prop :=
  a.verified ∧ (corporation ∧ appliedInWriting ∧ periodBeginsAfter1999 ∧ refundAndArrearsConditionsMet)

/-- Section 1044.4. Specified allocation cannot exceed lesser of accumulated overpayment and underpayment. -/
def corporateInterestOffsetAmountCap (a : Applicability) (requested overpayment underpayment : Rat) (applicationSpecifiesAmount : Prop) : Prop :=
  a.verified ∧ (applicationSpecifiesAmount ∧ requested ≤ ratMin overpayment underpayment)

/-- Section 1044.5. Deemed refund and underpayment payment both occur on specified effective day. -/
def corporateAllocationDeemedPaymentDate (a : Applicability) (specifiedEffectiveDay refundDay underpaymentPaymentDay : Nat) (qualifyingStatutoryAllocation : Prop) : Prop :=
  a.verified ∧ (qualifyingStatutoryAllocation ∧ refundDay = specifiedEffectiveDay ∧ underpaymentPaymentDay = specifiedEffectiveDay)

/-- Section 1044.6. Recapture previously refunded amount and refund interest on original refund day. -/
def corporateAllocationPriorRefundRecapture (a : Applicability) (refundedPortion associatedRefundInterest amountPayable : Rat) (coveredApplication portionAlreadyRefunded : Prop) : Prop :=
  a.verified ∧ (coveredApplication ∧ portionAlreadyRefunded ∧ amountPayable = refundedPortion + associatedRefundInterest)

/-- Section 1044.7. New overpayment resulting from allocation can be allocated only if also requested. -/
def reallocationOfNewOverpaymentOnlyOnRequest (a : Applicability) (allocationCreatesNewAccumulatedOverpayment corporationIncludedRequestInApplication : Prop) : Prop :=
  a.verified ∧ (allocationCreatesNewAccumulatedOverpayment ∧ corporationIncludedRequestInApplication)

/-- Section 1044.8. Minister must make required assessment or reassessment to reflect statutory corporate allocation. -/
def corporateAllocationAssessmentDuty (a : Applicability) (assessmentNecessaryToAccountForAllocation : Prop) : Prop :=
  a.verified ∧ (assessmentNecessaryToAccountForAllocation)

/-- Section 1045. Five percent plus one percent per complete late month up to twelve, on verified tax base. -/
def lateReturnPenaltyFormula (a : Applicability) (completeMonths : Nat) (adjustedUnpaidTax penalty : Rat) (specifiedReturnNotFiledOnTime : Prop) : Prop :=
  a.verified ∧ (specifiedReturnNotFiledOnTime ∧ penalty = adjustedUnpaidTax * (5 + Std.Internal.mkRat (Int.ofNat (min completeMonths 12)) 1) / 100)

end QuebecLaw.TaxationAct.Provisions7041To7240
