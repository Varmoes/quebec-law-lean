import QuebecLaw.CivilProcedure.PrivateDisputeResolution

namespace QuebecLaw.CivilProcedure

example : article1MayChoosePrivateProcess false true .mediation = false := rfl
example : article1MayChoosePrivateProcess true true (.other true false) = true := rfl
example : article1PreCourtConsiderationRequirementMet true = true := rfl
example : Article2PartyParticipationFacts.requirementsMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : article2StepsProportionate true false = false := rfl
example : article2PartiesStepsAndAgreementsComply true true = true := rfl
example : article3ThirdPersonSelectionRequirementsMet false true true true = false := rfl
example : article3QualifiedImmunityApplies true .gross = false := rfl
example : article3QualifiedImmunityApplies true .ordinaryOrNone = true := rfl
example : article4ConfidentialityDutyApplies true true true = false := rfl
example : article4ProtocolMaterialMayBeFiled true .evidenceExchangedToPrepareOrImplementProtocol =
    true := rfl
example : article5DisclosureDoesNotBreachConfidentiality true false .statistics = false := rfl
example : article5DisclosureDoesNotBreachConfidentiality true true .research = true := rfl
example : article6PrivateProcedureDeterminedAsRequired true false = false := rfl
example : article6BookVIISuppliesAdditionalRules (.other true true) true = true := rfl
example : article6BookVIISuppliesAdditionalRules .negotiation true = false := rfl
example : article7NoWaiverRuleApplies .arbitration = false := rfl
example : article7NoWaiverRuleApplies .mediation = true := rfl
example : article7StandstillBarsAction true true true true = false := rfl
example : article7StandstillBarsAction true true true false = true := rfl
example : article7AgreedWaiverPermitted true .benefitOfTimeElapsed = true := rfl
example : article7SuspensionEndDate true 300 250 = some 250 := rfl
example : article7SuspensionEndDate false 300 250 = none := rfl
example : article7PrivateResolutionApplicationTriedByPreference false
    (some .proofPartiesAgreedToPreCourtProtocol) = false := rfl
example : article7PrivateResolutionApplicationTriedByPreference true
    (some (.certifiedMediatorCertificate true)) = true := rfl
example : article7PrivateResolutionApplicationTriedByPreference true
    (some (.civilMediationBodyCertificate false true)) = false := rfl
example : article7VictimAssistanceApplicationTriedByPreference true ⟨true, true, true⟩ = true := rfl
example : article7VictimAssistanceApplicationTriedByPreference false ⟨true, true, true⟩ = false := rfl
example : article7VictimAssistanceCertificateConfidential true = true := rfl
example : article7MinisterDeterminesByRegulation .conditionsForPrivateProcessCertifyingBody =
    true := rfl

end QuebecLaw.CivilProcedure
