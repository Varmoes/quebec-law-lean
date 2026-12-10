namespace QuebecLaw.UniversityPensionRestructuring.Provisions001To050

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-26.2.1, s. 1. Chapter X coverage and listed university employer. -/
def universityPlanScope (chapterXApplies listedUniversityEmployer : Prop) : Prop :=
  chapterXApplies ∧ listedUniversityEmployer

/-- R-26.2.1, s. 2. Excludes qualifying hybrid minimum-income plans. -/
def minimumIncomeHybridExcluded (hybridFeatures definedBenefitMinimumIncome : Prop) : Prop :=
  hybridFeatures ∧ definedBenefitMinimumIncome

/-- R-26.2.1, s. 3. Restructuring deadline. -/
def restructuringDeadline : Nat :=
  20171231

/-- R-26.2.1, s. 4. Actuarial valuation reference and report deadline. -/
def valuationAndReportDates : Nat × Nat :=
  (20151231, 20160630)

/-- R-26.2.1, s. 5. Six percent ceiling on a revised discount rate. -/
def discountRateCap (basisPoints : Nat) : Prop :=
  basisPoints ≤ 600

/-- R-26.2.1, s. 6. Positive funding shortfall plus special payment with adjusted inputs. -/
def technicalDeficiency (fundingLiabilities fundingAssets specialPayment : Nat) : Nat :=
  fundingLiabilities - fundingAssets + specialPayment

/-- R-26.2.1, s. 7. Sections 4–6 funding exception at or below 21% of payroll. -/
def valuationFundingException (cost payroll : Nat) : Prop :=
  100 * cost ≤ 21 * payroll

/-- R-26.2.1, s. 8. Proportional retiree share for adjusted assets and liabilities. -/
def retireeAssetAllocation (assetShare totalAssets retireeLiabilities totalLiabilities : Nat) : Prop :=
  0 < totalLiabilities ∧ assetShare * totalLiabilities = totalAssets * retireeLiabilities

/-- R-26.2.1, s. 9. Retired classification based on pension receipt on 31 December 2014. -/
def retiredMemberForAct (receivingPlanPensionOnDec31_2014 : Prop) : Prop :=
  receivingPlanPensionOnDec31_2014

/-- R-26.2.1, s. 10. Default equality and consensual 45–50% active-member range. -/
def ordinaryActiveContributionShare (basisPoints : Nat) (agreed : Prop) : Prop :=
  basisPoints = 5000 ∨ (agreed ∧ 4500 ≤ basisPoints ∧ basisPoints ≤ 5000)

/-- R-26.2.1, s. 11. Halfway floor for initial active-member phase-in, in basis points. -/
def phaseInContributionShare (oldShare phaseShare section10Target : Nat) : Prop :=
  oldShare ≤ 3500 ∧ oldShare ≤ section10Target ∧ section10Target + oldShare ≤ 2 * phaseShare

/-- R-26.2.1, s. 12. Stabilization fund start for post-2015 service. -/
def stabilizationFundStart : Nat :=
  20160101

/-- R-26.2.1, s. 13. Ten percent current-service contribution or agreed higher rate. -/
def stabilizationContributionShare (basisPoints : Nat) (higherRateAgreed : Prop) : Prop :=
  basisPoints = 1000 ∨ (1000 < basisPoints ∧ higherRateAgreed)

/-- R-26.2.1, s. 14. Ordinary start or agreed earlier start. -/
def stabilizationPaymentStart (start : Nat) (earlierAgreed : Prop) : Prop :=
  start = 20180101 ∨ (start < 20180101 ∧ earlierAgreed)

/-- R-26.2.1, s. 15. Incorporates pre-2016 adverse-deviation calculation method. -/
def stabilizationTargetProcedure (sameAsPre2016AdverseDeviationMethod : Prop) : Prop :=
  sameAsPre2016AdverseDeviationMethod

/-- R-26.2.1, s. 16. May stop stabilization contribution when the target is reached. -/
def mayCeaseStabilizationContribution (fund target : Nat) : Prop :=
  target ≤ fund

/-- R-26.2.1, s. 17. Section 19-exempt plan must pay stabilization contribution into general account. -/
def stabilizationContributionToGeneralAccount (notRequiredToRestructureUnder19 : Prop) : Prop :=
  notRequiredToRestructureUnder19

