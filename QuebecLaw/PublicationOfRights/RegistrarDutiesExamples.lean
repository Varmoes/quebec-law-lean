import QuebecLaw.PublicationOfRights.RegistrarDuties

namespace QuebecLaw.PublicationOfRights

example : article3007ReceiptMemorialCompliant true false true = false := rfl
example : article3007MovableRegisterEntryDutiesMet true false true = false := rfl
example : article3008ApplicationChecksMet true true false = false := rfl
example : article3009IdentityEffect .otherRegistrationApplication = .presumedAccurate := rfl
example : article3009IdentityEffect .identityCertifiedUnderArticle2990 = .heldVerified := rfl
example : article3009CertificationVerifiesCapacity .boundaryMarkingMinutesByLandSurveyor =
    true := rfl
example : article3009CapacityHeldVerified .otherRegistrationApplication = true := rfl
example : article3009SummaryHeldAccurate .landApplicationByAdvocateOrNotary = true := rfl
example : article3010MustRefuseRegistrationAndExplain false true = true := rfl
example : article3010_1RedactionRequired true true .physicalOrPsychologicalImpairmentParticular =
    true := rfl
example : article3010_1RedactionRequired true true .nameOrParticularProtectedByPublicationRequirements =
    false := rfl
example : article3011CertifiedEntryStatementRequired true = true := rfl
example : article3011DuplicateAppendedToApplicationRequired true = true := rfl
example : article3012PresentationTime (.bulk (20 : Nat)) = 20 := rfl
example : article3012PresentationTime (.outsidePresentationHoursOrOfficeClosed (30 : Nat)) =
    30 := rfl
example : article3012HasDeemedSimultaneousPresentation (.movableRegistrySameDeliveryOrBearer 10) =
    true := rfl
example : article3014VerificationRequired .priorNoticeOfHypothecaryExercise true = true := rfl
example : article3014MustRefuseOnNumberGround .renewalOfPublication .verifiedInaccurate = true := rfl
example : article3014MustRefuseOnNumberGround .assignmentOfClaim .noRegistrationNumber = false := rfl
example : article3014LandMentionWithNumberRequired true .priorNoticeOfHypothecaryExercise =
    false := rfl
example : article3014_1LandMentionWithNumberRequired true = true := rfl
example : article3015NameChangeEntryRequired true true (.movableRegistry false) = false := rfl
example : article3015NameChangeEntryRequired true true (.landRegister true true true true) =
    true := rfl
example : article3016RegistrarMustCorrectOrComplete true = true := rfl
example : article3016InterestedPersonMayRequestCorrection true true = true := rfl
example : article3016ApplicantMustRequestCorrection true = true := rfl
example : article3016CorrectionTimestampRequired true = true := rfl
example : article3017NoticeToRegisteredAddressRequired (some .immovableUnderSeizure) true =
    true := rfl
example : article3017NoticeToAttorneyGeneralRequired (some .immovableUnderSeizure) true =
    true := rfl
example : article3017NoticeToPublicAgencyRequired (some .noticeToAbandonTakingInPayment) false =
    false := rfl
example : article3017SaleParticularsRequired true true = true := rfl
example : article3017DeemedNotified true true = true := rfl
example : article3018RegistryUsePermitted .furnishProhibitedList = false := rfl
example : article3018LandNameSearchPermitted .indexOfNames = true := rfl
example : article3019RequestedDocumentMustBeIssued .copyOfDocumentsKeptForPublication = true := rfl
example : article3019RegistryRightsStatementContentsMet true true false = false := rfl
example : article3020RegistrarLiabilityExcluded true true = false := rfl
example : Article3021RegistrySafeguards.requirementsMet ⟨true, true, true, true, false⟩ =
    false := rfl
example : article3021OutsideProductionException true = true := rfl
example : article3021MustReportCadastralDefectToMinister true = true := rfl
example : article3021_1LandPaperRecordMustBeArchived true = true := rfl
example : article3022MayRegisterAddress .realRightHolder true = false := rfl
example : article3022AddressRegistrationValid (.landRegister 29) = true := rfl
example : article3022AddressRegistrationValid (.landRegister 30) = false := rfl
example : article3022AddressRegistrationValid (.movableRegistry false) = false := rfl
example : article3023MayRequestByNotice true .enterOmittedReferenceToAddressRegistrationNumber =
    true := rfl
example : article3023_1ImmovableDesignationRequirementMet true false false = true := rfl
example : article3023_1ImmovableDesignationRequirementMet false false true = true := rfl

end QuebecLaw.PublicationOfRights
