import QuebecLaw.PublicationOfRights.CancellationProcedure

namespace QuebecLaw.PublicationOfRights

example : article3066ReducesHypothec (.declaresTenderValid true) true = true := rfl
example : article3066ReducesHypothec (.declaresTenderValid false) true = false := rfl
example : article3066ReducesHypothec .grantsDebtorsRequestForReductionAndTransferToTenderedOrDepositedProperty
    true = true := rfl
example : article3066ReducesHypothec .grantsDebtorsRequestForReductionAndTransferToTenderedOrDepositedProperty
    false = false := rfl

example : (Article3066_1AddressCancellationApplication.mk true true true true true).complies =
    true := rfl
example : (Article3066_1AddressCancellationApplication.mk true true false true true).complies =
    false := rfl
example : article3066_1RegistrarMayCancelOwnInitiative true = true := rfl
example : Article3066_2JudicialNoticeCancellationBasis.dismissalJudgmentRegistered.cancelsNotice =
    true := rfl
example : Article3066_2JudicialNoticeCancellationBasis.clerksDiscontinuanceCertificatePresented.cancelsNotice =
    true := rfl
example : article3066_2WillNoticeCancellationComplies true true false true = true := rfl
example : article3066_2WillNoticeCancellationComplies true false false true = false := rfl
example : article3066_2WillNoticeCancellationComplies true true true true = false := rfl
example : article3066_2WillNoticeCancellationComplies true true false false = false := rfl

example : (Article3067LifeRightCancellationBasis.livingHolderOrBeneficiary true).complies =
    true := rfl
example : (Article3067LifeRightCancellationBasis.livingHolderOrBeneficiary false).complies =
    false := rfl
example : (Article3067LifeRightCancellationBasis.deceasedHolderOrBeneficiary true false).complies =
    false := rfl
example : (Article3067LifeRightCancellationBasis.deceasedHolderOrBeneficiary true true).complies =
    true := rfl

example : (Article3068StateHypothecFiling.attorneyGeneralCertificate true true).complies =
    true := rfl
example : (Article3068StateHypothecFiling.ministerOfRevenueCertificate true false true).complies =
    false := rfl
example : (Article3068StateHypothecFiling.ministerOfRevenueCertificate true true true).complies =
    true := rfl
example : (Article3068StateHypothecFiling.governmentOrderCopy false).complies = false := rfl

example : article3069ExtinguishedRightRegistrationCancelled (.some .saleUnderJudicialAuthority) true =
    true := rfl
example : article3069ExtinguishedRightRegistrationCancelled (.some .saleUnderJudicialAuthority) false =
    false := rfl
example : article3069ExtinguishedRightRegistrationCancelled none true = false := rfl
example : article3069RegistrarCancelsRelatedEntry .noticeRequiringAbandonmentOfTakingInPayment true =
    true := rfl
example : article3069RegistrarCancelsRelatedEntry .other true = false := rfl
example : article3069NonSaleCancellationComplies true true .bailiff = true := rfl
example : article3069NonSaleCancellationComplies true true (.courtClerk false) = false := rfl
example : article3069NonSaleCancellationComplies true false .personDesignatedToConductSale =
    false := rfl

example : article3070TaxSaleCancellations .actOfRedemptionRegistered = ⟨true, true⟩ := rfl
example : article3070TaxSaleCancellations .definitiveMunicipalOrSchoolSaleRegistered = ⟨true, true⟩ :=
  rfl
example : article3070TaxSaleCancellations .listPresentedShowingImmovableNotSold = ⟨true, false⟩ :=
  rfl

example : (Article3071StateResourceNotice.mk true true true true false).effects =
    ⟨true, true, false⟩ := rfl
example : (Article3071StateResourceNotice.mk true true true true true).effects =
    ⟨true, true, true⟩ := rfl
example : (Article3071StateResourceNotice.mk false true true true true).effects =
    ⟨false, false, false⟩ := rfl
example : (Article3071StateResourceNotice.mk true true true false true).effects =
    ⟨false, false, false⟩ := rfl
example : article3071CadastreMinisterMayCancelImmatriculation true = true := rfl

private def onlyLandComplies : Article2981Register → Bool
  | .land => true
  | .personalAndMovableRealRights => false

example : article3072ReductionApplicationComplies .land onlyLandComplies = true := rfl
example : article3072ReductionApplicationComplies .personalAndMovableRealRights onlyLandComplies =
    false := rfl
example : article3072_1LandApplicationRequiresPropertyDescription true = true := rfl
example : article3072_1LandApplicationRequiresPropertyDescription false = false := rfl
example : article3072_2LandApplicationRequiresSeparateHypothecApplications 2 false false =
    true := rfl
example : article3072_2LandApplicationRequiresSeparateHypothecApplications 1 false false =
    false := rfl
example : article3072_2LandApplicationRequiresSeparateHypothecApplications 3 true false =
    false := rfl
example : article3072_2LandApplicationRequiresSeparateHypothecApplications 3 false true =
    false := rfl

example : article3073JudgmentBasedCancellationOrReductionAdmissible false = false := rfl
example : article3073JudgmentBasedCancellationOrReductionAdmissible true = true := rfl
example : article3073RegistrationJudgmentProvisionalExecutionPermitted = false := rfl
example : Article3073ClerkCertificateBasis.judgmentNotSusceptibleOfAppeal.clerkMustIssue =
    true := rfl
example : (Article3073ClerkCertificateBasis.judgmentRevocationPeriodWithoutMotion 29).clerkMustIssue =
    false := rfl
example : (Article3073ClerkCertificateBasis.judgmentRevocationPeriodWithoutMotion 30).clerkMustIssue =
    true := rfl

example : (Article3073_1FamilyNoticeFacts.mk true true true true .notarialNoticeSignedByNotary).complies =
    true := rfl
example : (Article3073_1FamilyNoticeFacts.mk true true true false .certifiedByAdvocate).complies =
    false := rfl
example : (Article3073_1FamilyNoticeFacts.mk true true true true .other).complies = false := rfl

example : article3074MayCancelAccessoryRegistrationOrReference true true = true := rfl
example : article3074MayCancelAccessoryRegistrationOrReference true false = false := rfl
example : article3074_1LandRegistrarMayCancelAddressOwnInitiative true = true := rfl
example : article3075MaySeekCancellationOfPriorCancellation true true = true := rfl
example : article3075CancellationEntryMayBeCancelled false true = false := rfl
example : article3075CancellationEntryMayBeCancelled true true = true := rfl
example : article3075ThirdPersonsRightProtected true true = true := rfl
example : article3075ThirdPersonsRightProtected true false = false := rfl
example : article3075_1CombinedApplicationTreatment true = .combinedPurposesExpresslyIdentified := rfl
example : article3075_1CombinedApplicationTreatment false = .registrarOnlyBoundToRegisterRight := rfl

end QuebecLaw.PublicationOfRights
