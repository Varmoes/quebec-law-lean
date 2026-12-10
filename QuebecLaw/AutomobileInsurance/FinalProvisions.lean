namespace QuebecLaw.AutomobileInsurance.FinalProvisions

inductive FineRecipient
  | financialMarketsAuthority
  deriving DecidableEq

def fineRecipientUnder193_2 (courtImposedFine authorityTookCharge : Bool) : Option FineRecipient :=
  if courtImposedFine && authorityTookCharge then some .financialMarketsAuthority else none

/-- Section 193.3 uses two clocks. Calendar findings are passed separately. -/
def prosecutionWithinSection193_3 (offenceSection : Nat) (withinThreeYearsOfOpening
    noMoreThanFiveYearsSinceOffence : Bool) : Bool :=
  177 ≤ offenceSection && offenceSection ≤ 181 &&
    withinThreeYearsOfOpening && noMoreThanFiveYearsSinceOffence

def openingDateConclusivelyProved (secretaryCertificate contraryEvidence : Bool) : Bool :=
  secretaryCertificate && !contraryEvidence

/-- Operative paragraph labels in the archived wording of section 195. -/
def operativeSocietePowers : List String :=
  ["1", "2", "3", "4", "4.1", "5", "6", "7", "8", "9", "9.1", "9.2", "10", "11",
   "11.1", "12", "15", "16", "17", "18", "18.1", "19", "20", "21", "23", "24", "25",
   "27", "27.1", "28", "29", "30", "31", "32", "33", "34", "35", "36"]

def regulationWithinSocietePower (withinApplicableScope : Bool) (paragraph : String) : Bool :=
  withinApplicableScope && operativeSocietePowers.contains paragraph

inductive ContributionRegulationSubject
  | axleOrNetMass | reimbursement
  deriving DecidableEq

def contributionRegulationSubject (registrationOrSection31_1Contribution
    reimbursementUnderListedSections : Bool) (subject : ContributionRegulationSubject) : Bool :=
  match subject with
  | .axleOrNetMass => registrationOrSection31_1Contribution
  | .reimbursement => reimbursementUnderListedSections

inductive GovernmentPower
  | otherwiseDelegated | automobileDefinition | ownerExemption | residentDefinition
  deriving DecidableEq

def governmentPowerUnder196 (power : GovernmentPower) (titleTwo : Bool)
    (fitsDelegationOrOwnerExemption : Bool) : Bool :=
  match power with
  | .automobileDefinition | .residentDefinition => !titleTwo
  | .otherwiseDelegated | .ownerExemption => fitsDelegationOrOwnerExemption

inductive SocieteRegulationBasis
  | sections151Through151_3_1 | section195 (paragraph : Nat) | section195_1 | other
  deriving DecidableEq

def governmentApprovalRequired : SocieteRegulationBasis → Bool
  | .sections151Through151_3_1 | .section195_1 => false
  | .section195 paragraph => paragraph != 31 && paragraph != 32
  | .other => true

def predecessorInsuranceDeemedSufficient (provedContractWithInsurer
    contractedBeforeMarch1978 stillInForce : Bool) : Bool :=
  provedContractWithInsurer && contractedBeforeMarch1978 && stillInForce

def existingPolicyObligationsChange (policyInForce withinActLimits : Bool) : Bool :=
  policyInForce && withinActLimits

def adjustmentRequired (policyInForce insurerObligationsReduced : Bool) : Bool :=
  policyInForce && insurerObligationsReduced

def advancePremiumRefundRequired (adjustmentDue premiumPaidInAdvance
    creditAcceptedWithinThreeMonths : Bool) : Bool :=
  adjustmentDue && premiumPaidInAdvance && !creditAcceptedWithinThreeMonths

def formerSuspensionCancelled (section22Suspension imposedBeforeMarch1978
    onOrAfterMarch1978 : Bool) : Bool :=
  section22Suspension && imposedBeforeMarch1978 && onOrAfterMarch1978

def initialBoardSize : Nat := 13

def initialBoardTermYears : Nat := 1

def initialDirectorsMustCallElectionMeeting (initialDirector beforeExpiryOfTerm : Bool) : Bool :=
  initialDirector && beforeExpiryOfTerm

def contributionAlterationAuthorized (amountInForceApril23_1985 governmentApproved : Bool) :
    Bool :=
  amountInForceApril23_1985 && governmentApproved

def contributionAlterationApplies (onOrAfterApril24_1985 priorRenewalNotice
    paidBeforeJune16_1985 : Bool) : Bool :=
  onOrAfterApril24_1985 && !(priorRenewalNotice && paidBeforeJune16_1985)

def regulation202_2ExemptFromApproval (underFormer195_n firstRegulationAfterMay26_1986 :
    Bool) : Bool :=
  underFormer195_n && firstRegulationAfterMay26_1986

def actAppliesToGovernment : Bool := true

inductive AdministrationTopic
  | titleVI | titleVII | sections193_1Through193_3 | other
  deriving DecidableEq

inductive Minister
  | transport | finance
  deriving DecidableEq

def responsibleMinister : AdministrationTopic → Minister
  | .titleVI | .titleVII | .sections193_1Through193_3 => .finance
  | .other => .transport

end QuebecLaw.AutomobileInsurance.FinalProvisions
