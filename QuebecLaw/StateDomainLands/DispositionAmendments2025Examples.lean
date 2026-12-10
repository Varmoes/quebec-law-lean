import QuebecLaw.StateDomainLands.DispositionAmendments2025

namespace QuebecLaw.StateDomainLands.DispositionAmendments2025

example : bodyTextChanges.length = 8 := rfl
example : filingFeeDollars = 131 := rfl
example : applicationFeeDollars .saleOrExchange = 1213 := rfl
example : applicationFeeDollars .coveredTransferOrLongLeaseRenewalOrSuperficiesAmendment = 397 := rfl
example : baseRentDollars .accessoryOther = 187 := rfl
example : section28_3_1Rent 395 350 = 395 := rfl
example : section28_3_1Rent 395 501 = 501 := rfl
example : schedule11RentReferenceSections = ["34", "35.4"] := rfl
example : accessoryRentEligible 1000 True := ⟨by decide, trivial⟩
example : ¬ accessoryRentEligible 1001 True := fun h => (by decide : ¬ 1001 ≤ 1000) h.1
example : (urbanPoleReferenceTable .french).length = 49 := rfl
example : (urbanPoleReferenceTable .english).length = 49 := rfl
example : urbanPoleReferenceValue .french "Municipalité de La Pêche" .before2020 = some 32232 := rfl
example : urbanPoleReferenceValue .english "Municipalité de La Pêche" .before2020 = some 3232 := rfl
example : urbanPoleReferenceValue .english "Ville de Ville-Marie" .from2026 = some 11000 := rfl
example : transitionalIndexationDates = [20260401, 20270401, 20280401] := rfl
example : transitionalFixedIncreasesDollars .accessoryOther = (56, 57) := rfl
example : effectiveDate = 20260101 := rfl

end QuebecLaw.StateDomainLands.DispositionAmendments2025
