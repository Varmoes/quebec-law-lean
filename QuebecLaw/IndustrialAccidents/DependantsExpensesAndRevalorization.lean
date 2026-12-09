namespace QuebecLaw.IndustrialAccidents.DependantsExpensesAndRevalorization

def section102MonthlyIndemnity (childMinorAtDeath stillMinor : Bool) : Option Nat :=
  if childMinorAtDeath && stillMinor then some 250 else none

def section102LumpSumAtMajority
    (childMinorAtDeath newlyOfFullAge studyingFullTimeAtMajority : Bool) : Option Nat :=
  if childMinorAtDeath && newlyOfFullAge && studyingFullTimeAtMajority then some 9000 else none

inductive InvalidityBenefitStatute where
  | thisAct
  | workersCompensationAct
  | automobileInsuranceAct
  | goodCitizenshipAct
  | criminalOffenceVictimAssistanceAct
  deriving DecidableEq

def section103ReplacementLumpSum
    (childMinorAtDeath invalidAtDeath newlyOfFullAge stillInvalidAtMajority : Bool)
    (qualifyingBenefit : Option InvalidityBenefitStatute) : Option Nat :=
  if childMinorAtDeath && invalidAtDeath && newlyOfFullAge && stillInvalidAtMajority then
    some (if qualifyingBenefit.isSome then 9000 else 50000)
  else none

def section104LumpSum (childOfFullAgeAtDeath studyingFullTimeAtDeath : Bool)
    (ageAtDeath : Nat) : Option Nat :=
  if childOfFullAgeAtDeath && studyingFullTimeAtDeath && ageAtDeath < 25 then some 9000 else none

/-- The supplied Schedule II table is indexed by the child's age at the worker's death. -/
def section105LumpSum (childOfFullAgeAtDeath invalidAtDeath studyingFullTimeAtDeath : Bool)
    (ageAtDeath : Nat) (qualifyingBenefit : Option InvalidityBenefitStatute)
    (scheduleIIByAge : Nat → Option Nat) : Option Nat :=
  if childOfFullAgeAtDeath && invalidAtDeath && ageAtDeath < 25 then
    if qualifyingBenefit.isSome then section104LumpSum childOfFullAgeAtDeath studyingFullTimeAtDeath ageAtDeath
    else scheduleIIByAge ageAtDeath
  else none

/-- Amounts in the statute's stated dollar units, with exact fractions deferred to payment rules. -/
inductive IndemnityAmount where
  | dollars (amount : Nat)
  | fractionOfAmount (numerator denominator amount : Nat)
  deriving DecidableEq

def section106LumpSum
    (outsideSections98Through105 supportedOverHalfAtDeath : Bool)
    (ageAtDeath applicableGrossAnnualIncome : Nat) : Option IndemnityAmount :=
  if outsideSections98Through105 && supportedOverHalfAtDeath then
    some (if ageAtDeath < 35 then .dollars 6000 else .fractionOfAmount 3 4 applicableGrossAnnualIncome)
  else none

def section107LumpSum
    (outsideSections98Through105 supportedOverHalfAtDeath invalidAtDeath : Bool)
    (ageAtDeath applicableGrossAnnualIncome : Nat)
    (qualifyingBenefit : Option InvalidityBenefitStatute) (scheduleIIByAge : Nat → Option Nat) :
    Option IndemnityAmount :=
  if outsideSections98Through105 && supportedOverHalfAtDeath && invalidAtDeath then
    if qualifyingBenefit.isSome then
      section106LumpSum outsideSections98Through105 supportedOverHalfAtDeath
        ageAtDeath applicableGrossAnnualIncome
    else (scheduleIIByAge ageAtDeath).map .dollars
  else none

def section108LumpSum (outsideSections98Through107 : Bool)
    (supportNumerator supportDenominator : Nat) : Option Nat :=
  if !outsideSections98Through107 || supportDenominator = 0 ||
      supportDenominator < 2 * supportNumerator then none
  else if supportDenominator ≤ 4 * supportNumerator then some 6000
  else if supportDenominator ≤ 10 * supportNumerator then some 3000
  else none

inductive DeathPaymentRecipient where
  | spouse
  | otherDependants (eachShare : IndemnityAmount)
  deriving DecidableEq

def section109Payment (spouseExists : Bool) (otherDependantCount : Nat) :
    Option DeathPaymentRecipient :=
  if spouseExists then some .spouse
  else if otherDependantCount = 0 then none
  else some (.otherDependants (.fractionOfAmount 1 otherDependantCount 1000))

def section109SpouseIndemnityDollars : Nat := 1000

inductive ParentStatus where
  | entitled
  | deceased
  | deprivedOfParentalAuthority
  deriving DecidableEq

structure ParentIndemnityAllocation where
  firstParent : Nat
  secondParent : Nat
  succession : Nat
  deriving DecidableEq

