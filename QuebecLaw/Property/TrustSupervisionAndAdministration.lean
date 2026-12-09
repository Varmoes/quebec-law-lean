namespace QuebecLaw.Property

inductive TrustBeneficiaryContext where
  | personal
  | privatePurpose
  | socialPurpose
  deriving Repr, DecidableEq

def article1285AcceptancePresumedAndDispositionAllowed (constitutedByGratuitousTitle : Bool) :
    Bool :=
  constitutedByGratuitousTitle

/-- A beneficiary of a gratuitously constituted trust may renounce at any time,
subject to the applicable form. -/
def article1285RenunciationRequiresNotarialActEnMinute : TrustBeneficiaryContext → Bool
  | .personal | .privatePurpose => true
  | .socialPurpose => false

inductive TrustBeneficiaryRight where
  | fruitsAndRevenues (hasSameRankCoBeneficiaries hasSecondRankBeneficiaries : Bool)
  | capital
  deriving Repr, DecidableEq

inductive TrustLapsedBeneficiaryRightRecipient where
  | fruitsAndRevenueCoBeneficiaries
  | secondRankFruitsAndRevenueBeneficiaries
  | capitalBeneficiaries
  deriving Repr, DecidableEq

/-- Applies on renunciation or lapse. The applicable recipients take proportionately. -/
def article1286RecipientGroup : TrustBeneficiaryRight → TrustLapsedBeneficiaryRightRecipient
  | .fruitsAndRevenues true _ => .fruitsAndRevenueCoBeneficiaries
  | .fruitsAndRevenues false true => .secondRankFruitsAndRevenueBeneficiaries
  | .fruitsAndRevenues false false | .capital => .capitalBeneficiaries

inductive TrustAdministrationSupervisor where
  | settlor
  | settlorsHeirs
  | beneficiariesIncludingFutureBeneficiaries
  | legallyDesignatedPersonOrBody
  deriving Repr, DecidableEq

def article1287Supervisors (settlorDied : Bool) (context : TrustBeneficiaryContext)
    (lawProvidesDesignatedSupervision : Bool) : List TrustAdministrationSupervisor :=
  [if settlorDied then .settlorsHeirs else .settlor, .beneficiariesIncludingFutureBeneficiaries] ++
    (if context != .personal && lawProvidesDesignatedSupervision then [.legallyDesignatedPersonOrBody]
      else [])

/-- The statement upon constitution includes the trust's nature, object and term,
and the trustee's name and address. -/
def article1288StatementRequired (context : TrustBeneficiaryContext)
    (subjectToLegallyDesignatedSupervision : Bool) : Bool :=
  context != .personal && subjectToLegallyDesignatedSupervision

def article1288TrusteeMustAllowExaminationAndProvideRequestedMaterial
    (context : TrustBeneficiaryContext) (designatedSupervisorRequested : Bool) : Bool :=
  article1288StatementRequired context designatedSupervisorRequested

inductive TrustBeneficiaryRightsRepresentation where
  | personalTrustRepresentativeDesignatedBySettlorAndAccepted
  | seekCourtAppointmentOnTrusteeOrInterestedPersonApplication
  | publicCuratorMayExerciseForPrivateTrust
  | noRouteEstablishedUnderThisArticle
  deriving Repr, DecidableEq

/-- A personal-trust designation or appointment can be of the Public Curator. -/
def article1289RepresentationRoute (context : TrustBeneficiaryContext)
    (personalBeneficiaryNotConceived settlorsDesignatedCuratorAccepted
      noPersonEvenFutureOrDeterminableCanBenefit : Bool) : TrustBeneficiaryRightsRepresentation :=
  match context with
  | .personal =>
      if !personalBeneficiaryNotConceived then .noRouteEstablishedUnderThisArticle
      else if settlorsDesignatedCuratorAccepted then .personalTrustRepresentativeDesignatedBySettlorAndAccepted
      else .seekCourtAppointmentOnTrusteeOrInterestedPersonApplication
  | .privatePurpose =>
      if noPersonEvenFutureOrDeterminableCanBenefit then .publicCuratorMayExerciseForPrivateTrust
      else .noRouteEstablishedUnderThisArticle
  | .socialPurpose => .noRouteEstablishedUnderThisArticle

inductive TrustInterestedActor where
  | settlor
  | beneficiary
  | otherInterestedPerson
  | other
  deriving Repr, DecidableEq

inductive TrustActionAgainstTrustee where
  | compelObligationOrNecessaryAct
  | enjoinHarmfulAct
  | removeTrustee
  | impugnAct (fraudOfTrustPatrimonyOrBeneficiaryRights : Bool)
  deriving Repr, DecidableEq

/-- A contrary stipulation does not bar the actions in this article. -/
def article1290ActorMaySeek (actor : TrustInterestedActor) (action : TrustActionAgainstTrustee) :
    Bool :=
  actor != .other &&
    match action with
    | .impugnAct fraudulent => fraudulent
    | _ => true

inductive TrusteeJudicialParticipationBarrier where
  | refusesOrNeglects (sufficientReason : Bool)
  | prevented
  | other
  deriving Repr, DecidableEq

def article1291CourtMayAuthorizeActingInTrusteesPlace (actor : TrustInterestedActor)
    (barrier : TrusteeJudicialParticipationBarrier) : Bool :=
  actor != .other &&
    match barrier with
    | .refusesOrNeglects sufficientReason => !sufficientReason
    | .prevented => true
    | .other => false

inductive TrustFraudParticipantRole where
  | trustee
  | settlor
  | beneficiary
  | other
  deriving Repr, DecidableEq

