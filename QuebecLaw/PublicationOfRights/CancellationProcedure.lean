import QuebecLaw.PublicationOfRights.RegistrationPapers

namespace QuebecLaw.PublicationOfRights

inductive Article3066ReductionJudgment where
  | declaresTenderValid (identifiesPersonEntitledWhereApplicable : Bool)
  | grantsDebtorsRequestForReductionAndTransferToTenderedOrDepositedProperty
  | other
  deriving Repr, DecidableEq

/-- The monetary deposit is for payment of the hypothecated claim. -/
def article3066ReducesHypothec (judgment : Article3066ReductionJudgment)
    (judgmentRegistered : Bool) : Bool :=
  judgmentRegistered &&
    match judgment with
    | .declaresTenderValid entitlementIdentified => entitlementIdentified
    | .grantsDebtorsRequestForReductionAndTransferToTenderedOrDepositedProperty => true
    | .other => false

structure Article3066_1AddressCancellationApplication where
  interestedApplicant : Bool
  referencesConstitutingAct : Bool
  referencesActTerminatingIndivisionForCoOwner : Bool
  identifiesCoOwner : Bool
  statesAddressRegistrationNumber : Bool
  deriving Repr

def Article3066_1AddressCancellationApplication.complies
    (facts : Article3066_1AddressCancellationApplication) : Bool :=
  facts.interestedApplicant && facts.referencesConstitutingAct &&
    facts.referencesActTerminatingIndivisionForCoOwner && facts.identifiesCoOwner &&
    facts.statesAddressRegistrationNumber

def article3066_1RegistrarMayCancelOwnInitiative (registrarAwareIndivisionEnded : Bool) : Bool :=
  registrarAwareIndivisionEnded

inductive Article3066_2JudicialNoticeCancellationBasis where
  | dismissalJudgmentRegistered
  | cancellationOrderRegistered
  | clerksDiscontinuanceCertificatePresented
  | other
  deriving Repr, DecidableEq

def Article3066_2JudicialNoticeCancellationBasis.cancelsNotice
    (basis : Article3066_2JudicialNoticeCancellationBasis) : Bool :=
  decide (basis ≠ .other)

def article3066_2WillNoticeCancellationComplies (interestedApplicant
    threeYearsSinceSuccessionOpenedElapsed willPublishedWithinThreeYears
    accompaniedByTestatorsActOfDeath : Bool) : Bool :=
  interestedApplicant && threeYearsSinceSuccessionOpenedElapsed && !willPublishedWithinThreeYears &&
    accompaniedByTestatorsActOfDeath

inductive Article3067LifeRightCancellationBasis where
  | livingHolderOrBeneficiary (consented : Bool)
  | deceasedHolderOrBeneficiary (actOfDeathPresented identityAffidavitPresented : Bool)
  deriving Repr, DecidableEq

/-- Applies to the right ending at death and the hypothec securing it. -/
def Article3067LifeRightCancellationBasis.complies
    (basis : Article3067LifeRightCancellationBasis) : Bool :=
  match basis with
  | .livingHolderOrBeneficiary consented => consented
  | .deceasedHolderOrBeneficiary actOfDeath affidavit => actOfDeath && affidavit

inductive Article3068StateHypothecFiling where
  | attorneyGeneralCertificate (issuerAuthorized certificateStatesExtinguishedOrReduced : Bool)
  | ministerOfRevenueCertificate (issuerAuthorized
      hypothecCreatedUnderActAdministeredByMinister certificateStatesExtinguishedOrReduced : Bool)
  | governmentOrderCopy (certifiedByClerkOfExecutiveCouncil : Bool)
  | other
  deriving Repr, DecidableEq

/-- Each certificate category includes the officials and designates specified in art. 3068. -/
def Article3068StateHypothecFiling.complies (filing : Article3068StateHypothecFiling) :
    Bool :=
  match filing with
  | .attorneyGeneralCertificate authorized statesEffect => authorized && statesEffect
  | .ministerOfRevenueCertificate authorized underAct statesEffect =>
    authorized && underAct && statesEffect
  | .governmentOrderCopy certified => certified
  | .other => false

inductive Article3069ExtinguishingRealization where
  | exerciseOfHypothecaryRights
  | saleUnderJudicialAuthority
  | definitiveSaleForUnpaidPropertyTaxes
  deriving Repr, DecidableEq