/-- None leaves the two disqualified-parent case outside the modeled allocation. -/
def section110Payment (diedWithoutDependants stateTakesSuccession : Bool)
    (first second : ParentStatus) : Option ParentIndemnityAllocation :=
  if !diedWithoutDependants then some ⟨0, 0, 0⟩
  else
    match first, second with
    | .entitled, .entitled => some ⟨24587, 24587, 0⟩
    | .entitled, _ => some ⟨49174, 0, 0⟩
    | _, .entitled => some ⟨0, 49174, 0⟩
    | .deceased, .deceased => some ⟨0, 0, if stateTakesSuccession then 0 else 49174⟩
    | _, _ => none

def section111FuneralReimbursement (payerProducedVouchers : Bool) (expense : Nat) : Nat :=
  if payerProducedVouchers then min expense 4599 else 0

def section111BodyTransportReimbursable
    (payerProducedVouchers quebecResidentTransportToFunerariumClosestToHabitualResidence
      transportToOtherPlaceApprovedByCommission : Bool) : Bool :=
  payerProducedVouchers &&
    (quebecResidentTransportToFunerariumClosestToHabitualResidence ||
      transportToOtherPlaceApprovedByCommission)

inductive ClothingDamageBasis where
  | industrialAccident
  | requiredProsthesisOrOrthesis
  deriving DecidableEq

def section112ClothingExpensePerAccidentOrYear
    (employmentInjury vouchers basisEstablished : Bool) (_basis : ClothingDamageBasis)
    (eligibleExpense : Nat) : Nat :=
  if employmentInjury && vouchers && basisEstablished then min eligibleExpense 300 else 0

inductive DamagedAid where
  | eyeglassFrame
  | contactLenses (count : Nat)
  | otherProsthesisOrOrthesis

def section113RepairOrReplacementEligible
    (worker vouchers statutoryProsthesisOrOrthesis unintendedDamageInSuddenUnforeseenWorkOccurrence
      entitledUnderAnotherPlan : Bool) : Bool :=
  worker && vouchers && statutoryProsthesisOrOrthesis &&
    unintendedDamageInSuddenUnforeseenWorkOccurrence && !entitledUnderAnotherPlan

def section113MaximumIndemnity (aid : DamagedAid) (section198_1Amount : Nat) : Nat :=
  match aid with
  | .eyeglassFrame => 125
  | .contactLenses count => 60 * count
  | .otherProsthesisOrOrthesis => section198_1Amount

inductive DamagedPropertyIndemnity where
  | industrialAccidentClothing
  | clothingDamagedByRequiredProsthesisOrOrthesis
  | dentalProsthesis
  | ocularOrthesis
  | otherAid

def section114Deductible : DamagedPropertyIndemnity → Nat
  | .industrialAccidentClothing | .dentalProsthesis | .ocularOrthesis => 25
  | _ => 0

inductive ReimbursableTravelPurpose where
  | receiveCare
  | undergoMedicalExamination
  | participateInRehabilitationMeasure
  | participateInPersonalRehabilitationProgram
  | other
  deriving DecidableEq

def section115TravelAndLivingExpensesEligible (purpose : ReimbursableTravelPurpose)
    (producedVouchers inAccordanceWithPublishedCommissionNorms
      claimantIsWorker requiredAccompanimentByPhysicalCondition : Bool) : Bool :=
  decide (purpose ≠ .other) && producedVouchers && inAccordanceWithPublishedCommissionNorms &&
    (claimantIsWorker || requiredAccompanimentByPhysicalCondition)

def section116RetirementParticipationContinues
    (employmentInjuryCausedSection93Disability planOfferedAtEstablishmentAtTimeOfInjury : Bool) :
    Bool :=
  employmentInjuryCausedSection93Disability && planOfferedAtEstablishmentAtTimeOfInjury

def section116WorkerPaysShare (participationContinues mayRequireContribution : Bool) : Bool :=
  participationContinues && mayRequireContribution

def section116CommissionAssumesEmployerShare
    (participationContinues employerSharePayable employerMustPayUnder235Paragraph1Subparagraph2 :
      Bool) : Bool :=
  participationContinues && employerSharePayable && !employerMustPayUnder235Paragraph1Subparagraph2

inductive RevalorizedGrossIncome where
  | incomeReplacementBasisIncludingSection101
  | commissionAssessmentUnderSection50Paragraph1
  | other
  deriving DecidableEq

def section117RevalorizationDue (income : RevalorizedGrossIncome)
    (onAnniversaryOfInabilityToCarryOnEmployment : Bool) : Bool :=
  decide (income ≠ .other) && onAnniversaryOfInabilityToCarryOnEmployment

end QuebecLaw.IndustrialAccidents.DependantsExpensesAndRevalorization
