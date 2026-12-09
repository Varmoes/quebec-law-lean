namespace QuebecLaw.AdministrativeLabourTribunal.CommissionAndTribunalTransitions

/-- Dates use YYYYMMDD encoding for valid civil dates. -/
def transitionDate : Nat := 20160101
def lastPreTransitionDay : Nat := 20151231

inductive PredecessorCommission where
  | occupationalHealthAndSafety | labourStandards | payEquity
  deriving DecidableEq

/-- Section 240: the transfer and credit both apply to the accumulated surplus. -/
def compliantSurplusDisposition (labourStandardsAccumulatedSurplus paidIntoConsolidatedRevenueFund
    creditedAsGenerationsFundSection4Revenue : Prop) : Prop :=
  labourStandardsAccumulatedSurplus →
    paidIntoConsolidatedRevenueFund ∧ creditedAsGenerationsFundSection4Revenue

/-- Section 241: earlier tenders keep the rules applicable when they began. -/
def tenderContinuesUnderInitiationRules (commission : PredecessorCommission)
    (initiationDate : Nat) : Prop :=
  commission = .occupationalHealthAndSafety ∧ initiationDate < transitionDate

/-- Section 242: a contract in progress on the transition date continues under CNESST rules. -/
def contractContinuesUnderCNESSTRules (inProgressAtTransition : Prop) : Prop :=
  inProgressAtTransition

def cnesstRulePrevailsOverContract (inProgressAtTransition incompatible : Prop) : Prop :=
  contractContinuesUnderCNESSTRules inProgressAtTransition ∧ incompatible

/-- Section 243: pending pay equity matters are continued before the successor. -/
def matterContinuesBeforeCNESST (commission : PredecessorCommission) (pending : Prop) : Prop :=
  commission = .payEquity ∧ pending

/-- Section 244: CNESST becomes a party without continuance of suit. -/
def cnesstSubstitutesAsParty (commission : PredecessorCommission) (commissionWasParty : Prop) :
    Prop :=
  (commission = .payEquity ∨ commission = .labourStandards) ∧ commissionWasParty

/-- Section 245: deem external regulations of these two bodies to have been made by CNESST. -/
def instrumentDeemedMadeByCNESST (commission : PredecessorCommission)
    (regulationOrBylaw internalBylaw : Prop) : Prop :=
  (commission = .payEquity ∨ commission = .labourStandards) ∧ regulationOrBylaw ∧ ¬internalBylaw

/-- The roles named by sections 246–248 and 250–254. -/
inductive CommissionOffice where
  | healthSafetyDirector | healthSafetyChairAndCEO | healthSafetyViceChair
  | labourStandardsDirector | labourStandardsChairAndDirectorGeneral | labourStandardsViceChair
  | payEquityPresident | payEquityNonPresidentMember
  deriving DecidableEq

def commissionTermEndsOn (_office : CommissionOffice) : Nat := lastPreTransitionDay

inductive DepartureTerms where
  | allowanceOnly | termsOfInstrument | unspecifiedByProvision
  deriving DecidableEq

def commissionDepartureTerms : CommissionOffice → DepartureTerms
  | .healthSafetyChairAndCEO | .healthSafetyViceChair | .labourStandardsViceChair
  | .payEquityNonPresidentMember => .allowanceOnly
  | .labourStandardsChairAndDirectorGeneral => .termsOfInstrument
  | .healthSafetyDirector | .labourStandardsDirector | .payEquityPresident =>
    .unspecifiedByProvision

def reintegratedUnderAppointmentInstrument : CommissionOffice → Bool
  | .healthSafetyViceChair | .payEquityPresident => true
  | _ => false

/-- Section 249: the first CNESST chair's transition-date appointment is excepted. -/
def appointmentExceptedFromSection141SecondParagraph (appointmentOfCNESSTChair : Prop)
    (takesOfficeOn : Nat) : Prop :=
  appointmentOfCNESSTChair ∧ takesOfficeOn = transitionDate

inductive PredecessorTribunal where
  | employmentInjuries | labourRelations
  deriving DecidableEq

inductive SuccessorEffect where
  | institutionalReplacement | acquisitionOfRights | assumptionOfObligations
  deriving DecidableEq

/-- Section 255: the Administrative Labour Tribunal succeeds both former tribunals. -/
def tribunalSuccessorEffects (_tribunal : PredecessorTribunal) : List SuccessorEffect :=
  [.institutionalReplacement, .acquisitionOfRights, .assumptionOfObligations]

inductive LegacyFundComponent where
  | assets | liabilities
  deriving DecidableEq

/-- Section 256: the section 97 Fund receives both components from each legacy fund. -/
def legacyComponentsTransferredToSection97Fund (_source : PredecessorTribunal) :
    List LegacyFundComponent := [.assets, .liabilities]

structure FundBalances where
  expenditures : Nat
  investments : Nat
  deriving DecidableEq

/-- Section 257: for the fiscal year in progress, sum like balances unless Parliament already approved. -/
def transitionalApprovedEstimates (inProgressFiscalYear parliamentAlreadyApproved : Bool)
    (injuries relations : FundBalances) : Option FundBalances :=
  if inProgressFiscalYear && !parliamentAlreadyApproved then
    some ⟨injuries.expenditures + relations.expenditures,
      injuries.investments + relations.investments⟩
  else none

/-- Section 258: former commissioners serve as Tribunal members for the unexpired portion. -/
def continuingMemberTerm (_source : PredecessorTribunal) (unexpiredTermUnits : Nat) : Nat :=
  unexpiredTermUnits

def ordinaryMemberQualificationsExcused (enteredUnderSection258 remainsMember : Prop) : Prop :=
  enteredUnderSection258 ∧ remainsMember

def ohsAdvocateOrNotaryQualificationExcused (source : PredecessorTribunal)
    (enteredUnderSection258 remainsMember : Prop) : Prop :=
  source = .employmentInjuries ∧
    ordinaryMemberQualificationsExcused enteredUnderSection258 remainsMember

inductive LegacyTribunalAdministrativeOffice where
  | president | vicePresident

/-- Section 259: administrative offices end independently of the underlying member term. -/
def administrativeOfficeEndsOn (_source : PredecessorTribunal)
    (_office : LegacyTribunalAdministrativeOffice) : Nat := lastPreTransitionDay

end QuebecLaw.AdministrativeLabourTribunal.CommissionAndTribunalTransitions