/-- The optional realization is the established cause extinguishing the right. -/
def article3069ExtinguishedRightRegistrationCancelled
    (realizationExtinguishingRight : Option Article3069ExtinguishingRealization)
    (correspondingSaleOrTakingInPaymentRegistered : Bool) : Bool :=
  realizationExtinguishingRight.isSome && correspondingSaleOrTakingInPaymentRegistered

inductive Article3069RelatedEntry where
  | executionNotice
  | seizureMinutes
  | saleNoticeOrPriorNotice
  | advanceNoticeOfRemedyOrRight
  | noticeRequiringAbandonmentOfTakingInPayment
  | other
  deriving Repr, DecidableEq

/-- The entry is related to the qualifying realization. -/
def article3069RegistrarCancelsRelatedEntry (entry : Article3069RelatedEntry)
    (correspondingSaleOrTakingInPaymentRegistered : Bool) : Bool :=
  correspondingSaleOrTakingInPaymentRegistered && decide (entry ≠ .other)

inductive Article3069NonSaleCertificateIssuer where
  | bailiff
  | personDesignatedToConductSale
  | courtClerk (applicable : Bool)
  | other
  deriving Repr, DecidableEq

def Article3069NonSaleCertificateIssuer.authorized
    (issuer : Article3069NonSaleCertificateIssuer) : Bool :=
  match issuer with
  | .bailiff | .personDesignatedToConductSale => true
  | .courtClerk applicable => applicable
  | .other => false

/-- The classified entry is a notice or minutes covered by the non-sale certificate rule. -/
def article3069NonSaleCancellationComplies (entryCovered
    certificatePresentedEvidencingSaleDidNotProceed : Bool)
    (issuer : Article3069NonSaleCertificateIssuer) : Bool :=
  entryCovered && certificatePresentedEvidencingSaleDidNotProceed && issuer.authorized

def article3069LandCancellationApplicationMayUseSummary : Bool := true

inductive Article3070CancellationTrigger where
  | definitiveMunicipalOrSchoolSaleRegistered
  | actOfRedemptionRegistered
  | listPresentedShowingImmovableNotSold
  | other
  deriving Repr, DecidableEq

structure Article3070TaxSaleCancellations where
  priorNoticeOfTaxSaleCancelled : Bool
  adjudicationCancelled : Bool
  deriving Repr, DecidableEq

def article3070TaxSaleCancellations (trigger : Article3070CancellationTrigger) :
    Article3070TaxSaleCancellations :=
  match trigger with
  | .definitiveMunicipalOrSchoolSaleRegistered | .actOfRedemptionRegistered => ⟨true, true⟩
  | .listPresentedShowingImmovableNotSold => ⟨true, false⟩
  | .other => ⟨false, false⟩

def article3070CancellationApplicationMayUseSummary : Bool := true

structure Article3071StateResourceNotice where
  rightNotExemptFromRegistration : Bool
  responsibleMinisterNotifiedRegistrarOfAbandonmentOrRevocation : Bool
  describesRight : Bool
  identifiesLandFile : Bool
  situsImmatriculated : Bool
  deriving Repr

structure Article3071StateResourceCancellation where
  registrationCancelled : Bool
  enteredOnRightAndUnderlyingImmovableLandFiles : Bool
  ministerResponsibleForCadastreToBeInformed : Bool
  deriving Repr, DecidableEq

def Article3071StateResourceNotice.effects (notice : Article3071StateResourceNotice) :
    Article3071StateResourceCancellation :=
  let qualifies := notice.rightNotExemptFromRegistration &&
    notice.responsibleMinisterNotifiedRegistrarOfAbandonmentOrRevocation &&
    notice.describesRight && notice.identifiesLandFile
  ⟨qualifies, qualifies, qualifies && notice.situsImmatriculated⟩

/-- Once informed, the cadastral minister may cancel the right's immatriculation ex officio. -/
def article3071CadastreMinisterMayCancelImmatriculation
    (informedByLandRegistrarOfQualifyingImmatriculatedSitus : Bool) : Bool :=
  informedByLandRegistrarOfQualifyingImmatriculatedSitus

def article3072ReductionApplicationComplies (appropriateRegister : Article2981Register)
    (compliesWithRulesOf : Article2981Register → Bool) : Bool :=
  compliesWithRulesOf appropriateRegister

