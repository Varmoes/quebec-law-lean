namespace QuebecLaw.CharterRights

def section24DeprivationComplies
    (deprivesLibertyOrRights groundsProvidedByLaw prescribedProcedureFollowed : Bool) : Bool :=
  !deprivesLibertyOrRights || (groundsProvidedByLaw && prescribedProcedureFollowed)

inductive SearchOrSeizure where
  | searchOfPlace
  | personalSearch
  | seizure

def section24_1MeasureProhibited (_measure : SearchOrSeizure) (unreasonable : Bool) : Bool :=
  unreasonable

def section25TreatmentComplies (arrestedOrDetained treatedHumanely treatedWithRespect : Bool) :
    Bool :=
  !arrestedOrDetained || (treatedHumanely && treatedWithRespect)

def section26CorrectionalTreatmentComplies
    (confinedInCorrectionalFacility separateRegime appropriateToSex appropriateToAge
      appropriateToPhysicalOrMentalCondition : Bool) : Bool :=
  !confinedInCorrectionalFacility ||
    (separateRegime && appropriateToSex && appropriateToAge &&
      appropriateToPhysicalOrMentalCondition)

def section27SeparationRequired
    (confinedInCorrectionalFacility pendingTrialOutcome finalJudgmentRendered : Bool) : Bool :=
  confinedInCorrectionalFacility && pendingTrialOutcome && !finalJudgmentRendered

def section28GroundsNoticeComplies (arrestedOrDetained groundsCommunicated
    informedPromptly inLanguageUnderstood : Bool) : Bool :=
  !arrestedOrDetained || (groundsCommunicated && informedPromptly && inLanguageUnderstood)

def section28_1ChargeNoticeComplies (isAccused specificOffenceCommunicated informedPromptly : Bool) :
    Bool :=
  !isAccused || (specificOffenceCommunicated && informedPromptly)

def section29AccessAndNoticeComply
    (arrestedOrDetained immediateOpportunityToAdviseNextOfKin
      accessToAdvocatesAssistanceWithoutDelay promptlyInformedOfBothRights : Bool) : Bool :=
  !arrestedOrDetained ||
    (immediateOpportunityToAdviseNextOfKin && accessToAdvocatesAssistanceWithoutDelay &&
      promptlyInformedOfBothRights)

def section30AppearanceOrReleaseComplies
    (arrestedOrDetained promptlyBroughtBeforeCompetentTribunal promptlyReleased : Bool) : Bool :=
  !arrestedOrDetained || promptlyBroughtBeforeCompetentTribunal || promptlyReleased

inductive ReleaseUndertakingSecurity where
  | noDepositOrSurety
  | deposit
  | surety
  | depositAndSurety

/-- The mode of security does not itself supply just cause to deny the right. -/
def section31DenialProhibited (_security : ReleaseUndertakingSecurity)
    (arrestedOrDetained deniedReleaseOnUndertakingToAppear justCause : Bool) : Bool :=
  arrestedOrDetained && deniedReleaseOnUndertakingToAppear && !justCause

def section32HabeasCorpusRight (deprivedOfLiberty : Bool) : Bool :=
  deprivedOfLiberty

def section32_1TrialTimingComplies (isAccused triedWithinReasonableTime : Bool) : Bool :=
  !isAccused || triedWithinReasonableTime

def section33PresumedInnocent (isAccused guiltyProvenAccordingToLaw : Bool) : Bool :=
  isAccused && !guiltyProvenAccordingToLaw

def section33_1CompulsionProhibited (isAccused atOwnTrial compelledToTestifyAgainstSelf : Bool) :
    Bool :=
  isAccused && atOwnTrial && compelledToTestifyAgainstSelf

inductive TribunalAdvocateRole where
  | representation
  | assistance

def section34AdvocateRight (_role : TribunalAdvocateRole) (personBeforeTribunal : Bool) : Bool :=
  personBeforeTribunal

def section35DefenceRightsRespected
    (isAccused fullAndCompleteDefence rightToExamineWitnesses rightToCrossExamineWitnesses : Bool) :
    Bool :=
  !isAccused || (fullAndCompleteDefence && rightToExamineWitnesses && rightToCrossExamineWitnesses)

end QuebecLaw.CharterRights
