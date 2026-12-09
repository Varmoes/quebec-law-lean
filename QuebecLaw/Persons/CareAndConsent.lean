namespace QuebecLaw.Persons

structure Article13EmergencyFacts where
  medicalEmergency : Bool
  lifeInDangerOrIntegrityThreatened : Bool
  consentUnavailableInDueTime : Bool
  careUnusualBecameUselessOrConsequencesPotentiallyIntolerable : Bool
  deriving Repr

def Article13EmergencyFacts.consentNotRequired (facts : Article13EmergencyFacts) : Bool :=
  facts.medicalEmergency && facts.lifeInDangerOrIntegrityThreatened &&
    facts.consentUnavailableInDueTime &&
    !facts.careUnusualBecameUselessOrConsequencesPotentiallyIntolerable

inductive Article14RequiredCareConsenter where
  | minorPersonally
  | parentalAuthorityHolder
  | tutor
  | other
  deriving Repr, DecidableEq

/-- Assumes required care of a minor. Refusal and inability to consent are separate issues. -/
def article14RequiredCareConsentSourceAllowed (consenter : Article14RequiredCareConsenter)
    (minorAtLeastFourteen : Bool) : Bool :=
  match consenter with
  | .minorPersonally => minorAtLeastFourteen
  | .parentalAuthorityHolder | .tutor => true
  | .other => false

def article14ParentOrTutorMustBeInformed (minorAtLeastFourteen
    conditionRequiresStayingInCoveredEstablishmentOverTwelveHours : Bool) : Bool :=
  minorAtLeastFourteen && conditionRequiresStayingInCoveredEstablishmentOverTwelveHours

inductive Article15AdultConsentRoute where
  | mandataryOrTutor
  | marriedCivilUnionOrDeFactoSpouse
  | closeRelativeOrPersonWithSpecialInterest
  | outsideArticle15
  deriving Repr, DecidableEq

structure Article15AdultRequiredCareFacts where
  adultIncapacityAscertained : Bool
  noAdvanceMedicalDirectives : Bool
  representedByMandataryOrTutor : Bool
  spouseCanConsent : Bool
  deriving Repr

def Article15AdultRequiredCareFacts.consentRoute (facts : Article15AdultRequiredCareFacts) :
    Article15AdultConsentRoute :=
  if !(facts.adultIncapacityAscertained && facts.noAdvanceMedicalDirectives) then .outsideArticle15
  else if facts.representedByMandataryOrTutor then .mandataryOrTutor
  else if facts.spouseCanConsent then .marriedCivilUnionOrDeFactoSpouse
  else .closeRelativeOrPersonWithSpecialInterest

inductive Article16AuthorizationRoute where
  | courtAuthorizationRequired
  | parentalAuthorityOrTutorConsentSufficesForMinorRefusalException
  | noCourtRequirementEstablishedUnderArticle16
  deriving Repr, DecidableEq

structure Article16RefusalFacts where
  requiredCareSubstitutePreventedOrUnjustifiablyRefuses : Bool
  incapableAdultCategoricallyRefuses : Bool
  hygienicCareOrEmergencyForAdultRefusal : Bool
  minorAtLeastFourteenRefuses : Bool
  emergencyWithLifeInDangerOrIntegrityThreatenedForMinor : Bool
  deriving Repr

/-- Article 16 refusal routes. The general emergency rule in art. 13 is assessed separately. -/
def Article16RefusalFacts.authorizationRoute (facts : Article16RefusalFacts) :
    Article16AuthorizationRoute :=
  if facts.requiredCareSubstitutePreventedOrUnjustifiablyRefuses ||
      (facts.incapableAdultCategoricallyRefuses && !facts.hygienicCareOrEmergencyForAdultRefusal) then
    .courtAuthorizationRequired
  else if facts.minorAtLeastFourteenRefuses then
    if facts.emergencyWithLifeInDangerOrIntegrityThreatenedForMinor then
      .parentalAuthorityOrTutorConsentSufficesForMinorRefusalException
    else .courtAuthorizationRequired
  else .noCourtRequirementEstablishedUnderArticle16

