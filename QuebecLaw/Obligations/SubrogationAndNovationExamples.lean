import QuebecLaw.Obligations.SubrogationAndNovation

namespace QuebecLaw.Obligations

example : article1653ConventionalFormMet true true = true := rfl
example : article1653ConventionalFormMet false true = false := rfl
example : article1653ConventionalFormMet true false = false := rfl
example : article1654CreditorMaySubrogateAtPayment true = true := rfl
example : article1654CreditorMaySubrogateAtPayment false = false := rfl

private def valid1655 : Article1655DebtorSubrogationFacts :=
  ⟨true, .notarialActEnMinute, .privateWritingBeforeTwoSigningWitnesses, true, true⟩

example : valid1655.meetsSpecificRequirements = true := rfl
example : Article1655DebtorSubrogationFacts.meetsSpecificRequirements
    { valid1655 with granteeIsDebtorsLender := false } = false := rfl
example : Article1655DebtorSubrogationFacts.meetsSpecificRequirements
    { valid1655 with acquittanceForm := .other } = false := rfl
example : Article1655DebtorSubrogationFacts.meetsSpecificRequirements
    { valid1655 with acquittanceStatesDebtPaidOutOfLoan := false } = false := rfl

example : article1656SubrogationArisesByLaw (some .creditorPaysPreferredPriorClaimOrHypothec) =
    true := rfl
example : article1656SubrogationArisesByLaw (some .heirPaysSuccessionDebtNotOwedUsingOwnFunds) =
    true := rfl
example : article1656SubrogationArisesByLaw none = false := rfl

example : Article1657Person.principalDebtor.subrogationHasEffectAgainst = true := rfl
example : Article1657Person.warrantor.mayRaiseAgainstSubrogee true = true := rfl
example : Article1657Person.warrantor.mayRaiseAgainstSubrogee false = false := rfl
example : Article1657Person.other.subrogationHasEffectAgainst = false := rfl

example : article1658Priority true false = .originalCreditorForUnpaidBalance := rfl
example : article1658Priority true true = .subrogatedParty := rfl
example : article1658Priority false true = .noPartialPaymentPriorityQuestion := rfl

example : article1659ProportionalShare 200 600 false = some ⟨200, 800⟩ := by decide
example : article1659ProportionalShare 200 600 true = none := by decide
example : article1659ProportionalShare 0 0 false = none := by decide

example : article1660And1661EstablishNovation
    (some .debtorContractsNewDebtSubstitutedForExtinguishedFormerDebt) true = true := rfl
example : article1660And1661EstablishNovation
    (some .newDebtorSubstitutedAndCreditorDischargesFormerDebtor) false = false := rfl
example : article1660And1661EstablishNovation none true = false := rfl
example : Article1660NovationTransaction.requiresFormerDebtorConsent
    .newDebtorSubstitutedAndCreditorDischargesFormerDebtor = some false := rfl

example : article1662MeetsExpressReservationRequirement true = true := rfl
example : article1662MeetsExpressReservationRequirement false = false := rfl

example : Article1663DefenseOrigin.newDebtorsDefenseAgainstFormerDebtor.maySetUpAgainstCreditor =
    false := rfl
example : Article1663DefenseOrigin.maySetUpAgainstCreditor (.formerDebtorsDefenseAgainstCreditor true) =
    true := rfl
example : Article1663DefenseOrigin.maySetUpAgainstCreditor (.formerDebtorsDefenseAgainstCreditor false) =
    false := rfl
example : Article1663HypothecProperty.satisfiesPropertyRule (.formerDebtorsProperty false) =
    false := rfl
example : Article1663HypothecProperty.satisfiesPropertyRule
    (.newDebtorsPropertyAcquiredFromFormerDebtor true) = true := rfl
example : Article1663HypothecProperty.satisfiesPropertyRule .otherPropertyOfNewDebtor =
    false := rfl

example : article1664SatisfiesPropertyRule true = true := rfl
example : article1664SatisfiesPropertyRule false = false := rfl

end QuebecLaw.Obligations
