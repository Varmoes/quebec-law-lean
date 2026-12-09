import QuebecLaw.Persons.PrivacyAndAfterDeath

namespace QuebecLaw.Persons

example : article35RightsProtected = true := rfl
example : article35PrivacyInvasionUnauthorized true false false = true := rfl
example : article35PrivacyInvasionUnauthorized true false true = false := rfl
example : Article36PrivacyAct.observePrivateLife.isListedPossibleInvasion = true := by decide
example : Article36PrivacyAct.other.isListedPossibleInvasion = false := by decide

example : (Article37PersonalFileFacts.mk true true true false false).complies = false := rfl
example : (Article37PersonalFileFacts.mk true true true true false).complies = true := rfl
example : (Article37PersonalFileFacts.mk true true true true true).complies = false := rfl
example : article38FileAccessRights true false =
    [.freeExamination, .freeRectification, .copyAtReasonableCost,
      .informationAccessibleInIntelligibleTranscript] := rfl
example : article38FileAccessRights true true = [] := rfl
example : article39FileKeeperMayDenyAccess false true = true := rfl
example : article39FileKeeperMayDenyAccess false false = false := rfl

example : article40FileInformationMayBeCorrected false true false = true := rfl
example : article40FileInformationMayBeDeleted false true = true := rfl
example : article40CommentsMayBeDeposited false = false := rfl
example : Article40NotificationEvent.contestedCorrectionRequest.noticeDue true false =
    true := by decide
example : Article40NotificationEvent.correction.noticeDue false true = true := by decide
example : Article40NotificationEvent.other.noticeDue true true = false := by decide
example : article41CourtDeterminesFileRightsProcedure false true = false := rfl
example : article41CourtSettlesDifficulty true true = true := rfl

example : article42MaySetFuneralAndBodyDisposition false true = true := rfl
example : article42FuneralWishesSource false = .heirsOrSuccessors := rfl
example : Article43WishesForm.oralBeforeTwoWitnesses.allowedForExpressionOrRevocation =
    true := by decide
example : article43MayExpressDonationWishes 14 true false = true := by decide
example : article43MayExpressDonationWishes 13 true false = false := by decide
example : article43MayExpressDonationWishes 13 true true = true := by decide
example : article43ExpressedWishesMustBeFollowed true true = false := rfl

example : article44ConsentBasisMet true false ⟨true, true, true, true⟩ = true := rfl
example : article44ConsentBasisMet false true ⟨true, true, true, true⟩ = false := rfl
example : article44ConsentBasisMet true false ⟨true, true, true, false⟩ = false := rfl
example : article45DeathAttestationRequirementMet false = false := rfl
example : article46AutopsyAuthorized false true false = true := rfl
example : article46AutopsyReportCopyEntitlement false true = true := rfl
example : Article47CourtAutopsyApplicant.physician.courtMayOrderAutopsy true =
    true := by decide
example : Article47CourtAutopsyApplicant.otherInterestedPerson.courtMayRestrictPartialDisclosure
    true = true := by decide
example : Article47CourtAutopsyApplicant.physician.courtMayRestrictPartialDisclosure true =
    false := by decide
example : article47CoronerMayOrderAutopsy true = true := rfl

example : article48ElapsedTimeRequirementMet true 5 = false := by decide
example : article48ElapsedTimeRequirementMet true 6 = true := by decide
example : article48ElapsedTimeRequirementMet false 6 = false := by decide

end QuebecLaw.Persons