/-- R-26.2.1, s. 18. Abolishes the section 60.1 additional benefit for members then active. -/
def additionalPensionBenefitAbolished (activeOnJan1_2016 : Prop) : Prop :=
  activeOnJan1_2016

/-- R-26.2.1, s. 19. Restructuring required above the applicable payroll threshold. -/
def restructuringCostTrigger (cost payroll verifiedLimitBasisPoints : Nat) : Prop :=
  verifiedLimitBasisPoints * payroll < 10000 * cost

/-- R-26.2.1, s. 20. Normal pension accrual rate may change only for post-2015 service. -/
def normalPensionAccrualChangeService (serviceDate : Nat) : Prop :=
  20160101 ≤ serviceDate

/-- R-26.2.1, s. 21. Retiree automatic indexation formula change for pre-2016 service. -/
def retiredIndexationGate (retiredDec31_2015 activeIndexationFormulaAmended proportionalValueEquivalent : Prop) : Prop :=
  retiredDec31_2015 ∧ activeIndexationFormulaAmended ∧ proportionalValueEquivalent

/-- R-26.2.1, s. 22. Separate half-deficiency caps for active and retired members. -/
def deficiencyContributionCaps (activeAssumed retiredAssumed deficiency retiredPortion : Nat) : Prop :=
  2 * activeAssumed + retiredAssumed ≤ deficiency ∧ 2 * retiredAssumed ≤ retiredPortion

/-- R-26.2.1, s. 23. Employer amount barred from consolidation, using uncapped member input. -/
def nonConsolidableEmployerDeficiency (memberAssumed employerAssumed : Nat) : Nat :=
  min memberAssumed employerAssumed

/-- R-26.2.1, s. 24. Minimum retiree notice period for planned automatic indexation amendment. -/
def retireeNoticeMinimumDays (daysBeforeAgreement : Nat) : Prop :=
  60 ≤ daysBeforeAgreement

/-- R-26.2.1, s. 25. Agreed 7.5%-or-higher limit when affected benefits exceed 7.5% of liabilities. -/
def agreedRestructuringLimitGate (benefitsValue activeLiabilities limitBasisPoints : Nat) (partiesAgree : Prop) : Prop :=
  750 * activeLiabilities < 10000 * benefitsValue ∧ 750 ≤ limitBasisPoints ∧ partiesAgree

/-- R-26.2.1, s. 26. Employer shortfall from an agreed section 25 cap. -/
def employerDeficiencyDifference (memberUncapped memberCapped : Nat) : Nat :=
  memberUncapped - memberCapped

/-- R-26.2.1, s. 27. Voluntary amendment before 2018 for exempt plans. -/
def voluntaryAmendmentGate (notRequiredUnder19 agreedUnder20 : Prop) (agreementDate : Nat) : Prop :=
  notRequiredUnder19 ∧ agreedUnder20 ∧ agreementDate < 20180101

/-- R-26.2.1, s. 28. Disapplies R-15.1 sections 20 and 21 to amendments under the division. -/
def supplementalRulesDisapplied (amendmentUnderDivision : Prop) : Prop :=
  amendmentUnderDivision

/-- R-26.2.1, s. 29. Higher additional obligation value controls special amortization payment. -/
def specialAmortizationValue (solvencyValue fundingValue : Nat) : Nat :=
  max solvencyValue fundingValue

/-- R-26.2.1, s. 30. Positive excess after liabilities, relevant reserve and new obligations. -/
def surplusAfterReserves (fundingAssets fundingLiabilities reserve additionalObligations : Nat) : Nat :=
  fundingAssets - (fundingLiabilities + reserve + additionalObligations)

/-- R-26.2.1, s. 31. Applies section 30(2) surplus computation regardless of service period. -/
def priorServiceSurplusMethodForAllPeriods (notRequiredUnder19 : Prop) : Prop :=
  notRequiredUnder19

/-- R-26.2.1, s. 32. Fiscal-rule exception to bar on appropriating surplus to contributions. -/
def surplusForContributionsException (requiredByFiscalRule : Prop) : Prop :=
  requiredByFiscalRule

/-- R-26.2.1, s. 33. Primary qualifying pre-2016 surplus allocation toward ordinary indexation restoration. -/
def firstResumedIndexationAllocation (availableSurplus ordinaryFormulaRestorationCost : Nat) : Nat :=
  min availableSurplus ordinaryFormulaRestorationCost

