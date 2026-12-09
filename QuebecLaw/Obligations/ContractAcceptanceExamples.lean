import QuebecLaw.Obligations.ContractAcceptance

namespace QuebecLaw.Obligations

example : article1391OfferLapses true = true := rfl
example : article1391OfferLapses false = false := rfl

example : (Article1392LapseFacts.mk true false none).offerLapses = true := rfl
example : (Article1392LapseFacts.mk false true none).offerLapses = true := rfl
example : (Article1392LapseFacts.mk false false (some .institutionOfAdultTutorship)).offerLapses = true := rfl
example : (Article1392LapseFacts.mk false false none).offerLapses = false := rfl

example : article1393ReplyEffect true false false = .acceptance := rfl
example : article1393ReplyEffect true true true = .newOffer := rfl
example : article1393ReplyEffect false false false = .noAcceptanceOrNewOffer := rfl

example : (Article1394SilenceFacts.mk false false false).silenceCountsAsAcceptance =
    false := rfl
example : (Article1394SilenceFacts.mk true false false).silenceCountsAsAcceptance =
    true := rfl
example : (Article1394SilenceFacts.mk false true false).silenceCountsAsAcceptance =
    true := rfl
example : (Article1394SilenceFacts.mk false false true).silenceCountsAsAcceptance =
    true := rfl

example : article1395RewardAccepted true false = true := rfl
example : article1395RewardAccepted true true = false := rfl
example : article1395RewardAccepted false false = false := rfl

example : article1396OfferConstitutesPromise true true = true := rfl
example : article1396OfferConstitutesPromise false true = false := rfl
example : article1396ElectionEffect .none = .promiseAlone := rfl
example : article1396ElectionEffect .acceptsPromise = .bothBoundToEnterContract := rfl
example : article1396ElectionEffect .exercisesOption = .bothBoundToEnterContract := rfl
example : article1396ElectionEffect .electsToConcludeImmediately = .immediateConclusionRoute := rfl

example : article1397Effects .promiseToContract false = ⟨true, true, false⟩ := rfl
example : article1397Effects .firstRefusalAgreement true = ⟨true, true, true⟩ := rfl

example : article1398CapacityRequirementMet true = true := rfl
example : article1398CapacityRequirementMet false = false := rfl

example : article1399ConsentMeetsRequirements true true none = true := rfl
example : article1399ConsentMeetsRequirements false true none = false := rfl
example : article1399ConsentMeetsRequirements true true (some .fear) = false := rfl

example : article1400ErrorVitiatesConsent .natureOfContract false = true := rfl
example : article1400ErrorVitiatesConsent .objectOfPrestation true = false := rfl
example : article1400ErrorVitiatesConsent .otherEssentialElementDeterminingConsent false =
    true := rfl
example : article1400ErrorVitiatesConsent .other false = false := rfl

end QuebecLaw.Obligations
