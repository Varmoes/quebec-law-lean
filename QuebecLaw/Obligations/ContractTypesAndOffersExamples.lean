import QuebecLaw.Obligations.ContractTypesAndOffers

namespace QuebecLaw.Obligations

example : article1381IsOnerous true = true := rfl
example : article1381IsGratuitous true false = true := rfl
example : article1381IsGratuitous true true = false := rfl
example : article1381IsGratuitous false false = false := rfl

example : article1382ContractType true true = .commutative := rfl
example : article1382ContractType false true = .aleatory := rfl
example : article1382ContractType true false = .aleatory := rfl

example : article1383PerformanceType false = .instantaneous := rfl
example : article1383PerformanceType true = .successive := rfl

example : Article1384ConsumerContractFacts.isConsumerContract ⟨true, true, true, .family, true⟩ =
    true := rfl
example : Article1384ConsumerContractFacts.isConsumerContract ⟨false, true, true, .personal, true⟩ =
    false := rfl
example : Article1384ConsumerContractFacts.isConsumerContract ⟨true, true, true, .other, true⟩ =
    false := rfl
example : Article1384ConsumerContractFacts.isConsumerContract ⟨true, false, true, .domestic, true⟩ =
    false := rfl

private def formationFacts : Article1385FormationFacts :=
  ⟨true, true, .notRequired, .satisfied, true, true⟩

example : formationFacts.checkRequirements = true := rfl
example : Article1385FormationFacts.checkRequirements
    { formationFacts with legallyRequiredForm := .unsatisfied } = false := rfl
example : Article1385FormationFacts.checkRequirements
    { formationFacts with agreedSolemnForm := .unsatisfied } = false := rfl
example : Article1385FormationFacts.checkRequirements
    { formationFacts with hasCause := false } = false := rfl

example : article1386ExchangesConsent .express true = true := rfl
example : article1386ExchangesConsent .tacit true = true := rfl
example : article1386ExchangesConsent .none true = false := rfl
example : article1386ExchangesConsent .express false = false := rfl

private def receipt : AcceptanceReceipt Nat String := ⟨42, "Québec"⟩

example : article1387FormationEvent formationFacts (some receipt) = some receipt := rfl
example : article1387FormationEvent (Time := Nat) (Place := String) formationFacts none =
    none := rfl
example : article1387FormationEvent { formationFacts with partiesHaveCapacity := false }
    (some receipt) = none := rfl

example : article1388IsOffer true true = true := rfl
example : article1388IsOffer false true = false := rfl
example : article1388IsOffer true false = false := rfl

example : Article1389OfferOrigin.determinedContent.isSourceOfOffer = true := rfl
example : (Article1389OfferOrigin.presentedLastEssentialElement false).isSourceOfOffer =
    false := rfl
example : (Article1389OfferOrigin.presentedLastEssentialElement true).isSourceOfOffer =
    true := rfl

example : article1390RevocationStatus .noFixedTerm false = .mayRevokeBeforeReceiptOfAcceptance :=
  rfl
example : article1390RevocationStatus .noFixedTerm true = .acceptanceAlreadyReceived := rfl
example : article1390RevocationStatus .fixedTermNotExpired false = .irrevocableBeforeExpiry :=
  rfl
example : article1390RevocationStatus .fixedTermExpired false = .afterTermExpiry := rfl

end QuebecLaw.Obligations
