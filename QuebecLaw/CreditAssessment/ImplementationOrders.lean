namespace QuebecLaw.CreditAssessment.ImplementationOrders

def generalCommencementDate : Nat := 20210201

def securityFreezeCommencementDate : Nat := 20230201

def creditAssessmentAgentsActSection108CommencementDate : Nat :=
  securityFreezeCommencementDate

/-- Section 116 of the enacted Act and O.C. 509-2022. The flag identifies
the security-freeze portion of sections 8, 13 and 15. Section 111 was repealed
before commencement and is outside the assignment of dates by the order. -/
def commencementDate (sectionNumber : Nat) (securityFreezePortion : Bool) : Option Nat :=
  match sectionNumber with
  | 9 | 18 | 108 => some securityFreezeCommencementDate
  | 8 | 13 | 15 =>
      some (if securityFreezePortion then securityFreezeCommencementDate else generalCommencementDate)
  | 111 => none
  | n => if 1 ≤ n ∧ n ≤ 116 then some generalCommencementDate else none

inductive AdministrationYear where
  | year2022To2023 | year2023To2024 | year2024To2025
  deriving DecidableEq

def administrationCostsCAD : AdministrationYear → Nat
  | .year2022To2023 => 562500
  | .year2023To2024 | .year2024To2025 => 750000

end QuebecLaw.CreditAssessment.ImplementationOrders
