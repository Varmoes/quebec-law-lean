import QuebecLaw.Obligations.GiftRevocationAndMarriage

namespace QuebecLaw.Obligations

example : .charge ∈ article1831PermittedStipulations := by decide
example : .stipulationForThirdPerson ∈ article1831PermittedStipulations := by decide

example : article1832Accretion true true true false = true := rfl
example : article1832Accretion true true true true = false := rfl
example : article1832Accretion true true false false = false := rfl
example : article1833DoneePersonallyLiable true = true := rfl
example : article1833DoneePersonallyLiable false = false := rfl

example : article1834GroundToVaryOrRevokeCharge true true false = true := rfl
example : article1834GroundToVaryOrRevokeCharge true false true = true := rfl
example : article1834GroundToVaryOrRevokeCharge false true true = false := rfl
example : article1834GroundToVaryOrRevokeCharge true false false = false := rfl

example : article1835Benefit true false = some .donee := rfl
example : article1835Benefit true true = some .designatedOtherBeneficiary := rfl
example : article1835Benefit false true = none := rfl

example : article1836IngratitudeGround .interVivos true = true := rfl
example : article1836IngratitudeGround .interVivos false = false := rfl
example : article1836IngratitudeGround .mortisCausa true = false := rfl

example : article1837MayBring (.donor true) true = true := rfl
example : article1837MayBring (.donor false) true = false := rfl
example : article1837MayBring (.donorsHeirs true true) true = true := rfl
example : article1837MayBring (.donorsHeirs false true) true = false := rfl
example : article1837MayBring (.donorsHeirs true false) true = false := rfl
example : article1837MayBring (.donorsHeirs true true) false = false := rfl

example : article1838RevocationEffects true =
    [.restoreWhatWasReceivedUnderRestitutionRules, .extinguishContractualChargesProspectively] :=
  rfl
example : article1838RevocationEffects false = [] := rfl

example : article1839MeetsEffectiveContractRequirement .interVivos true = true := rfl
example : article1839MeetsEffectiveContractRequirement .mortisCausa false = false := rfl

example : Article1840PersonRelation.futureSpouse.interVivosDoneeEligibility = .eligible := rfl
example : Article1840PersonRelation.interVivosDoneeEligibility (.respectiveOrCommonChild
    .notYetBorn) = .contingentOnLiveAndViableBirth := rfl
example : Article1840PersonRelation.interVivosDoneeEligibility (.respectiveOrCommonChild
    .notBornAliveAndViable) = .ineligible := rfl
example : article1840MortisCausaRelationshipEligibility .spouse
    (.respectiveOrCommonChild .bornAliveAndViable) = .eligible := rfl
example : article1840MortisCausaRelationshipEligibility .spouse (.respectiveOrCommonChild
    .notYetBorn) = .contingentOnLiveAndViableBirth := rfl
example : article1840MortisCausaRelationshipEligibility .other .spouse = .ineligible := rfl

end QuebecLaw.Obligations
