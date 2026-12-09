namespace QuebecLaw.CourtsOfJustice.JudicialBenefitsDutiesAndSittings

/-- Section 121. Reimbursement of approved duties expenses within allowance, with voucher and personal expenses excluded. -/
def judicialExpenseReimbursable
    (voucher providedWithinOrderedAllowance incidentalToDuties approved personalExpense : Prop) : Prop :=
  voucher ∧ providedWithinOrderedAllowance ∧ incidentalToDuties ∧ approved ∧ ¬ personalExpense

/-- Section 121.1. Working residence allowance for qualifying appointees residing outside Québec City and nearby area at appointment. -/
def workingResidenceAllowanceEntitled
    (appointedChiefOrSeniorAssociate livedOutsideQuebecCityAndImmediateVicinity atTimeWithinOfficeTerm : Prop) : Prop :=
  appointedChiefOrSeniorAssociate ∧ livedOutsideQuebecCityAndImmediateVicinity ∧ atTimeWithinOfficeTerm

/-- Section 122. Caps annual supplementary benefit when first payable by eligible salary less pension then payable. -/
def supplementaryBenefitWithinCap
    (annualBenefit highestEligibleAnnualSalary annualPensionAtPayability : Nat) : Prop :=
  annualBenefit ≤ highestEligibleAnnualSalary - annualPensionAtPayability

/-- Section 122.0.0.1. Government must at least match annual judge contributions when fund is designated. -/
def annualGovernmentContributionSufficient
    (fundDetermined : Prop) (judgeContributions governmentContribution : Nat) : Prop :=
  fundDetermined → judgeContributions ≤ governmentContribution

/-- Section 122.0.1. Chief judge may grant unpaid or deferred-pay leave on application when consistent with justice administration. -/
def leaveAvailable
    (judgeApplied properAdministrationOfJustice : Prop) : Prop :=
  judgeApplied ∧ properAdministrationOfJustice

/-- Section 122.1. Covered marriage or civil union accruals enter family patrimony. -/
def supplementaryBenefitsEnterPatrimony
    (accruedUnderCoveredPlan accruedDuringMarriageOrCivilUnion : Prop) : Prop :=
  accruedUnderCoveredPlan ∧ accruedDuringMarriageOrCivilUnion

/-- Section 122.2. Plan application dispute may be arbitrated within a year. -/
def supplementaryPlanArbitrationAvailable
    (difficultyApplyingPlan withinOneYear : Prop) : Prop :=
  difficultyApplyingPlan ∧ withinOneYear

/-- Section 122.3. Retraite Québec procures valuation for Minister at least every three years. -/
def actuarialValuationTimely
    (noMoreThanThreeCalendarYears : Prop) : Prop :=
  noMoreThanThreeCalendarYears

/-- Section 122.4. Covered Government order requires compliance with Part VI.4. -/
def governmentOrderAllowed
    (orderWithinSections115To122Point2 compliedWithPartVI4 : Prop) : Prop :=
  orderWithinSections115To122Point2 ∧ compliedWithPartVI4

/-- Section 123. Covered order takes effect on Gazette publication or an earlier or later date fixed in it. -/
def orderEffectiveDate (gazettePublication : Nat) (specifiedDate : Option Nat) : Nat :=
  specifiedDate.getD gazettePublication

/-- Section 127. Supplementary benefits may be funded from Consolidated Revenue Fund or designated section 122 fund. -/
def supplementaryBenefitsFunding
    (consolidatedRevenueFund designatedSupplementaryFund : Prop) : Prop :=
  consolidatedRevenueFund ∨ designatedSupplementaryFund

/-- Section 128. Judges are ex officio justices of the peace throughout Québec. -/
def judgeHasExOfficioPeaceJurisdiction
    (judgeUnderSubdivision : Prop) : Prop :=
  judgeUnderSubdivision

/-- Section 129. Exclusive office incompatible with directing or managing a body or commercial activities, subject to statutory exceptions. -/
def judicialExclusivitySatisfied
    (actsAsDirectorOrManager conductsCommercialActivities authorizedException : Prop) : Prop :=
  (actsAsDirectorOrManager ∨ conductsCommercialActivities) → authorizedException

/-- Section 130. Arbitrator or arbitration-body role requires consultation and prior ministerial authorization. -/
def arbitratorRolePermitted
    (chiefJudgeConsulted ministerAuthorizedInAdvance : Prop) : Prop :=
  chiefJudgeConsulted ∧ ministerAuthorizedInAdvance

/-- Section 131. Part-time coroner appointment after consultations under Coroners Act section 7. -/
def partTimeCoronerAppointmentAvailable
    (chiefJudgeConsulted justiceMinisterConsulted publicSecurityMinisterAppointed compliesWithCoronersAct : Prop) : Prop :=
  chiefJudgeConsulted ∧ justiceMinisterConsulted ∧ publicSecurityMinisterAppointed ∧ compliesWithCoronersAct

/-- Section 132. Government mandate by order after chief judge consultation. -/
def governmentMandateAvailable
    (orderedByGovernment chiefJudgeConsulted : Prop) : Prop :=
  orderedByGovernment ∧ chiefJudgeConsulted

/-- Section 133. Governor General in Council mandate requires prior Québec Government authorization. -/
def federalMandateAvailable
    (governorGeneralInCouncilMandate quebecGovernmentPreauthorized : Prop) : Prop :=
  governorGeneralInCouncilMandate ∧ quebecGovernmentPreauthorized

/-- Section 134. Teaching, including remunerated teaching, requires written chief judge consent. -/
def teachingPermitted
    (writtenChiefJudgeConsent : Prop) : Prop :=
  writtenChiefJudgeConsent

/-- Section 135. Default of one judge presiding in a division or Unified Family Tribunal sitting. -/
def sittingPresiderCountSatisfied
    (presidingJudges : Nat) (lawProvidesOtherwise : Prop) : Prop :=
  lawProvidesOtherwise ∨ presidingJudges = 1

/-- Section 136. Court may sit on working days subject to article 82. -/
def workingDaySittingPermitted
    (workingDay article82Satisfied : Prop) : Prop :=
  workingDay ∧ article82Satisfied

/-- Section 137. Chief judge fixes division, Family Tribunal and district dates with coordinating judges. -/
def sittingDatesFixedProperly
    (chiefJudgeSets coordinatingJudgesCooperate : Prop) : Prop :=
  chiefJudgeSets ∧ coordinatingJudgesCooperate

/-- Section 138. Minister fixes chief place sitting site and may order additional locations. -/
def districtSittingPlaceAuthorized
    (atMinisterFixedChiefPlace additionalMinisterOrderedPlace : Prop) : Prop :=
  atMinisterFixedChiefPlace ∨ additionalMinisterOrderedPlace

/-- Section 139. Clerks and deputy clerks selected from Public Service Act appointees. -/
def courtClerkSelectionEligible
    (appointedUnderPublicServiceAct : Prop) : Prop :=
  appointedUnderPublicServiceAct

end QuebecLaw.CourtsOfJustice.JudicialBenefitsDutiesAndSittings
