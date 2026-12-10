import Std.Internal.Rat

namespace QuebecLaw.ManagementPersonnelPension.Provisions185To276

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-12.1, s. 132. Annual excess over three percent for the section 130 pension component. -/
def teachingCreditIndex (law : Applicability)
    (index rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rate = (if 3/100 < index then index - 3/100 else 0))

/-- R-12.1, s. 133. Employment and prior-use exclusions and employer agreement. -/
def reducedWorkEligibilityGate (law : Applicability)
    (seasonal casual hasUsedDivision employerAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ seasonal ∧ ¬ casual ∧ ¬ hasUsedDivision ∧ employerAgreement)

/-- R-12.1, s. 134. Deduction equals the no-agreement deduction. -/
def ordinaryEmployerDeduction (law : Applicability)
    (ordinary actual : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (actual = ordinary)

/-- R-12.1, s. 135. Uninsured branch uses counterfactual unreduced salary. -/
def workReductionSalaryBasis (law : Applicability)
    (wouldReceive creditedSalary : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedSalary = wouldReceive)

/-- R-12.1, s. 136. Prescribed recomputation after classified nullity or termination. -/
def regulatedAgreementFailure (law : Applicability)
    (regulatedNullity regulatedTermination recomputedAsPrescribed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((regulatedNullity ∨ regulatedTermination) ∧ recomputedAsPrescribed)

/-- R-12.1, s. 137. Maximum twelve months of retroactive effect. -/
def retroactiveRegulationWindow (law : Applicability)
    (months : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (months ≤ 12)

/-- R-12.1, s. 138. Service credit gate for non-refunded R-10 contributions. -/
def priorPublicPlanServiceGate (law : Applicability)
    (creditedUnderR10 refunded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderR10 ∧ ¬ refunded)

/-- R-12.1, s. 138.1. Prior credited correctional-plan service and covered employee or person. -/
def correctionalServiceSource (law : Applicability)
    (creditedUnderCorrectionalPlan referredPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderCorrectionalPlan ∧ referredPerson)

/-- R-12.1, s. 138.2. Two prior-service categories identified for this branch. -/
def correctionalPriorCreditCategories (law : Applicability)
    (creditedUnderThisPlan priorCreditTransferredToCorrectionalPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderThisPlan ∨ priorCreditTransferredToCorrectionalPlan)

/-- R-12.1, s. 138.3. Prioritize the most recent eligible service upon redemption. -/
def correctionalRedemptionOrder (law : Applicability)
    (firstCredited latestEligible : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstCredited = latestEligible)

/-- R-12.1, s. 138.4. Section 25 entry as the personal eligibility trigger for refund. -/
def correctionalRefundGate (law : Applicability)
    (nowSubjectToSection25 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nowSubjectToSection25)

/-- R-12.1, s. 138.5. Payment within thirty days after notice on entering section 8.7 during redemption. -/
def correctionalBalanceDeadline (law : Applicability)
    (whileRedeemingNowSubjectTo87 : Prop)
    (daysAfterNotice : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (whileRedeemingNowSubjectTo87 ∧ daysAfterNotice ≤ 30)

/-- R-12.1, s. 138.6. Qualifying transfer for possible reimbursement of excess. -/
def correctionalRefundTransferGate (law : Applicability)
    (transferredToCorrectionalPlan actuariallyEquivalent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredToCorrectionalPlan ∧ actuariallyEquivalent)

/-- R-12.1, s. 138.7. Credit based on police-plan service and actuarial equivalence. -/
def policeTransferCreditBasis (law : Applicability)
    (creditedUnderPolicePlan actuariallyEquivalent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderPolicePlan ∧ actuariallyEquivalent)

/-- R-12.1, s. 138.8. Prioritize the most recent eligible service upon redemption. -/
def policeRedemptionOrder (law : Applicability)
    (firstCredited latestEligible : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstCredited = latestEligible)

/-- R-12.1, s. 138.9. Qualifying transfer for possible refund of excess. -/
def policeRefundTransferGate (law : Applicability)
    (transferredToPolicePlan actuariallyEquivalent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredToPolicePlan ∧ actuariallyEquivalent)

/-- R-12.1, s. 139. Membership under section 23 third paragraph and absence of election exception. -/
def memberUnderSection23OrdinaryCreditGate (law : Applicability)
    (memberUnderThirdParagraph electedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberUnderThirdParagraph ∧ ¬ electedException)

/-- R-12.1, s. 140. Four events triggering the prior-plan entitlement rules. -/
def priorPlanEntitlementEvent (law : Applicability)
    (disability death employmentEnds membershipEnds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (disability ∨ death ∨ employmentEnds ∨ membershipEnds)

/-- R-12.1, s. 141. Identifies refunded contributions and covered college service. -/
def collegeServiceAfterRefund (law : Applicability)
    (receivedRefund serviceUnderR10Section110 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedRefund ∧ serviceUnderR10Section110)

/-- R-12.1, s. 142. Covered legal aid employer categories. -/
def legalAidServiceEmployment (law : Applicability)
    (legalServicesCommission legalAidCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalServicesCommission ∨ legalAidCorporation)

/-- R-12.1, s. 144. Three staff classifications for credit. -/
def coveredPublicOfficeStaff (law : Applicability)
    (lieutenantGovernorStaff ministerStaff assemblyStaff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lieutenantGovernorStaff ∨ ministerStaff ∨ assemblyStaff)

/-- R-12.1, s. 145. Prior contributions to a pre-1992 Assembly member pension plan. -/
def formerAssemblyPlanGateway (law : Applicability)
    (contributed pre1992AssemblyPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributed ∧ pre1992AssemblyPlan)

/-- R-12.1, s. 146. Uses R-10 classification for casual employment service. -/
def casualEmploymentGateway (law : Applicability)
    (casualWithinR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (casualWithinR10)

/-- R-12.1, s. 147. Payment with accrued sick leave when employment conditions permit. -/
def sickLeavePaymentForCasualService (law : Applicability)
    (employmentAllows accumulatedSickLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentAllows ∧ accumulatedSickLeave)

/-- R-12.1, s. 148. Prior contribution to the specified education officers fund. -/
def educationOfficersFundGate (law : Applicability)
    (contributedToOfficersFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributedToOfficersFund)

/-- R-12.1, s. 152. Identifies the qualifying predecessor plan for service credit. -/
def governmentPlanMembershipGate (law : Applicability)
    (memberOfR10Section10Plan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOfR10Section10Plan)

/-- R-12.1, s. 152.1. Identifies qualifying research-centre employment. -/
def researchCentreEmploymentGate (law : Applicability)
    (heldSection222Employment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldSection222Employment)

/-- R-12.1, s. 152.2. Payment with accrued sick leave when employment conditions permit. -/
def sickLeavePaymentForCentreService (law : Applicability)
    (employmentAllows accumulatedSickLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentAllows ∧ accumulatedSickLeave)

/-- R-12.1, s. 152.3. Research-centre employees excluded from specified R-10 divisions. -/
def researchCentreExcludedFromR10Divisions (law : Applicability)
    (section222ResearchCentreEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section222ResearchCentreEmployee)

/-- R-12.1, s. 152.4. The two post-June 2011 routes to Schedule II designation. -/
def newEmployerDesignationRoutes (law : Applicability)
    (legislativeDesignationAfterJune2011 orderDesignationAfterJune2011 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (legislativeDesignationAfterJune2011 ∨ orderDesignationAfterJune2011)

/-- R-12.1, s. 152.5. Payment with accrued sick leave when employment conditions permit. -/
def sickLeavePaymentForNewEmployerService (law : Applicability)
    (employmentAllows accumulatedSickLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentAllows ∧ accumulatedSickLeave)

/-- R-12.1, s. 152.6. Employment with a body that ceased after June 2011. -/
def formerEmployerTimingGate (law : Applicability)
    (employedByBody ceasedAfterJune2011 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employedByBody ∧ ceasedAfterJune2011)

/-- R-12.1, s. 152.7. Payment with accrued sick leave when employment conditions permit. -/
def sickLeavePaymentForFormerEmployerService (law : Applicability)
    (employmentAllows accumulatedSickLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentAllows ∧ accumulatedSickLeave)

/-- R-12.1, s. 152.8. Fifteen-year cap and most-recent-first priority. -/
def recentServiceCreditLimit (law : Applicability)
    (coveredUnder1524Or1526 recentYearsFirst : Prop)
    (creditedYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredUnder1524Or1526 ∧ recentYearsFirst ∧ creditedYears ≤ 15)

/-- R-12.1, s. 152.8.1. Designated employment and paragraph 4 exclusion gate. -/
def designatedEmployerCreditGate (law : Applicability)
    (employerInScheduleII excludedUnderParagraph4 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerInScheduleII ∧ ¬ excludedUnderParagraph4)

/-- R-12.1, s. 152.8.2. Classifies the pre-retirement instalment branch. -/
def installmentsBeforeRetirement (law : Applicability)
    (paidInInstallments allBeforeRetirement prescribedIntervals : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidInInstallments ∧ allBeforeRetirement ∧ prescribedIntervals)

/-- R-12.1, s. 152.8.3. Ordinary employer matching before any interest, with Schedule IV exclusion. -/
def employerMatchingPrincipal (law : Applicability)
    (employerCovered onScheduleIV : Prop)
    (employeeAmount employerPrincipal : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerCovered ∧ ¬ onScheduleIV ∧ employerPrincipal = employeeAmount)

/-- R-12.1, s. 152.8.4. Identifies the two evidentiary document subjects. -/
def employmentEvidenceSubject (law : Applicability)
    (showsDesignatedEmployment showsAbsenceOfExclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (showsDesignatedEmployment ∨ showsAbsenceOfExclusion)

/-- R-12.1, s. 152.8.5. Identifies the branch triggered by supplying the required copy. -/
def deemedReceiptDocumentBranch (law : Applicability)
    (accompaniedBySpecifiedCopy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (accompaniedBySpecifiedCopy)

/-- R-12.1, s. 152.9. Identifies the pensioner and prior reduction prerequisites. -/
def reducedServicePensionerGate (law : Applicability)
    (pensioner creditedServiceReduced : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensioner ∧ creditedServiceReduced)

/-- R-12.1, s. 153. Selected pensionable-employment source routes for return to work. -/
def pensionableEmploymentRoute (law : Applicability)
    (returnsToThisPlan holdsR10Employment holdsCorrectionalPlanEmployment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returnsToThisPlan ∨ holdsR10Employment ∨ holdsCorrectionalPlanEmployment)

/-- R-12.1, s. 154. Election against resuming under the return-to-work branch. -/
def electionAgainstResumption (law : Applicability)
    (holdingOrReturningUnder153 electedAgainstResumption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holdingOrReturningUnder153 ∧ electedAgainstResumption)

/-- R-12.1, s. 155. Former pensioner covered by section 153 reaches end of employment. -/
def pensionRecomputationTrigger (law : Applicability)
    (coveredUnder153 employmentEnds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredUnder153 ∧ employmentEnds)

/-- R-12.1, s. 157. Identifies who enters the comparison and when. -/
def cessationBenefitComparisonGate (law : Applicability)
    (employeeUnder155 employmentEnds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder155 ∧ employmentEnds)

/-- R-12.1, s. 158. Chapter applies to the listed employee's other benefits on ending employment. -/
def nonPensionBenefitTiming (law : Applicability)
    (employeeUnder153 employmentEnds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder153 ∧ employmentEnds)

/-- R-12.1, s. 159. Suspension gate with age threshold and express exceptions. -/
def suspendPriorPlanBenefit (law : Applicability)
    (age : Nat)
    (pensionerUnderPriorPlan pensionableEmployment survivorPension exceptionRulesApply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (65 ≤ age ∧ pensionerUnderPriorPlan ∧ pensionableEmployment ∧ ¬ survivorPension ∧ ¬ exceptionRulesApply)

/-- R-12.1, s. 161. Applies the relevant plan's adjustment to benefits upon ending employment. -/
def priorPlanBenefitAdjustment (law : Applicability)
    (benefitUnder159 ceasedEmployment adjustedUnderConcernedPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitUnder159 ∧ ceasedEmployment ∧ adjustedUnderConcernedPlan)

/-- R-12.1, s. 163. Classifies the listed proceedings by purpose. -/
def applicationEventForBenefitsStatement (law : Applicability)
    (separation divorce marriageAnnulment civilUnionDissolution civilUnionAnnulment compensatoryAllowance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (separation ∨ divorce ∨ marriageAnnulment ∨ civilUnionDissolution ∨ civilUnionAnnulment ∨ compensatoryAllowance)

/-- R-12.1, s. 163.1. Former cohabitants and absence of marriage or civil union at the relevant date. -/
def formerCohabitantGateway (law : Applicability)
    (ceasedCohabiting neitherMarriedOrCivillyUnitedAtRelevantDate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedCohabiting ∧ neitherMarriedOrCivillyUnitedAtRelevantDate)

/-- R-12.1, s. 164. Uses prescribed valuation rules for partition or assignment. -/
def prescribedPartitionValuation (law : Applicability)
    (partitionOrAssignment rulesFollowed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partitionOrAssignment ∧ rulesFollowed)

/-- R-12.1, s. 165. Full payment of the award after a compliant application. -/
def paySpouseInFull (law : Applicability)
    (properApplication : Prop)
    (awarded paid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (properApplication ∧ paid = awarded)

/-- R-12.1, s. 166. Classifies amounts as inalienable and unseizable. -/
def spousalFundsProtected (law : Applicability)
    (sumsPaid interestDerived benefitsDerived : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sumsPaid ∨ interestDerived ∨ benefitsDerived)

/-- R-12.1, s. 167. Full payment triggers the statutory adjustment of sums payable. -/
def postPaymentAdjustmentTrigger (law : Applicability)
    (fullSpouseAwardPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fullSpouseAwardPaid)

/-- R-12.1, s. 168. Prior inclusion, whole or part, after separation from bed and board. -/
def separationPartitionGateway (law : Applicability)
    (separationFromBedAndBoard benefitsIncludedInPatrimonyValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (separationFromBedAndBoard ∧ benefitsIncludedInPatrimonyValue)

/-- R-12.1, s. 169. One category of pension credit brought within the chapter. -/
def section32CreditInclusion (law : Applicability)
    (grantedUnderR10Section32 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (grantedUnderR10Section32)

/-- R-12.1, s. 170. Classifies the decisions excluded from Chapter XI.2. -/
def establishmentAssessmentExcludedFromReviewChapter (law : Applicability)
    (establishment assessment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (establishment ∨ assessment)

/-- R-12.1, s. 171. Triennial valuation interval. -/
def actuarialValuationInterval (law : Applicability)
    (yearsElapsed : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsElapsed = 3)

/-- R-12.1, s. 172. Retraite Québec bears the independent actuary's fees and expenses. -/
def independentActuaryCharges (law : Applicability)
    (actuaryIndependent feesOrExpenses chargedToRetraiteQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuaryIndependent ∧ feesOrExpenses ∧ chargedToRetraiteQuebec)

/-- R-12.1, s. 173. Equal division of ordinary plan cost. -/
def equalPlanCostSharing (law : Applicability)
    (ordinaryCost : Prop)
    (total employees employers : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryCost ∧ employees = total/2 ∧ employers = total/2)

/-- R-12.1, s. 174. Classifies the required basis for setting each year's rate. -/
def annualContributionRegulation (law : Applicability)
    (rateDeterminedUnderRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (rateDeterminedUnderRegulation)

/-- R-12.1, s. 175. Bill trigger for preparation of a report. -/
def reportTriggerForPlanBill (law : Applicability)
    (introducedInAssembly amendsPlanImmediatelyOrLater : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (introducedInAssembly ∧ amendsPlanImmediatelyOrLater)

/-- R-12.1, s. 176. Establishes the employee fund at the Caisse de dépôt et placement. -/
def employeeFundDepository (law : Applicability)
    (employeeContributionFund heldAtCaisse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeContributionFund ∧ heldAtCaisse)

/-- R-12.1, s. 177. Deposit duty for payroll contribution funds. -/
def salaryContributionDeposit (law : Applicability)
    (deductedEmployeeContributions depositedInSection176Funds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductedEmployeeContributions ∧ depositedInSection176Funds)

/-- R-12.1, s. 178. Identifies service transferring to R-10 for funding purposes. -/
def transferredServiceFundingGate (law : Applicability)
    (creditedUnderThisPlan nowCreditedUnderR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderThisPlan ∧ nowCreditedUnderR10)

/-- R-12.1, s. 179. Conditions for continuing the ongoing redemption payments. -/
def continueRedemptionPayments (law : Applicability)
    (redeemingUnderR10 nowMemberHere : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (redeemingUnderR10 ∧ nowMemberHere)

/-- R-12.1, s. 180. Classifies payments made by Retraite Québec. -/
def retirementPaymentCategories (law : Applicability)
    (pension refund transferSums : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pension ∨ refund ∨ transferSums)

/-- R-12.1, s. 181. Distinguishes Consolidated Revenue Fund exception from ordinary employee fund source. -/
def additionalBenefitsFunding (law : Applicability)
    (additionalUnder104Or105 : Prop)
    (formerTeachersOrCivilServiceCredit : Bool)
    (fromConsolidatedRevenue : Bool) : Prop :=
  law.verifiedArchivedApplicability ∧ (additionalUnder104Or105 ∧ fromConsolidatedRevenue = formerTeachersOrCivilServiceCredit)

/-- R-12.1, s. 181.1. Classifies the pensioner by the statutory date cutoff. -/
def pre2015RetireeGate (law : Applicability)
    (retiredBeforeJanuary2015 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retiredBeforeJanuary2015)

/-- R-12.1, s. 182. Scope and exhaustion trigger for replacement financing. -/
def employerFundExhaustionTrigger (law : Applicability)
    (employerFundExhausted paymentUnder180OrTransferUnder191 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerFundExhausted ∧ paymentUnder180OrTransferUnder191)

/-- R-12.1, s. 183. Employee fund maximum for ordinary covered actuarial value as of January 1 2000. -/
def ordinaryEmployeeFundCap (law : Applicability)
    (ordinaryApplicableValue : Prop)
    (employeeFundShare : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryApplicableValue ∧ employeeFundShare ≤ 172000000)

/-- R-12.1, s. 184. Deadline for valuation of benefits vested at the statutory cutoff. -/
def valuationOfPreviouslyVestedBenefits (law : Applicability)
    (vestedByDecember1999 : Prop)
    (monthsAfterFiling : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (vestedByDecember1999 ∧ monthsAfterFiling ≤ 6)

/-- R-12.1, s. 185. Computes in the year following the later vesting year. -/
def valuationForLaterVesting (law : Applicability)
    (yearOfVesting computationYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computationYear = yearOfVesting + 1)

/-- R-12.1, s. 186. Identifies the January 2001 edition for valuation. -/
def applicableValuationEdition (law : Applicability)
    (usesProvisionsInForceJanuary2001 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usesProvisionsInForceJanuary2001)

/-- R-12.1, s. 187. Identifies the statutory aggregate and interest cutoff input. -/
def valuationAggregationGate (law : Applicability)
    (actuarialValuesUnder184And185 includesInterestToStatutoryDate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuarialValuesUnder184And185 ∧ includesInterestToStatutoryDate)

/-- R-12.1, s. 188. Qualifying prior benefits and subsequent R-10 membership for transfer. -/
def employeeFundTransferGateway (law : Applicability)
    (classifiedEligibleBenefits nowGovernedByR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedEligibleBenefits ∧ nowGovernedByR10)

/-- R-12.1, s. 188.1. Triggers deeming the benefits acquired under R-10. -/
def deemedPriorBenefitPlan (law : Applicability)
    (transferredUnder188 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredUnder188)

/-- R-12.1, s. 189. Ordinary interest basis is annual market-value return. -/
def ordinaryMarketReturnRate (law : Applicability)
    (ordinaryBranch : Prop)
    (annualMarketReturn statutoryRate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryBranch ∧ statutoryRate = annualMarketReturn)

/-- R-12.1, s. 190. Identifies the temporary special-purpose fund location. -/
def specialFundLocation (law : Applicability)
    (temporarySpecialPurposeFund withinEmployeeContributionFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (temporarySpecialPurposeFund ∧ withinEmployeeContributionFund)

/-- R-12.1, s. 191. Annual transfer at 2.72 percent of pensionable salary. -/
def annualTransferRate (law : Applicability)
    (pensionableSalary transfer : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (transfer = 272/10000 * pensionableSalary)

/-- R-12.1, s. 192. Fixed 44 million component of the transfer termination test. -/
def transferTerminationComponent (law : Applicability)
    (includesStatutoryAmount : Prop)
    (amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (includesStatutoryAmount ∧ amount = 44000000)

/-- R-12.1, s. 193. Deadline and prescribed sum for initial fund transfer. -/
def initialTransferDeadline (law : Applicability)
    (byDecember2001 prescribedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (byDecember2001 ∧ prescribedAmount)

/-- R-12.1, s. 194. Transfer is in the year following the three-year period. -/
def periodicTransferYear (law : Applicability)
    (endYear transferYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferYear = endYear + 1)

/-- R-12.1, s. 195. Classifies the event triggering disposition of the special-purpose fund balance. -/
def sendBalanceAfterTransfersEnd (law : Applicability)
    (transfersTerminatedUnder192 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transfersTerminatedUnder192)

/-- R-12.1, s. 195.1. Models deposit of previous actuarial value capped at the equivalent value. -/
def policeTransferDepositCap (law : Applicability)
    (transferredUnder1387 : Prop)
    (previousValue equivalentValue amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredUnder1387 ∧ amount = (if previousValue < equivalentValue then previousValue else equivalentValue))

end QuebecLaw.ManagementPersonnelPension.Provisions185To276
