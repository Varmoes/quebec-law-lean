namespace QuebecLaw.PrivateInternationalLaw

def article3083NaturalPersonStatusAndCapacityLaw {Law : Type} (domicileLaw : Law) :
    Law :=
  domicileLaw

/-- The constituting law governs status and capacity, subject to the activity-place law for activities. -/
def article3083LegalPersonLaw {Law : Type} (constitutingLaw : Law)
    (activityPlaceLawForQuestion : Option Law) : Law :=
  activityPlaceLawForQuestion.getD constitutingLaw

def article3084MayApplyForumLawProvisionally (emergency seriousInconvenience
    toProtectPersonOrProperty : Bool) : Bool :=
  (emergency || seriousInconvenience) && toProtectPersonOrProperty

structure Article3084_1SexDesignationFacts where
  personBornInQuebecAndActDrawnUpThere : Bool
  domiciledOutsideQuebec : Bool
  changeImpossibleInDomicileState : Bool
  personRequestedChange : Bool
  quebecRequirementsOtherThanDomicileMet : Bool
  deriving Repr

def Article3084_1SexDesignationFacts.registrarMayChangeDesignation
    (facts : Article3084_1SexDesignationFacts) : Bool :=
  facts.personBornInQuebecAndActDrawnUpThere && facts.domiciledOutsideQuebec &&
    facts.changeImpossibleInDomicileState && facts.personRequestedChange &&
    facts.quebecRequirementsOtherThanDomicileMet

def Article3084_1SexDesignationFacts.registrarMayChangeGivenNames
    (facts : Article3084_1SexDesignationFacts) (necessary : Bool) : Bool :=
  facts.registrarMayChangeDesignation && necessary

/-- Applies to protection of incapable adults and tutorship to minors. -/
def article3085ProtectionRegimeLaw {Law : Type} (domicileLaw : Law) : Law :=
  domicileLaw

structure Article3085QuebecTutorshipFacts where
  minorOrIncapableAdultDomiciledOutsideQuebec : Bool
  hasPropertyOrRightsToExerciseInQuebec : Bool
  domicileLawDoesNotProvideRepresentative : Bool
  tutorCanRepresentInMatterUnderQuebecLaw : Bool
  deriving Repr

def Article3085QuebecTutorshipFacts.tutorMayBeAppointed
    (facts : Article3085QuebecTutorshipFacts) : Bool :=
  facts.minorOrIncapableAdultDomiciledOutsideQuebec &&
    facts.hasPropertyOrRightsToExerciseInQuebec &&
    facts.domicileLawDoesNotProvideRepresentative &&
    facts.tutorCanRepresentInMatterUnderQuebecLaw

def article3086CannotInvokeIncapacity (incapableUnderOwnDomicileLaw
    capableUnderCounterpartysDomicileLaw actEnteredIntoThere
    counterpartyWasOrShouldHaveBeenAware : Bool) : Bool :=
  incapableUnderOwnDomicileLaw && capableUnderCounterpartysDomicileLaw &&
    actEnteredIntoThere && !counterpartyWasOrShouldHaveBeenAware

def article3087LegalPersonCannotInvokeRepresentationRestriction
    (restrictionAbsentUnderCounterpartysDomicileLaw actEnteredIntoThere
     counterpartyWasOrShouldHaveBeenAwareByPositionOrRelationship : Bool) : Bool :=
  restrictionAbsentUnderCounterpartysDomicileLaw && actEnteredIntoThere &&
    !counterpartyWasOrShouldHaveBeenAwareByPositionOrRelationship

structure Article3088MarriageLaws (Law : Type) where
  firstSpouseEssentialValidity : Law
  secondSpouseEssentialValidity : Law
  formalValidity : Law
  deriving Repr, DecidableEq

def article3088MarriageLaws {Law : Type} (firstSpouseStatusLaw secondSpouseStatusLaw
    solemnizationPlaceLaw : Law) : Article3088MarriageLaws Law :=
  ⟨firstSpouseStatusLaw, secondSpouseStatusLaw, solemnizationPlaceLaw⟩

/-- Each input concerns a spouse who both is a minor at solemnization and is domiciled in Québec. -/
def article3088CourtAuthorizationRequired (firstSpouseQualifies secondSpouseQualifies : Bool) :
    Bool :=
  firstSpouseQualifies || secondSpouseQualifies

structure CommonResidenceLaws (Law : Type) where
  commonResidenceLaw : Option Law
  lastCommonResidenceLaw : Option Law
  deriving Repr, DecidableEq

def CommonResidenceLaws.firstAvailable {Law : Type} (residences : CommonResidenceLaws Law)
    (fallback : Law) : Law :=
  residences.commonResidenceLaw.getD (residences.lastCommonResidenceLaw.getD fallback)

inductive PartnersDomicileLaws (Law : Type) where
  | commonDomicile (law : Law)
  | differentStates (residences : CommonResidenceLaws Law)
  deriving Repr, DecidableEq

def PartnersDomicileLaws.selectWithFallback {Law : Type}
    (connections : PartnersDomicileLaws Law) (fallback : Law) : Law :=
  match connections with
  | .commonDomicile law => law
  | .differentStates residences => residences.firstAvailable fallback

def article3089MarriageEffectsLaw {Law : Type} (connections : PartnersDomicileLaws Law)
    (solemnizationPlaceLaw : Law) : Law :=
  connections.selectWithFallback solemnizationPlaceLaw

/-- The selected law governs separation from bed and board and its effects. -/
def article3090SeparationLaw {Law : Type} (connections : PartnersDomicileLaws Law)
    (forumLaw : Law) : Law :=
  connections.selectWithFallback forumLaw

/-- Both essential and formal validity use the law of the place of solemnization. -/
def article3090_1CivilUnionValidityLaw {Law : Type} (solemnizationPlaceLaw : Law) : Law :=
  solemnizationPlaceLaw

/-- For effects binding regardless of regime, determine the applicable domicile route first. -/
def article3090_1CivilUnionEffectsLaw {Law : Type} (bindingRegardlessOfRegime : Bool)
    (applicableMandatoryEffectsLaw solemnizationPlaceLaw : Law) : Law :=
  if bindingRegardlessOfRegime then applicableMandatoryEffectsLaw else solemnizationPlaceLaw

inductive Article3090_2DissolutionBasis (Law : Type) where
  | domicile (law : Law)
  | solemnization (law : Law)
  deriving Repr, DecidableEq

/-- The applicable, classified basis also governs effects of dissolution. -/
def Article3090_2DissolutionBasis.dissolutionAndEffectsLaw {Law : Type}
    (basis : Article3090_2DissolutionBasis Law) : Law :=
  match basis with
  | .domicile law | .solemnization law => law

inductive Article3090_3Fallback (Law : Type) where
  | applicableSolemnizationPlace (law : Law)
  | applicableDissolutionForum (law : Law)
  deriving Repr, DecidableEq

/-- With differing domiciles, the final statutory fallback is supplied for the issue being decided. -/
def article3090_3CivilUnionLaw {Law : Type} (residences : CommonResidenceLaws Law)
    (fallback : Article3090_3Fallback Law) : Law :=
  match fallback with
  | .applicableSolemnizationPlace law | .applicableDissolutionForum law =>
    residences.firstAvailable law

/-- The legally relevant child's birth-place law supplies the final fallback. -/
def article3090_4ParentalUnionEffectsLaw {Law : Type} (connections : PartnersDomicileLaws Law)
    (childBirthPlaceLaw : Law) : Law :=
  connections.selectWithFallback childBirthPlaceLaw

end QuebecLaw.PrivateInternationalLaw
