import QuebecLaw.Obligations.InterestAndStipulatedDamages

namespace QuebecLaw.Obligations

open Std.Time

private def defaultDate : PlainDate := .ofYearMonthDayClip 2026 1 1
private def laterDate : PlainDate := .ofYearMonthDayClip 2026 3 1

example : article1617DelayedMoneyInterest (some 5) 7 defaultDate = ⟨5, defaultDate⟩ := rfl
example : article1617DelayedMoneyInterest none 7 defaultDate = ⟨7, defaultDate⟩ := rfl
example : article1617MayRecoverAdditionalDamages true true = true := rfl
example : article1617MayRecoverAdditionalDamages true false = false := rfl
example : article1617MayRecoverAdditionalDamages false true = false := rfl

example : article1618OtherDamagesInterest (some 5) 7 defaultDate none =
    ⟨5, defaultDate⟩ := rfl
example : article1618OtherDamagesInterest none 7 defaultDate (some laterDate) =
    ⟨7, laterDate⟩ := rfl

example : article1619AdditionalIndemnityRate 700 500 = 200 := rfl
example : article1619AdditionalIndemnityRate 500 500 = 0 := rfl
example : article1619AdditionalIndemnityRate 300 500 = 0 := rfl
example : article1620InterestMayBearInterest false false false = false := rfl
example : article1620InterestMayBearInterest true false false = true := rfl
example : article1620InterestMayBearInterest false true false = true := rfl
example : article1620InterestMayBearInterest false false true = true := rfl

example : article1621PunitiveAwardWithinLimits true 100 100 = true := rfl
example : article1621PunitiveAwardWithinLimits true 101 100 = false := rfl
example : article1621PunitiveAwardWithinLimits false 50 100 = false := rfl

example : article1622PermitsRemedy .both true true false = false := rfl
example : article1622PermitsRemedy .both true true true = true := rfl
example : article1622PermitsRemedy .penalty true false false = true := rfl
example : article1622PermitsRemedy .specificPerformance true false false = false := rfl
example : article1623StipulatedPenalty true 100 = some 100 := rfl
example : article1623StipulatedPenalty false 100 = none := rfl
example : article1623PenaltyMayBeReduced true false = true := rfl
example : article1623PenaltyMayBeReduced false true = true := rfl
example : article1623PenaltyMayBeReduced false false = false := rfl

example : article1624AvailablePenaltyOptions true false true =
    [.wholeAgainstResponsibleDebtor, .sharesAgainstEachWithRecourseAgainstResponsibleDebtor] :=
  rfl
example : article1624AvailablePenaltyOptions true true true = [] := rfl
example : article1624AvailablePenaltyOptions true false false = [] := rfl

example : article1625PenaltyRoutes false false true = ⟨true, false, false⟩ := rfl
example : article1625PenaltyRoutes false true false = ⟨true, false, false⟩ := rfl
example : article1625PenaltyRoutes true false false = ⟨false, true, false⟩ := rfl
example : article1625PenaltyRoutes false true true = ⟨false, false, true⟩ := rfl
example : article1625PenaltyRoutes true true true = ⟨false, true, true⟩ := rfl

example : article1626MayPreserveRight false false = false := rfl
example : article1626MayPreserveRight true false = true := rfl
example : article1626MayPreserveRight false true = true := rfl

private def unliquidatedClaim : Article1627ObliqueActionFacts :=
  ⟨true, false, false, true, true, false⟩

example : unliquidatedClaim.mayProceedInDebtorsName .institution = true := rfl
example : unliquidatedClaim.mayProceedInDebtorsName .judgment = false := rfl
example : ({ unliquidatedClaim with claimLiquid := true, claimExigible := true } :
    Article1627ObliqueActionFacts).mayProceedInDebtorsName .judgment = true := rfl
example : ({ unliquidatedClaim with claimCertain := false } :
    Article1627ObliqueActionFacts).mayProceedInDebtorsName .institution = false := rfl
example : ({ unliquidatedClaim with rightStrictlyPersonalToDebtor := true } :
    Article1627ObliqueActionFacts).mayProceedInDebtorsName .institution = false := rfl
example : ({ unliquidatedClaim with creditorPrejudicedByRefusalOrNeglect := false } :
    Article1627ObliqueActionFacts).mayProceedInDebtorsName .institution = false := rfl

end QuebecLaw.Obligations
