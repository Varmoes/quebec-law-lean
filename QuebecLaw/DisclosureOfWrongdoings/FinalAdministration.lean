namespace QuebecLaw.DisclosureOfWrongdoings.FinalAdministration

/-- Section 53. The declaration concerns the provisions newly enacted by sections
41 and 42. -/
def declaratoryProvisions : List (String × String) :=
  [("C-11.4", "57.1.13"), ("L-6.1", "27")]

/-- Section 54. Elapsed years are measured from the commencement of section 1. -/
def implementationReportLimitYears : Nat := 3

structure PublicBodyDisclosureCounts where
  received : Nat
  wellFounded : Nat
  endedUnderSection22Paragraph3 : Nat

def requestedPublicBodyCounts (ministerRequested : Bool) (counts : PublicBodyDisclosureCounts) :
    Option PublicBodyDisclosureCounts :=
  if ministerRequested then some counts else none

def reportTablingPeriodDays : Nat := 30

def reportTablingStartDay (assemblySitting : Bool) (reportDay assemblyResumptionDay : Nat) : Nat :=
  if assemblySitting then reportDay else assemblyResumptionDay

def referralToCommitteeWithinPeriod (daysSinceTabling : Nat) : Bool := daysSinceTabling ≤ 15

/-- Section 55. Responsibility is assigned to the minister who chairs the Conseil du trésor. -/
def ministerResponsibleForAdministration (isConseilDuTresorChair : Bool) : Bool :=
  isConseilDuTresorChair

end QuebecLaw.DisclosureOfWrongdoings.FinalAdministration
