import QuebecLaw.AdministrativeLabourTribunal.InstitutionalSuccession

namespace QuebecLaw.AdministrativeLabourTribunal.InstitutionalSuccession

example : successorReference false .employmentInjuriesBoard = some .administrativeLabourTribunal :=
  by decide
example : successorReference true .labourRelationsCommission = none := by decide
example : successorReference false .occupationalHealthAndSafetyCommission =
    some .labourStandardsPayEquityAndSafetyCommission := by decide
example : rightsAndObligationsTransferred .labourStandardsCommission = true := by decide
example : rightsAndObligationsTransferred .occupationalHealthAndSafetyCommission = false := by decide

end QuebecLaw.AdministrativeLabourTribunal.InstitutionalSuccession
