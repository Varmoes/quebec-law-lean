namespace QuebecLaw.FrenchLanguage

/-- Language classifications used by the Charter's opening provisions. -/
inductive CharterLanguage where
  | french
  | english
  | other
  deriving DecidableEq

def section1OfficialLanguage : CharterLanguage := .french

def section1CommonLanguage : CharterLanguage := .french

def section1FoundationOfIdentityAndDistinctCulture (language : CharterLanguage) : Bool :=
  decide (language = .french)

inductive CommunicationProvider where
  | civilAdministration
  | healthOrSocialServices
  | otherProviderGovernedByHealthAndSocialServicesSystemAct
  | otherProviderGovernedByInuitAndNaskapiHealthAndSocialServicesAct
  | publicUtility
  | professionalOrder
  | professionalOrderMember (section35Permit : Bool)
  | collegeOrUniversity
  | workersAssociation
  | enterprise (doesBusinessInQuebec : Bool)
  | other

def section2FrenchCommunicationRight : CommunicationProvider → Bool
  | .professionalOrderMember hasPermit => hasPermit
  | .enterprise doesBusinessInQuebec => doesBusinessInQuebec
  | .other => false
  | _ => true

def section3FrenchSpeechRight (inDeliberativeAssembly : Bool) : Bool :=
  inDeliberativeAssembly

def section4FrenchWorkRight (worker : Bool) : Bool :=
  worker

def section5FrenchConsumerInformationAndServiceRight (consumerOfGoodsOrServices : Bool) : Bool :=
  consumerOfGoodsOrServices

def section6FrenchInstructionRight (eligibleForInstructionInQuebec : Bool) : Bool :=
  eligibleForInstructionInQuebec

def section6_1FrenchLearningServicesRight
    (domiciledInQuebec servicesProvidedAndOfferedUnderSections88_12And88_13 : Bool) : Bool :=
  domiciledInQuebec && servicesProvidedAndOfferedUnderSections88_12And88_13

inductive InstructionLevel where
  | elementary
  | secondary
  | college
  | other
  deriving DecidableEq

def section6_1InstitutionalFrenchInstructionRight
    (domiciledInQuebec receivesInstitutionalInstructionInEnglish : Bool)
    (level : InstructionLevel) : Bool :=
  domiciledInQuebec && receivesInstitutionalInstructionInEnglish && decide (level ≠ .other)

def section6_1FrenchInstructionOutcomeComplies
    (receivedThatInstructionThroughoutElementarySecondaryAndCollege
      sufficientFrenchSkillsToInteractThriveAndParticipateInQuebecSociety : Bool) : Bool :=
  !receivedThatInstructionThroughoutElementarySecondaryAndCollege ||
    sufficientFrenchSkillsToInteractThriveAndParticipateInQuebecSociety

def section6_2FrenchJusticeAndLegislationRight : CharterLanguage := .french

def section7LanguageOfLegislatureAndCourts : CharterLanguage := .french

structure BilingualStep where
  inFrench : Bool
  inEnglish : Bool

def BilingualStep.complies (step : BilingualStep) : Bool :=
  step.inFrench && step.inEnglish

def section7BillComplies (printed published passed assented : BilingualStep) : Bool :=
  printed.complies && published.complies && passed.complies && assented.complies

def section7StatuteComplies (printed published : BilingualStep) : Bool :=
  printed.complies && published.complies

def section7Section133ActComplies
    (madePassedOrIssued printed published : BilingualStep) : Bool :=
  madePassedOrIssued.complies && printed.complies && published.complies

def section7VersionsEquallyAuthoritative (textCoveredByParagraph1Or2 : Bool) : Bool :=
  textCoveredByParagraph1Or2

def section7CourtLanguageProtected (language : CharterLanguage) : Bool :=
  decide (language = .french ∨ language = .english)

def section7_1FrenchTextPrevails
    (coveredStatuteRegulationOrOtherAct bilingualDiscrepancy
      properlyResolvedByOrdinaryInterpretation : Bool) : Bool :=
  coveredStatuteRegulationOrOtherAct && bilingualDiscrepancy &&
    !properlyResolvedByOrdinaryInterpretation

structure NonSection133ActLanguages where
  french : Bool
  otherLanguage : Bool

def NonSection133ActLanguages.complies (step : NonSection133ActLanguages)
    (recognizedUnderSection29_1 : Bool) : Bool :=
  step.french && (!step.otherLanguage || recognizedUnderSection29_1)

def section8ActComplies (recognizedUnderSection29_1 : Bool)
    (drawnUp adopted published : NonSection133ActLanguages) : Bool :=
  drawnUp.complies recognizedUnderSection29_1 && adopted.complies recognizedUnderSection29_1 &&
    published.complies recognizedUnderSection29_1

def section8FrenchTextPrevails (recognizedUnderSection29_1 bilingualDiscrepancy : Bool) : Bool :=
  recognizedUnderSection29_1 && bilingualDiscrepancy

inductive Section9Status where
  | suspended
  | operative
  deriving DecidableEq

def section9StatusInBilingualSource : Section9Status := .suspended

def section9TranslationAndPaymentRequired
    (status : Section9Status) (englishPleadingFromLegalPerson : Bool) : Bool :=
  decide (status = .operative) && englishPleadingFromLegalPerson

def section9TranslationAndPaymentComply
    (status : Section9Status)
    (englishPleadingFromLegalPerson attachedFrenchTranslationCertifiedByCertifiedTranslator
      legalPersonBearsCost : Bool) : Bool :=
  !section9TranslationAndPaymentRequired status englishPleadingFromLegalPerson ||
    (attachedFrenchTranslationCertifiedByCertifiedTranslator && legalPersonBearsCost)

end QuebecLaw.FrenchLanguage
