import QuebecLaw.MetropolitanTransportAuthority.Provisions105To155

namespace QuebecLaw.MetropolitanTransportAuthority.Provisions105To155

example : duesRemittanceDate 2026 4 = some (2026, 6, 1) := by decide

example : duesRemittanceDate 2026 5 = some (2026, 11, 1) := by decide

example : duesRemittanceDate 2026 12 = some (2027, 2, 1) := by decide

example : ¬ duesFineAdditionalAmountWithinBounds 5001 true false := by
  simp [duesFineAdditionalAmountWithinBounds]

example : duesFineAdditionalAmountWithinBounds 20000 false true := by
  simp [duesFineAdditionalAmountWithinBounds]

example : ¬ municipalCourtHasTransportOffenceJurisdiction true True False := by
  simp [municipalCourtHasTransportOffenceJurisdiction]

example : ¬ authorityMustOfferServicesToExternalMunicipality True True True := by
  simp [authorityMustOfferServicesToExternalMunicipality]

end QuebecLaw.MetropolitanTransportAuthority.Provisions105To155