/-- The land-register exception concerns reduction of the situs itself. -/
def article3072_1LandApplicationRequiresPropertyDescription (reducesSitusOfRegisteredRight :
    Bool) : Bool :=
  reducesSitusOfRegisteredRight

def article3072_2LandApplicationRequiresSeparateHypothecApplications (hypothecCount : Nat)
    (sameImmovable sameDebtor : Bool) : Bool :=
  decide (2 ≤ hypothecCount) && !sameImmovable && !sameDebtor

def article3073JudgmentBasedCancellationOrReductionAdmissible (judgmentFinal : Bool) :
    Bool :=
  judgmentFinal

/-- The bar covers correction, reduction and cancellation of a registration. -/
def article3073RegistrationJudgmentProvisionalExecutionPermitted : Bool := false

inductive Article3073ClerkCertificateBasis where
  | judgmentNotSusceptibleOfAppeal
  | appealPeriodElapsedWithoutAppeal
  | judgmentRevocationPeriodWithoutMotion (fullDaysSinceJudgment : Nat)
  | other
  deriving Repr, DecidableEq

def Article3073ClerkCertificateBasis.clerkMustIssue
    (basis : Article3073ClerkCertificateBasis) : Bool :=
  match basis with
  | .judgmentNotSusceptibleOfAppeal | .appealPeriodElapsedWithoutAppeal => true
  | .judgmentRevocationPeriodWithoutMotion days => decide (30 ≤ days)
  | .other => false

inductive Article3073_1FamilyNoticeCertification where
  | certifiedByNotary
  | certifiedByAdvocate
  | notarialNoticeSignedByNotary
  | other
  deriving Repr, DecidableEq

structure Article3073_1FamilyNoticeFacts where
  qualifyingFamilyJudgmentOrderingCancellationOrReduction : Bool
  noticeFiledWithLandRegistrar : Bool
  pertinentExtractOfOperativePart : Bool
  pertinentExtractOfReferencedAgreementWhereApplicable : Bool
  certification : Article3073_1FamilyNoticeCertification
  deriving Repr

/-- Finality of the underlying judgment is tested under art. 3073. -/
def Article3073_1FamilyNoticeFacts.complies (notice : Article3073_1FamilyNoticeFacts) : Bool :=
  notice.qualifyingFamilyJudgmentOrderingCancellationOrReduction &&
    notice.noticeFiledWithLandRegistrar && notice.pertinentExtractOfOperativePart &&
    notice.pertinentExtractOfReferencedAgreementWhereApplicable &&
    decide (notice.certification ≠ .other)

def article3074MayCancelAccessoryRegistrationOrReference (principalRegistrationCancelled
    accessoryRightOrReference : Bool) : Bool :=
  principalRegistrationCancelled && accessoryRightOrReference

def article3074_1LandRegistrarMayCancelAddressOwnInitiative
    (addressLostEffectBecausePrincipalRegistrationCancelled : Bool) : Bool :=
  addressLostEffectBecausePrincipalRegistrationCancelled

def article3075MaySeekCancellationOfPriorCancellation (interestedApplicant
    cancellationWithoutRightOrMadeInError : Bool) : Bool :=
  interestedApplicant && cancellationWithoutRightOrMadeInError

def article3075CancellationEntryMayBeCancelled (courtOrderedCancellation
    cancellationWithoutRightOrMadeInError : Bool) : Bool :=
  courtOrderedCancellation && cancellationWithoutRightOrMadeInError

def article3075ThirdPersonsRightProtected (thirdPersonInGoodFaith
    thirdPersonPublishedRightAfterDefectiveCancellation : Bool) : Bool :=
  thirdPersonInGoodFaith && thirdPersonPublishedRightAfterDefectiveCancellation

inductive Article3075_1CombinedApplicationTreatment where
  | combinedPurposesExpresslyIdentified
  | registrarOnlyBoundToRegisterRight
  deriving Repr, DecidableEq

def article3075_1CombinedApplicationTreatment (purposesExpresslyIdentifiedAsPrescribed : Bool) :
    Article3075_1CombinedApplicationTreatment :=
  if purposesExpresslyIdentifiedAsPrescribed then .combinedPurposesExpresslyIdentified
  else .registrarOnlyBoundToRegisterRight

end QuebecLaw.PublicationOfRights
