import QuebecLaw.Obligations.MaritimeCarriageLiability

namespace QuebecLaw.Obligations

inductive MaritimeHandlingOperation where
  | loading
  | discharge
  | necessaryBeforeOrAfter
  | other
  deriving Repr, DecidableEq

def article2080CoreHandlingDuty : MaritimeHandlingOperation → Bool
  | .other => false
  | _ => true

def article2080ReceiptAsDeclaredPresumed (withinHandlingActivities : Bool) : Bool :=
  withinHandlingActivities

def article2081HasActionAgainstHandlingContractor (claimantHiredContractor : Bool) : Bool :=
  claimantHiredContractor

/-- For the listed additional reception, tally, custody and delivery services. -/
def article2082AdditionalServiceDue (agreed consistentWithPortCustom : Bool) : Bool :=
  agreed || consistentWithPortCustom

def article2083HandlingDefence
    (cause : MaritimeCarrierLossCause) (plaintiffProvedContractorOrSubordinateFault : Bool) :
    Bool :=
  article2072CarrierDefence cause && !plaintiffProvedContractorOrSubordinateFault

def article2083HandlingLimit
    (regulatedLimit : Nat) (contractorFraud notifiedOfValueDeclaration : Bool) : Option Nat :=
  if contractorFraud || notifiedOfValueDeclaration then none else some regulatedLimit

structure HandlingClauseFacts where
  invokedAgainstShipperOrReceiver : Bool
  relievesLiability : Bool
  shiftsContractorBurden : Bool
  setsBelowRegulatedLimit : Bool
  assignsInsuranceBenefit : Bool
  deriving Repr

def HandlingClauseFacts.article2084Inopposable (facts : HandlingClauseFacts) : Bool :=
  facts.invokedAgainstShipperOrReceiver &&
    (facts.relievesLiability || facts.shiftsContractorBurden ||
      facts.setsBelowRegulatedLimit || facts.assignsInsuranceBenefit)

end QuebecLaw.Obligations
