import QuebecLaw.MunicipalCourts.Transition

namespace QuebecLaw.MunicipalCourts.Transition

example : scheduledCourts.length = 131 := by native_decide
example : (scheduledCourts.filter (·.markedNotInForce)).map (·.number) = [60, 61, 131] := by decide
example : deemedEstablished 1 = true := by decide
example : deemedEstablished 60 = false := by decide
example : retainedTerritory true = true := by decide
example : exceptionToSection6 60 true true false = true := by decide
example : exceptionToSection6 1 false true true = false := by decide
example : deemedApprovedAgreement 1 false = false := by decide
example : deemedAppointmentAndOath true false = false := by decide
example : continuesAsClerk true true = true := by decide
example : continuation "court" (some 4) (some "judge") = ("court", some 4, some "judge") := rfl
example : oldTariffApplies true true 3 (some 4) = true := by decide
example : oldTariffApplies true true 4 (some 4) = false := by decide
example : delayExpired (fun _ => 5) .section55 5 = true := by decide
example : takesPrecedence .laval true true = false := by decide
example : takesPrecedence .other true true = true := by decide
example : statusActReplacedSections.contains 4 = false := by decide
example : replacementSections.contains 79 = true := by decide
example : responsibleMinister = .justice := rfl
example : originalSectionRepealedByConsolidation true 188 = false := by decide
example : originalSectionRepealedByConsolidation true 205 = true := by decide

end QuebecLaw.MunicipalCourts.Transition
