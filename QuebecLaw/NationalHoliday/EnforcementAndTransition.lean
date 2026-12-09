namespace QuebecLaw.NationalHoliday

def nationalHolidayFineRange (failedToComply naturalPerson : Bool) : Option (Nat × Nat) :=
  if failedToComply then
    some (if naturalPerson then (1000, 10000) else (2000, 20000))
  else none

/-- The statute incorporates these provisions with necessary modifications. -/
def nationalHolidayPenalLabourStandardsSections : List String :=
  ["139", "140", "141", "141.2", "142", "143", "144", "145", "146", "147"]

inductive NationalHolidayTransitionInstrument where
  | labourCodeCollectiveAgreement
  | collectiveAgreementDecree
  | constructionLabourDecree
  deriving DecidableEq

def nationalHolidayTransitionPreservesJune24Rule (_instrument : NationalHolidayTransitionInstrument)
    (concernsJune24 inForceJune8_1978 expired : Bool) : Bool :=
  concernsJune24 && inForceJune8_1978 && !expired

inductive NationalHolidayGovernmentEntity where
  | government | governmentDepartment | governmentAgency
  deriving DecidableEq

def nationalHolidayActAppliesToGovernmentEntity (_entity : NationalHolidayGovernmentEntity) :
    Bool := true

/-- Membership in the provision range referenced in section 17.1.
    Actual applicability also requires checking the Labour Standards Act provision and adaptations. -/
def nationalHolidayAdministrationLabourStandardsReference (sectionNumber : Nat) : Bool :=
  sectionNumber = 5 || (98 ≤ sectionNumber && sectionNumber ≤ 123)

def ministerOfLabourAdministersNationalHolidayAct : Bool := true

end QuebecLaw.NationalHoliday