/-- The minor aged fourteen or more may consent alone unless both elevated-risk conditions apply. -/
def article17MinorMayConsentAloneToNonrequiredCare (minorAtLeastFourteen seriousHealthRisk
    possibleGraveAndPermanentEffects : Bool) : Bool :=
  minorAtLeastFourteen && !(seriousHealthRisk && possibleGraveAndPermanentEffects)

def article18NonrequiredCareConsentRequirementsMet (personUnderFourteenOrUnableToConsent
    authorizedParentMandataryOrTutorConsented seriousHealthRisk possibleGraveAndPermanentEffects
    courtAuthorized : Bool) : Bool :=
  personUnderFourteenOrUnableToConsent && authorizedParentMandataryOrTutorConsented &&
    (!(seriousHealthRisk || possibleGraveAndPermanentEffects) || courtAuthorized)

inductive Article19AlienationAuthority where
  | capableAdult (adultConsented riskNotDisproportionate : Bool)
  | minorOrIncapableAdult (authorizedParentMandataryOrTutorConsented courtAuthorized
      partCapableOfRegeneration noSeriousHealthRisk : Bool)
  deriving Repr, DecidableEq

def Article19AlienationAuthority.meetsAuthorityRequirements
    (authority : Article19AlienationAuthority) : Bool :=
  match authority with
  | .capableAdult consented proportionate => consented && proportionate
  | .minorOrIncapableAdult consented court regenerative noSeriousRisk =>
    consented && court && regenerative && noSeriousRisk

def article20AdultResearchConsentRequirementsMet (capableAdultConsented riskNotDisproportionate
    researchEthicsCommitteeApprovedAndMonitors : Bool) : Bool :=
  capableAdultConsented && riskNotDisproportionate && researchEthicsCommitteeApprovedAndMonitors

inductive Article21BenefitType where
  | soleSubject (potentialBenefitToSubjectsHealth : Bool)
  | group (potentialBenefitToPersonsOfSameAgeCategoryDiseaseOrHandicap : Bool)
  deriving Repr, DecidableEq

structure Article21ResearchQualifications where
  riskProportionateGivenHealthAndPersonalCondition : Bool
  expectedBenefit : Article21BenefitType
  personUnderstandsNatureAndConsequencesAndObjects : Bool
  competentResearchEthicsCommitteeApprovedAndMonitors : Bool
  deriving Repr

def Article21ResearchQualifications.meetsCommonRequirements
    (facts : Article21ResearchQualifications) : Bool :=
  let qualifyingBenefit := match facts.expectedBenefit with
    | .soleSubject benefit | .group benefit => benefit
  facts.riskProportionateGivenHealthAndPersonalCondition && qualifyingBenefit &&
    !facts.personUnderstandsNatureAndConsequencesAndObjects &&
    facts.competentResearchEthicsCommitteeApprovedAndMonitors

structure Article21AdultAlternateConsentFacts where
  adultNotRepresentedByMandataryOrTutor : Bool
  researchInvolvesOnlyMinimalRisk : Bool
  suddenIncapacity : Bool
  researchMustOccurPromptlyAfterConditionArises : Bool
  noTimeToDesignateLegalRepresentative : Bool
  competentCommitteeDeterminedApplicableRequirementsMet : Bool
  deriving Repr

def Article21AdultAlternateConsentFacts.careConsenterEligible
    (facts : Article21AdultAlternateConsentFacts) : Bool :=
  facts.competentCommitteeDeterminedApplicableRequirementsMet &&
    ((facts.adultNotRepresentedByMandataryOrTutor && facts.researchInvolvesOnlyMinimalRisk) ||
      (facts.suddenIncapacity && facts.researchMustOccurPromptlyAfterConditionArises &&
        facts.noTimeToDesignateLegalRepresentative))