/-- R-26.2.1, s. 34. Optional pre-2016 surplus appropriation asset threshold. -/
def optionalSurplusThreshold (fundingAssets applicableAdjustedThreshold : Nat) : Prop :=
  applicableAdjustedThreshold ≤ fundingAssets

/-- R-26.2.1, s. 35. Agreement controls post-2015 surplus appropriation. -/
def post2015SurplusAgreementGate (mandatoryRestructuring post2015Service agreedUseAndOrder : Prop) : Prop :=
  mandatoryRestructuring ∧ post2015Service ∧ agreedUseAndOrder

/-- R-26.2.1, s. 36. Employer notice and mandatory negotiation start deadlines. -/
def negotiationNoticeAndStartDates : Nat × Nat :=
  (20160615, 20160630)

/-- R-26.2.1, s. 37. Separately or jointly conducted negotiation subject to ordinary rules. -/
def multipleAssociationNegotiation (multipleAssociations usualRulesFollowed : Prop) : Prop :=
  multipleAssociations ∧ usualRulesFollowed

/-- R-26.2.1, s. 38. Ordinary negotiation target deadline. -/
def negotiatedAgreementDeadline : Nat :=
  20170331

/-- R-26.2.1, s. 39. Recipient of no-agreement notice. -/
def failedNegotiationNoticeRecipient (conciliatorAppointed : Bool) : String :=
  if conciliatorAppointed then "conciliator" else "Minister"

/-- R-26.2.1, s. 40. Either party may request conciliation during negotiations with same-day notice. -/
def conciliationRequestGate (duringNegotiations noticeOtherPartySameDay : Prop) : Prop :=
  duringNegotiations ∧ noticeOtherPartySameDay

/-- R-26.2.1, s. 41. Conciliation leaves negotiation period unchanged. -/
def conciliationPreservesDeadline (ordinaryDeadline : Nat) : Nat :=
  ordinaryDeadline

/-- R-26.2.1, s. 42. Mandatory attendance at conciliation meetings. -/
def conciliationAttendanceRequired (convenedByConciliator : Prop) : Prop :=
  convenedByConciliator

/-- R-26.2.1, s. 43. Conciliator reports full agreement to Minister and parties. -/
def reportFullAgreement (allSubmittedMattersAgreed : Prop) : Prop :=
  allSubmittedMattersAgreed

/-- R-26.2.1, s. 44. Conciliator report trigger and simultaneous copy to Minister. -/
def reportOutstandingMatters (periodExpired conciliationClearlyWillFail : Prop) : Prop :=
  periodExpired ∨ conciliationClearlyWillFail

/-- R-26.2.1, s. 45. Ordinary mandatory arbitration trigger and possible earlier appointment. -/
def arbitratorAppointmentTrigger (periodExpired agreementSent jointRequest receivedConciliationReport : Prop) : Prop :=
  (periodExpired ∧ ¬ agreementSent) ∨ (¬ periodExpired ∧ (jointRequest ∨ receivedConciliationReport))

/-- R-26.2.1, s. 46. Joint selection from list within ten days of referral notice. -/
def jointArbitratorChoiceGate (fromLabourCodeList jointChoice : Prop) (daysAfterNotice : Nat) : Prop :=
  fromLabourCodeList ∧ jointChoice ∧ daysAfterNotice ≤ 10

/-- R-26.2.1, s. 47. Default assessor assistance, subject to timely contrary agreement. -/
def assessorsRequired (contraryAgreementWithin15Days : Prop) : Prop :=
  ¬ contraryAgreementWithin15Days

/-- R-26.2.1, s. 48. Each party pays its own assessor's costs and fees. -/
def ownAssessorCosts (ownAssessor : Prop) : Prop :=
  ownAssessor

/-- R-26.2.1, s. 49. Cost allocation for expert witnesses by who called them. -/
def witnessCostBearer (summonedByArbitrator : Bool) : String :=
  if summonedByArbitrator then "parties" else "party calling expert"

/-- R-26.2.1, s. 50. Arbitral decision deadline. -/
def arbitralDecisionDeadline : Nat :=
  20171231

end QuebecLaw.UniversityPensionRestructuring.Provisions001To050
