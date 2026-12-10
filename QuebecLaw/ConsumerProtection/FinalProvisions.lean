namespace QuebecLaw.ConsumerProtection.FinalProvisions

inductive PermitDisposition
  | continuesUnderPredecessor | renewalUnderCurrentAct | outsideTransition
  deriving DecidableEq

def predecessorPermitDisposition (issuedUnderP40 expiredUnderPredecessor : Bool) :
    PermitDisposition :=
  if !issuedUnderP40 then .outsideTransition
  else if expiredUnderPredecessor then .renewalUnderCurrentAct
  else .continuesUnderPredecessor

def predecessorRegulationContinues (madeByGovernmentUnderP40 consistentWithCurrentAct repealed
    amendedOrReplacedUnderCurrentAct : Bool) : Bool :=
  madeByGovernmentUnderP40 && consistentWithCurrentAct && !repealed &&
    !amendedOrReplacedUnderCurrentAct

inductive PredecessorMatter
  | institutedProceeding | committedOffence | runningPrescription
  deriving DecidableEq

inductive ContinuedUnderP40
  | proceedingContinues | offenceProsecuted | prescriptionCompleted
  deriving DecidableEq

def continuationUnderP40 (beganUnderPredecessor : Bool) (matter : PredecessorMatter) :
    Option ContinuedUnderP40 :=
  if beganUnderPredecessor then
    some (match matter with
      | .institutedProceeding => .proceedingContinues
      | .committedOffence => .offenceProsecuted
      | .runningPrescription => .prescriptionCompleted)
  else none

inductive Appropriation
  | alreadyAllocatedUnderP40 | supplementary1978_1979 | fiscal1979_1980 | laterFiscalYear

inductive FundingSource
  | transferredAllocation | consolidatedRevenueFund | annualParliamentaryGrant
  deriving DecidableEq

def fundingSource : Appropriation → FundingSource
  | .alreadyAllocatedUnderP40 => .transferredAllocation
  | .supplementary1978_1979 | .fiscal1979_1980 => .consolidatedRevenueFund
  | .laterFiscalYear => .annualParliamentaryGrant

/-- The dates are those actually fixed by the applicable proclamations. -/
def commencementDate (excludedByInitialProclamation : Bool)
    (initialProclamation laterProclamation : Option Nat) : Option Nat :=
  if excludedByInitialProclamation then laterProclamation else initialProclamation

def inForceUnderProclamation (day : Nat) (fixedCommencement : Option Nat) : Bool :=
  fixedCommencement.any fun commencement => decide (commencement ≤ day)

end QuebecLaw.ConsumerProtection.FinalProvisions
