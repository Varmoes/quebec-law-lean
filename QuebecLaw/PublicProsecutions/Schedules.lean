namespace QuebecLaw.PublicProsecutions.Schedules

inductive Office
  | director | deputyDirector | prosecutingAttorney
  deriving DecidableEq

/-- The two schedules specify distinct offices and common substantive undertakings. -/
def oathSchedule : Office → Nat
  | .director | .deputyDirector => 1
  | .prosecutingAttorney => 2

structure Oath where
  office : Office
  sworn : Bool
  signed : Bool
  honest : Bool
  objective : Bool
  impartial : Bool
  just : Bool
  refusesUnauthorizedBenefits : Bool
  preservesConfidentialityUnlessAuthorized : Bool

def matchesSchedule (oath : Oath) (scheduleNumber : Nat) : Bool :=
  oathSchedule oath.office == scheduleNumber && oath.sworn && oath.signed &&
    oath.honest && oath.objective && oath.impartial && oath.just &&
    oath.refusesUnauthorizedBenefits && oath.preservesConfidentialityUnlessAuthorized

inductive SourcePart
  | sectionNumber (number : Nat)
  | paragraph (sectionNumber ordinal : Nat)
  | schedule (number : Nat)
  deriving DecidableEq

def firstConsolidationRepeal (inForceMarch2006 commenced : Bool) (part : SourcePart) : Bool :=
  inForceMarch2006 && commenced &&
    (match part with
     | .sectionNumber n | .paragraph n _ => n != 95
     | .schedule _ => true)

def january2007Selection (part : SourcePart) : Bool :=
  part == .sectionNumber 2 || part == .sectionNumber 3

def august2008Selection : SourcePart → Bool
  | .sectionNumber n => n == 1 || n == 4 || (6 ≤ n && n ≤ 88) || (91 ≤ n && n ≤ 94)
  | .paragraph n ordinal => n == 90 && (ordinal == 2 || ordinal == 3)
  | .schedule n => n == 1 || n == 2

/-- The subsequent notices each use their own historical snapshot and commencement trigger. -/
def updateRepeal (listed inForceAtSnapshot updateCommenced : Bool) : Bool :=
  listed && inForceAtSnapshot && updateCommenced

end QuebecLaw.PublicProsecutions.Schedules