def article1292SolidarilyLiable (role : TrustFraudParticipantRole)
    (participated actDefraudedCreditorsOfSettlorOrTrustPatrimony : Bool) : Bool :=
  role != .other && participated && actDefraudedCreditorsOfSettlorOrTrustPatrimony

inductive AdditionToTrustPatrimonyInstrument where
  | contract
  | will
  | other
  deriving Repr, DecidableEq

def article1293TransferMayIncreasePatrimony (instrument : AdditionToTrustPatrimonyInstrument)
    (compliesWithTrustConstitutionRules : Bool) : Bool :=
  instrument != .other && compliesWithTrustConstitutionRules

/-- Qualifying property joins the existing trust patrimony under the constituting act. -/
def article1293TransferAloneConfersSettlorRights : Bool :=
  false

inductive TrustPurposeModificationOption where
  | terminateTrust
  | substituteClosestSocialPurpose
  | amendConstitutingAct
  deriving Repr, DecidableEq

/-- Lists the substantive judicial options. Filing and notice requirements are assessed separately. -/
def article1294JudicialOptions (context : TrustBeneficiaryContext)
    (originalIntentNoLongerMet interestedPersonApplied newMeasuresBetterRespectIntentOrFacilitateTrust :
      Bool) : List TrustPurposeModificationOption :=
  if originalIntentNoLongerMet then
    if !interestedPersonApplied then []
    else if context == .socialPurpose then [.terminateTrust, .substituteClosestSocialPurpose]
    else [.terminateTrust]
  else if newMeasuresBetterRespectIntentOrFacilitateTrust then [.amendConstitutingAct]
  else []

inductive TrustModificationNoticeRecipient where
  | settlor
  | trustee
  | beneficiary
  | settlorsSuccessionLiquidator
  | settlorsHeirs
  | designatedSupervisor
  deriving Repr, DecidableEq

/-- The flags identify which additional recipients are applicable. -/
def article1295NoticeRecipients (beneficiaryApplicable liquidatorApplicable heirsApplicable
    legallyDesignatedSupervisionApplies : Bool) : List TrustModificationNoticeRecipient :=
  [.settlor, .trustee] ++ (if beneficiaryApplicable then [.beneficiary] else []) ++
    (if liquidatorApplicable then [.settlorsSuccessionLiquidator] else []) ++
    (if heirsApplicable then [.settlorsHeirs] else []) ++
    (if legallyDesignatedSupervisionApplies then [.designatedSupervisor] else [])

inductive TrustTerminationEvent where
  | rightsOfAllCapitalAndRevenueBeneficiariesRenouncedOrLapsed
  | expiryOfTermOrFulfilmentOfCondition
  | purposeAttained
  | courtConfirmsPurposeImpossible
  | other
  deriving Repr, DecidableEq

def article1296TrustTerminates (event : TrustTerminationEvent) : Bool :=
  event != .other

inductive TerminatedTrustPropertyRecipient where
  | entitledPersons
  | settlorOrHeirsForRemainingProperty
  | socialPurposeSuccessor
  deriving Repr, DecidableEq

/-- Article 1298 is the special route for a social trust terminating by impossibility. -/
def articles1297And1298PropertyRecipient (context : TrustBeneficiaryContext)
    (terminatesByImpossibility beneficiaryExists : Bool) : TerminatedTrustPropertyRecipient :=
  if context == .socialPurpose && terminatesByImpossibility then .socialPurposeSuccessor
  else if beneficiaryExists then .entitledPersons
  else .settlorOrHeirsForRemainingProperty

/-- The proposed successor is a trust, legal person, or other group of persons. -/
def article1298DesignationRequirementsMet
    (courtDesignated entityDedicatedToClosestPurpose trusteeRecommended
      designatedSupervisorApplicable adviceObtained : Bool) : Bool :=
  courtDesignated && entityDedicatedToClosestPurpose && trusteeRecommended &&
    (!designatedSupervisorApplicable || adviceObtained)

def article1299AssumesAdministrationOfPropertyOfOthers (chargedWithAnotherPersonsPropertyOrPatrimony :
    Bool) : Bool :=
  chargedWithAnotherPersonsPropertyOrPatrimony

def article1299ThisTitleApplies (anotherRegimeAppliesUnderLawActOrCircumstances : Bool) : Bool :=
  !anotherRegimeAppliesUnderLawActOrCircumstances

def article1300RemunerationEntitlement
    (actsWithRightAndAuthorization administrationGratuitousUnderLawActOrCircumstances : Bool) :
    Bool :=
  actsWithRightAndAuthorization && !administrationGratuitousUnderLawActOrCircumstances

inductive AdministratorRemunerationBasis where
  | fixedByActUsageOrLaw
  | determinedByValueOfServices
  deriving Repr, DecidableEq

/-- For an administrator entitled to remuneration. Identifies the statutory bases
without deciding which act, usage or law governs a particular administration. -/
def article1300RemunerationBases : List AdministratorRemunerationBasis :=
  [.fixedByActUsageOrLaw, .determinedByValueOfServices]

def article1301SimpleAdministrationActRequired (necessaryToPreserveProperty
    usefulToMaintainOrdinarilyIntendedUse : Bool) : Bool :=
  necessaryToPreserveProperty || usefulToMaintainOrdinarilyIntendedUse

inductive SimpleAdministrationRightOrDuty where
  | collectFruitsAndRevenues
  | exercisePropertyRights
  | collectClaimsAndGiveAcquittance
  | exerciseSecuritiesRights
  deriving Repr, DecidableEq

def article1302RightsAndDuties : List SimpleAdministrationRightOrDuty :=
  [.collectFruitsAndRevenues, .exercisePropertyRights, .collectClaimsAndGiveAcquittance,
    .exerciseSecuritiesRights]

end QuebecLaw.Property
