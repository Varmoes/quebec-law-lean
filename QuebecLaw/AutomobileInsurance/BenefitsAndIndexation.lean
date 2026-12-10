namespace QuebecLaw.AutomobileInsurance.BenefitsAndIndexation

/-- Section 63. Models the greater-of formula in base dollars. -/
def spouseIndemnityBase
    (day181GrossIncome : Nat) : Nat :=
  max (5 * day181GrossIncome) 148605

/-- Section 66. Models the non-spouse dependant route and posthumous child deeming. -/
def qualifiesForDependantIndemnity
    (dependantAtDeath otherThanSpouse posthumousChild : Prop) : Prop :=
  (dependantAtDeath ∧ otherThanSpouse) ∨ posthumousChild

/-- Section 67. Models the condition for the additional base indemnity of $16,500. -/
def qualifiesForDisabilitySupplement
    (qualifiesUnder66 disabledAtDeath : Prop) : Prop :=
  qualifiesUnder66 ∧ disabledAtDeath

/-- Section 68. Models entitlement to share the section 63 equivalent. -/
def qualifiesForAdditionalDependantShare
    (noSpouseAtDeath dependantUnderSection2Paragraph3Or4 : Prop) : Prop :=
  noSpouseAtDeath ∧ dependantUnderSection2Paragraph3Or4

/-- Section 69. Models when the $40,000 base indemnity goes to the succession. -/
def successionEntitledToParentOrAdultIndemnity
    (noDependants minor bothParentsDeceased successionTakenByState : Prop) : Prop :=
  noDependants ∧ (minor → bothParentsDeceased) ∧ ¬ successionTakenByState

/-- Section 70. Models the statutory base minimum for funeral expenses. -/
def funeralBenefitBaseConforms
    (regulatedAmount : Nat) : Prop :=
  7500 ≤ regulatedAmount

/-- Section 71. Models the application gate and maximum periodic payment period. -/
def mayPayDependantInInstalments
    (years : Nat) (entitledDependant applied : Prop) : Prop :=
  entitledDependant ∧ applied ∧ years ≤ 20

/-- Section 73. Models the printed lump-sum cap. -/
def nonPecuniaryBaseCapComplies
    (baseAmount : Nat) : Prop :=
  baseAmount ≤ 175000

/-- Section 74. Models the death-within-24-hours exclusion in the non-pecuniary division. -/
def nonPecuniaryIndemnityExcluded
    (hoursAfterAccident : Nat) : Prop :=
  hoursAfterAccident ≤ 24

/-- Section 75. Models the temporal scope for the regulated bodily injury amount. -/
def regulatedBodilyInjuryBasisApplies
    (moreThan24Hours within12Months : Prop) : Prop :=
  moreThan24Hours ∧ within12Months

/-- Section 76. Models which date determines the amount basis. -/
def usesAmountsInForceAtDecision
    (inForceAtDecisionDate : Prop) : Prop :=
  inForceAtDecisionDate

/-- Section 79. Models medical-condition alternatives using verified facts. -/
def qualifiesForHomeAssistance
    (accidentCausedCondition needsContinualAttendance cannotSelfCare
    cannotPerformEssentialActivitiesUnaided : Prop) : Prop :=
  accidentCausedCondition ∧ (needsContinualAttendance ∨ cannotSelfCare ∨
    cannotPerformEssentialActivitiesUnaided)

/-- Section 80. Models printed weekly indemnity floors by count. -/
def careIndemnityWeeklyFloor
    (numberCaredFor : Nat) : Option Nat :=
  match numberCaredFor with
  | 0 => none
  | 1 => some 474
  | 2 => some 532
  | 3 => some 587
  | _ => some 647

/-- Section 80.1. Models the income replacement priority rule where the sections overlap. -/
def incomeReplacementTakesPriority
    (section80Applies section24_1Applies hypotheticalFullTimeOrTemporaryEmployment : Prop) :
    Prop :=
  section80Applies ∧ section24_1Applies ∧ hypotheticalFullTimeOrTemporaryEmployment

/-- Section 82. Models timing and eligibility of the election. -/
def mayElectAlternativeIndemnity
    (daysFollowingAccident : Nat) (coveredBy80 : Prop) : Prop :=
  181 ≤ daysFollowingAccident ∧ coveredBy80

/-- Section 83. Models initial entitlement, the bar against simultaneous section 80 payments and spousal availability. -/
def qualifiesForInitialCareExpenseReimbursement
    (accidentCausedInability coveredCareRecipient receivesSection80 spouseExists
    spouseUnavailableForStatutoryReason : Prop) : Prop :=
  accidentCausedInability ∧ coveredCareRecipient ∧ ¬ receivesSection80 ∧ (spouseExists →
    spouseUnavailableForStatutoryReason)

/-- Section 83.1. Models the temporal window, printed weekly cap and replacement expense conditions. -/
def familyEnterpriseWeeklyExpenseWithinBaseCap
    (daysFollowingAccident weeklyExpense : Nat) (unpaidFamilyWorker
    accidentPreventsRegularDuties replacementWorkforceExpense vouched : Prop) : Prop :=
  0 < daysFollowingAccident ∧ daysFollowingAccident ≤ 180 ∧ weeklyExpense ≤ 500 ∧
    unpaidFamilyWorker ∧ accidentPreventsRegularDuties ∧ replacementWorkforceExpense ∧ vouched

/-- Section 83.2. Models threshold entitlement to qualifying uncovered expenses. -/
def qualifiesForExpenseReimbursement
    (causedByAccident regulatedConditionsMet qualifyingExpense alreadyCoveredBySocialSecurity :
    Prop) : Prop :=
  causedByAccident ∧ regulatedConditionsMet ∧ qualifyingExpense ∧ ¬
    alreadyCoveredBySocialSecurity

/-- Section 83.3. Models the reimbursement route for another payer. -/
def thirdPartyQualifiesForReimbursement
    (paidOnVictimsBehalf expenseQualifiesUnder83_2 : Prop) : Prop :=
  paidOnVictimsBehalf ∧ expenseQualifiesUnder83_2

/-- Section 83.4. Models the prohibition on excluding such expenses from social security coverage. -/
def socialSecurityExclusionBarApplies
    (expenseIncurredByOrForVictim : Prop) : Prop :=
  expenseIncurredByOrForVictim

end QuebecLaw.AutomobileInsurance.BenefitsAndIndexation
