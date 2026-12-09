import QuebecLaw.CivilProcedure.CourtsAndPublicAccess

namespace QuebecLaw.CivilProcedure

example : article8JurisdictionExtendsThroughoutQuebec .municipal = false := rfl
example : article8FederalCivilJurisdiction .federalCourt false = false := rfl
example : article9ConciliationWithinCourtsMission false false false true = true := rfl
example : article10PartyCommencementAndRequestedReliefRespected true false = false := rfl
example : article10MayRefuseBecauseLawSilentObscureOrInsufficient = false := rfl
example : article11DefaultAccess .courtRecordOrRegisterEntry true = false := rfl
example : article12CourtMayOrderException true .protectAnonymity = true := rfl
example : article13MayAttend false false (.journalist false) = false := rfl
example : article13MayAttend true false (.supportPerson true) = true := rfl
example : article13MayAttend true true (.supportPerson true) = false := rfl
example : article14RecordingActionPermitted true false .recordSound = true := rfl
example : article14RecordingActionPermitted true false .broadcastSoundOrImageRecording =
    false := rfl
example : article15HearingInCamera .family true false = true := rfl
example : article15HearingInCamera .family false false = false := rfl
example : article15JudgmentPublicationRequirementsMet true false = false := rfl
example : article16Restriction .other false true = .generalRestrictedAccess := rfl
example : article16RestrictedAccessAllowed .generalRestrictedAccess .lawyerOrNotary false false
    false = true := rfl
example : article16RestrictedAccessAllowed .adoptionOrYouthProtectionRestrictedAccess .party false
    false true = false := rfl
example : article16RestrictedAccessAllowed .adoptionOrYouthProtectionRestrictedAccess .other true
    true true = true := rfl
example : article16MinisterOfJusticeHasLegitimateInterest true = true := rfl
example : article16IdentifyingDisclosureByReaderBarred .family true true false true = false := rfl

end QuebecLaw.CivilProcedure
