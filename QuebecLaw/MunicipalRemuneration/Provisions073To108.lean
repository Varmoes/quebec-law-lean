namespace QuebecLaw.MunicipalRemuneration.Provisions073To108

/-- T-11.001 s. 54. Priority for Chapters II and V over inconsistent provisions in force on the specified date.. -/
def remunerationChaptersTakePrecedence
    (chapterIIOrV conflictingGeneralLawOrSpecialAct inForceOnJune16_1988 : Prop) : Prop :=
  chapterIIOrV ∧ conflictingGeneralLawOrSpecialAct ∧ inForceOnJune16_1988

/-- Rate for a single inhabited population bracket point in thousandths of a dollar. -/
def amountFor1988PopulationBracket (populationPoint : Nat) : Option Nat :=
  if populationPoint = 0 then none
  else if populationPoint ≤ 5000 then some 687
  else if populationPoint ≤ 15000 then some 617
  else if populationPoint ≤ 50000 then some 382
  else if populationPoint ≤ 100000 then some 167
  else if populationPoint ≤ 300000 then some 69
  else some 4

/-- T-11.001 s. 55. 1988 per-inhabitant tariff inputs for computation for 1989, expressed in thousandths of a dollar. -/
def section12PerInhabitantMillidollars
    (fiscalYear bracketPopulationPoint : Nat) : Option Nat := if fiscalYear = 1989 then
      amountFor1988PopulationBracket bracketPopulationPoint else none

/-- T-11.001 s. 56. 1988 maximum excess reference amount for 1989 computation.. -/
def section13MaximumExcessReferenceDollars
    (computationFiscalYear : Nat) : Option Nat := if computationFiscalYear = 1989 then some 1470
      else none

/-- T-11.001 s. 57. 1989 mayor or councillor minimum.. -/
def section16MinimumAnnualRemunerationDollars
    (fiscalYear : Nat) (mayor : Bool) : Option Nat := if fiscalYear = 1989 then some (if mayor then
      2000 else 667) else none

/-- The office categories used in the two paragraphs of s. 58. -/
inductive RemunerationCeilingClass where
  | montrealMayor
  | anotherMayorAtLeast100000
  | montrealUrbanCommunityNonMayorCouncilMember
  | quebecUrbanCommunityNonMayorCouncilMember
  | otherMunicipalCouncilMember
  | montrealUrbanCommunityExecutiveChair
  | quebecUrbanCommunityExecutiveChair

def ceilingByClass (ceilingClass : RemunerationCeilingClass) : Nat :=
  match ceilingClass with
  | .montrealMayor => 93935
  | .anotherMayorAtLeast100000 => 87445
  | .montrealUrbanCommunityNonMayorCouncilMember => 86565
  | .quebecUrbanCommunityNonMayorCouncilMember => 79195
  | .otherMunicipalCouncilMember => 71835
  | .montrealUrbanCommunityExecutiveChair => 86565
  | .quebecUrbanCommunityExecutiveChair => 79195

/-- T-11.001 s. 58. Historical default amounts until a regulation under the applicable enabling provision fixes the amount. -/
def transitionalAnnualRemunerationCeilingDollars
    (ceilingClass : RemunerationCeilingClass) (applicableReplacementRegulationFixesAmount : Bool) :
      Option Nat := if applicableReplacementRegulationFixesAmount then none else some
      (ceilingByClass ceilingClass)

/-- T-11.001 s. 59. Maximum expense allowance for 1988.. -/
def section22ExpenseAllowanceCeilingDollars
    (fiscalYear : Nat) : Option Nat := if fiscalYear = 1988 then some 9215 else none

/-- T-11.001 s. 60. Continued effect for qualifying instruments and deeming under corresponding provision.. -/
def legacyRemunerationInstrumentContinues
    (coveredInstrumentMadeUnderRepealedProvision inForceJune16_1988 repealedOrReplacedUnderAct :
      Prop) : Prop :=
  coveredInstrumentMadeUnderRepealedProvision ∧ inForceJune16_1988 ∧ ¬ repealedOrReplacedUnderAct

/-- T-11.001 s. 61. Reference redirects to corresponding provision. -/
def legacyReferenceRedirected
    (anotherActOrSection60Instrument refersToProvisionRepealedByAct : Prop) : Prop :=
  anotherActOrSection60Instrument ∧ refersToProvisionRepealedByAct

/-- T-11.001 s. 62. Presumptive inclusion, expense component and remainder, with contrary-text or context exception.. -/
def legacyRemunerationIncludesExpenseAllowance
    (legacyProvisionOrInstrumentAmount contextExcludesExpenseIndemnity : Prop) : Prop :=
  legacyProvisionOrInstrumentAmount ∧ ¬ contextExcludesExpenseIndemnity

/-- T-11.001 s. 64. Retains old amount as floor while in office. -/
def legacyPayOrAllowanceProtectionApplies
    (oldAmount currentAmount : Nat) (coveredJune16_1988OfficeAmount continuesInOffice : Prop) : Prop
      :=
  currentAmount < oldAmount ∧ coveredJune16_1988OfficeAmount ∧ continuesInOffice

/-- T-11.001 s. 65. Continues larger 1980 Act expense indemnity while in office, with section 64 re-election rule.. -/
def legacySection115ExpenseAmountMayContinue
    (oldAmount section22Amount : Nat) (entitledUnder1980StatuteS115 continuesInOffice : Prop) : Prop
      :=
  section22Amount < oldAmount ∧ entitledUnder1980StatuteS115 ∧ continuesInOffice

/-- T-11.001 s. 67. Responsible minister named by statute.. -/
def municipalRemunerationAdministrationAssigned (municipalAffairsMinister : Prop) : Prop :=
  municipalAffairsMinister

/-- T-11.001 s. 60. Qualifying instruments are attributed to the corresponding rule. -/
def legacyInstrumentDeemedUnderCorrespondingProvision (instrumentQualifiesUnder60 : Prop) :
    Prop :=
  instrumentQualifiesUnder60

/-- T-11.001 s. 62. The indemnity is the allowance and the balance is remuneration. -/
def legacyRemunerationAllocationComplies
    (total indemnityComponent expenseAllowance remuneration : Nat) : Prop :=
  expenseAllowance = indemnityComponent ∧ total = expenseAllowance + remuneration

/-- T-11.001 ss. 64 and 65. Deemed continuity after a term expires. -/
def legacyRemunerationOfficeContinuityAfterTerm
    (reelectedInFollowingElection requiredOathTimely : Prop) : Prop :=
  reelectedInFollowingElection ∧ requiredOathTimely

end QuebecLaw.MunicipalRemuneration.Provisions073To108
