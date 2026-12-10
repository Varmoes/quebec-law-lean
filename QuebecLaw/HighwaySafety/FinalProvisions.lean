namespace QuebecLaw.HighwaySafety.FinalProvisions

inductive CodeFunction
  | trafficSupervision | offenceProceedings | other

inductive ResponsibleAuthority
  | transportMinister | publicSecurityMinister | attorneyGeneral
  deriving DecidableEq

def responsibleAuthority : CodeFunction → ResponsibleAuthority
  | .trafficSupervision => .publicSecurityMinister
  | .offenceProceedings => .attorneyGeneral
  | .other => .transportMinister

inductive PredecessorCode
  | highwayCode | highwaySafetyCode

/-- Section 651 preserves specified documents issued under the two predecessor codes. -/
inductive Document
  | licence | permit | certificate | registrationPlate | dealerLicence

def deemedIssuedUnderCurrentCode (predecessor : PredecessorCode) (document : Document) : Bool :=
  match predecessor, document with
  | .highwaySafetyCode, _ | .highwayCode, .dealerLicence => true
  | _, _ => false

def convertsToMopedLicence (proficiencyCertificateIssuedUnderC24_1 : Bool) : Bool :=
  proficiencyCertificateIssuedUnderC24_1

inductive FormerOffence
  | section142 | section142_1 | section142_2 | section142_3 | other
  deriving DecidableEq

/-- Section 653 creates a deeming rule for section 204 only. -/
def formerConvictionCountsFor204 (formerOffence : FormerOffence) (convicted : Bool) : Bool :=
  formerOffence != .other && convicted

def priorDemeritPointsCount (beforeDecember1987 attributableToOffence
    licenceCancellationOrRightSuspension : Bool) : Bool :=
  beforeDecember1987 && attributableToOffence && licenceCancellationOrRightSuspension

def predecessorReferenceRedirected (inActOrStatutoryInstrument refersToPredecessor : Bool) :
    Bool :=
  inActOrStatutoryInstrument && refersToPredecessor

def predecessorAgreementContinues (eligibleGovernmentParty madeUnderPredecessor
    compatibleWithCurrentCode : Bool) : Bool :=
  eligibleGovernmentParty && madeUnderPredecessor && compatibleWithCurrentCode

/-- Section 657 caps the applicable exemption duration at two years after December 18, 1986. -/
def medicalExemptionEnd (twoYearEnd : Nat) (earlierStatedEnd : Option Nat) : Nat :=
  min twoYearEnd (earlierStatedEnd.getD twoYearEnd)

def backSeatObligationApplies (backSeatPassenger : Bool) (dateYYYYMMDD : Nat) : Bool :=
  backSeatPassenger && dateYYYYMMDD ≥ 19900101

def chiefJudgePensionRightsRetained (provincialJudge tribunalPresidentOnJune1_1982
    judgeOrWidow : Bool) : Bool :=
  provincialJudge && tribunalPresidentOnJune1_1982 && judgeOrWidow

def predecessorRegulationContinues (madeUnderPredecessor replacedUnderCurrentCode
    repealedUnderCurrentCode : Bool) : Bool :=
  madeUnderPredecessor && !replacedUnderCurrentCode && !repealedUnderCurrentCode

inductive PredecessorDisposition
  | replaced | repealed | awaitingTransition
  deriving DecidableEq

def predecessorDisposition (replacementInEffectUnderOrder repealDateReached : Bool) :
    PredecessorDisposition :=
  if replacementInEffectUnderOrder then .replaced
  else if repealDateReached then .repealed
  else .awaitingTransition

inductive SourcePart
  | wholeSection (number : Nat)
  | paragraph (sectionNumber ordinal : Nat)
  deriving DecidableEq

def retroactiveToSeptember1985 : SourcePart → Bool
  | .wholeSection number => number == 662 || number == 663
  | .paragraph 618 ordinal => 8 ≤ ordinal && ordinal ≤ 12
  | .paragraph 619 ordinal =>
    (10 ≤ ordinal && ordinal ≤ 16) || (18 ≤ ordinal && ordinal ≤ 20) || ordinal == 22
  | .paragraph 624 ordinal => ordinal == 1 || ordinal == 2
  | .paragraph number _ => number == 662 || number == 663

end QuebecLaw.HighwaySafety.FinalProvisions