inductive Article21ResearchConsenter where
  | authorizedParentOrTutorForMinor
  | minorPersonally (atLeastFourteen competentCommitteeFindsMinimalRiskAndJustifiedCircumstances :
      Bool)
  | authorizedMandataryOrTutorForIncapableAdult
  | qualifiedRequiredCareConsenterForIncapableAdult (facts : Article21AdultAlternateConsentFacts)
  | other
  deriving Repr

def Article21ResearchConsenter.authorityEstablished (consenter : Article21ResearchConsenter) : Bool :=
  match consenter with
  | .authorizedParentOrTutorForMinor | .authorizedMandataryOrTutorForIncapableAdult => true
  | .minorPersonally atLeastFourteen committeeFinds => atLeastFourteen && committeeFinds
  | .qualifiedRequiredCareConsenterForIncapableAdult facts => facts.careConsenterEligible
  | .other => false

def article21ResearchConsentRequirementsMet (facts : Article21ResearchQualifications)
    (consenter : Article21ResearchConsenter) (consentActuallyGiven : Bool) : Bool :=
  facts.meetsCommonRequirements && consenter.authorityEstablished && consentActuallyGiven

inductive Article22ResearchConsentSource where
  | livingPerson
  | authorizedConsenterForLivingPerson
  | qualifiedRequiredCareConsenterForDeceasedPerson
  | other
  deriving Repr, DecidableEq

def article22ResearchUseConsentEstablished (bodyPartRemovedInCourseOfCare personDeceased
    consentGiven : Bool) (source : Article22ResearchConsentSource) : Bool :=
  bodyPartRemovedInCourseOfCare && consentGiven && match source with
    | .livingPerson | .authorizedConsenterForLivingPerson => !personDeceased
    | .qualifiedRequiredCareConsenterForDeceasedPerson => personDeceased
    | .other => false

structure Article23CourtConsultationFacts where
  expertsConsulted : Bool
  consultedApplicableParentMandataryTutorAndTutorshipCouncil : Bool
  personOpinionObtained : Bool
  obtainingPersonsOpinionImpossible : Bool
  deriving Repr

def Article23CourtConsultationFacts.requiredConsultationsComplete
    (facts : Article23CourtConsultationFacts) : Bool :=
  facts.expertsConsulted && facts.consultedApplicableParentMandataryTutorAndTutorshipCouncil &&
    (facts.personOpinionObtained || facts.obtainingPersonsOpinionImpossible)

/-- The court may also obtain an opinion from a person showing special interest. -/
def article23CourtMayConsultSpecialInterestPerson (personShowsSpecialInterest : Bool) : Bool :=
  personShowsSpecialInterest

def article23CourtMustRespectRefusal (personRefused careRequiredByStateOfHealth : Bool) : Bool :=
  personRefused && !careRequiredByStateOfHealth

inductive Article24ConsentSubject where
  | nonrequiredCare
  | alienationOfBodyPart
  | researchPotentiallyInterferingWithIntegrity
  deriving Repr, DecidableEq

inductive Article24ConsentForm where
  | written
  | nonwrittenResearchConsent (ethicsCommitteeJustifiedAndApprovedEvidenceMethodFollowed : Bool)
  | other
  deriving Repr, DecidableEq

def article24ConsentFormComplies (subject : Article24ConsentSubject) (form : Article24ConsentForm) :
    Bool :=
  match subject, form with
  | _, .written => true
  | .researchPotentiallyInterferingWithIntegrity, .nonwrittenResearchConsent approved => approved
  | _, _ => false

def article24MayWithdrawCoveredConsentVerballyAtAnyTime : Bool :=
  true

def article25AlienationPaymentAndRepetitionRuleMet (gratuitous repeated healthRisk :
    Bool) : Bool :=
  gratuitous && !(repeated && healthRisk)

inductive Article25ResearchFinancialReturn where
  | none
  | indemnityForLossAndInconvenienceOnly
  | otherFinancialReward
  deriving Repr, DecidableEq

def Article25ResearchFinancialReturn.permitted (payment : Article25ResearchFinancialReturn) :
    Bool :=
  decide (payment ≠ .otherFinancialReward)

end QuebecLaw.Persons
