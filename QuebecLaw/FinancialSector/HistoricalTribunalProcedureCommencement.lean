namespace QuebecLaw.FinancialSector.HistoricalTribunalProcedureCommencement

/-- The founding text was made under the predecessor Bureau name. Historical version
applicability includes any intervening amendments and transitional rules. -/
def foundingTextApplicable (date : Nat) (foundingVersionVerified : Bool) : Bool :=
  date >= 20041125 && date < 20230331 && foundingVersionVerified

def procedureObjectivesRespected1 (naturalJustice equalityOfParties : Bool) : Bool :=
  naturalJustice && equalityOfParties

def requestInScope2 (underSection93 underSection94 : Bool) : Bool :=
  underSection93 || underSection94

def compatibleProcedureAvailable3 (applicableProvisionAbsent compatibleWithLawOrRules : Bool) :
    Bool :=
  applicableProvisionAbsent && compatibleWithLawOrRules

def nonPublicOrderDefectMayAffect3 (contraryProvisionAbsent defectUnremedied
    remedyWasPossible : Bool) : Bool :=
  contraryProvisionAbsent && defectUnremedied && remedyWasPossible

inductive ProceduralRole4 where
  | administrativeAuthority
  | board
  | chair
  | secretary
  | tribunal

/-- Classification of the roles by the source specified in section 4. -/
def roleSource4 : ProceduralRole4 → String
  | .administrativeAuthority => "Agence nationale or self-regulatory organization"
  | .board => "Bureau de décision et de révision en valeurs mobilières"
  | .chair => "Bureau chair or member designated by the chair"
  | .secretary => "Bureau secretary or representative"
  | .tribunal => "Board member or members hearing the matter"

def irregularProceedingMayBeAccepted5 (written defectOrIrregularity conditionsConsideredFair :
    Bool) : Bool :=
  written && defectOrIrregularity && conditionsConsideredFair

def reliefAvailable6 (unableToActOtherwiseForSeriousReasons noSeriousHarmToOtherParty : Bool) :
    Bool :=
  unableToActOtherwiseForSeriousReasons && noSeriousHarmToOtherParty

def secretariatOpen7 (juridicalWeekday : Bool) (minuteOfDay : Nat) : Bool :=
  juridicalWeekday && 540 <= minuteOfDay && minuteOfDay < 1020

def documentAssistanceRequired8 (requested : Bool) : Bool :=
  requested

inductive DayClass9 where
  | saturdayOrSunday
  | januaryFirstOrSecond
  | goodFriday
  | easterMonday
  | mondayBeforeMay25
  | june24
  | july1
  | firstMondaySeptember
  | secondMondayOctober
  | december24_25_26_31
  | otherGovernmentHoliday
  | ordinary
  deriving DecidableEq

def nonJuridical9 (day : DayClass9) : Bool :=
  day != .ordinary

def expiryDay10 (normalExpiry : DayClass9) (normalDay nextJuridicalDay : Nat) : Nat :=
  if nonJuridical9 normalExpiry then nextJuridicalDay else normalDay

def countedDays11 (clearDays : Bool) (elapsedDays : Nat) : Nat :=
  if clearDays then elapsedDays - 1 else elapsedDays

def hearingMayBeOmitted12 (grantingUncontestedApplication allPartiesConsent
    calledPartyAbsentWithoutAcceptedJustificationOrRefusesHearing
    imperativeUnder323_7 opportunityWithin15Days : Bool) : Bool :=
  grantingUncontestedApplication || allPartiesConsent ||
    calledPartyAbsentWithoutAcceptedJustificationOrRefusesHearing ||
    (imperativeUnder323_7 && opportunityWithin15Days)

def joinderAvailable13 (substantiallySameQuestions suitablyCombinedSubjects
    chairOrSubstituteWhereChairUnable : Bool) : Bool :=
  (substantiallySameQuestions || suitablyCombinedSubjects) && chairOrSubstituteWhereChairUnable

def preferentialHearingRequestSufficient14 (requestSubstantiated : Bool) : Bool :=
  requestSubstantiated

def filingDirectionSatisfied15 (requiredNotesAndAuthoritiesFiledWithSecretary
    copyCountAndTimeConditionsMet : Bool) : Bool :=
  requiredNotesAndAuthoritiesFiledWithSecretary && copyCountAndTimeConditionsMet

inductive ServiceMethod16 where
  | bailiff
  | registeredOrCertifiedMail
  | faxBetweenAdvocates
  | other

def ordinaryServiceMethodAllowed16 (initiatesProceedings : Bool) : ServiceMethod16 → Bool
  | .bailiff | .registeredOrCertifiedMail => true
  | .faxBetweenAdvocates => !initiatesProceedings
  | .other => false

def serviceProofSufficient16 (applicableProof filedWithSecretariat : Bool) : Bool :=
  applicableProof && filedWithSecretariat

inductive FilingMethod17 where
  | atSecretariat
  | byMailToSecretariat
  | byCourierToSecretariat
  | other
  deriving DecidableEq

def signedApplicationFilingSufficient17 (signedByApplicantOrAdvocate : Bool)
    (method : FilingMethod17) : Bool :=
  signedByApplicantOrAdvocate && method != .other

structure ApplicationContents18 where
  factsIncluded : Bool
  applicantAndApplicableAdvocateDetails : Bool
  groundsAlleged : Bool
  legalAndRegulatoryProvisions : Bool
  conclusionsSought : Bool
  reviewApplication : Bool
  timely : Bool
  contestedDecisionIncluded : Bool

def applicationContentsSufficient18 (f : ApplicationContents18) : Bool :=
  f.factsIncluded && f.applicantAndApplicableAdvocateDetails && f.groundsAlleged &&
    f.legalAndRegulatoryProvisions && f.conclusionsSought &&
    (!f.reviewApplication || (f.timely && f.contestedDecisionIncluded))

def imperativeApplicationSufficient19 (swornAffidavitSupportsFactsAndImperativeReasons : Bool) :
    Bool :=
  swornAffidavitSupportsFactsAndImperativeReasons

def oralApplicationAuthorized20 (tribunalOrBoardAuthorized : Bool) : Bool :=
  tribunalOrBoardAuthorized

def filingDate21 (dateReceivedAtSecretariat : Nat) : Nat :=
  dateReceivedAtSecretariat

def interventionServiceSufficient22 (copyServedOnAgency proofFiledWithSecretariat : Bool) : Bool :=
  copyServedOnAgency && proofFiledWithSecretariat

inductive GazetteEdition where
  | french
  | english

def ordinaryApplicationServiceSufficient23 (edition : GazetteEdition)
    (boardDecidesOtherwise imperativeApplication servedOtherParty proceedingAndSupportIncluded :
      Bool) : Bool :=
  boardDecidesOtherwise || imperativeApplication ||
    (servedOtherParty && match edition with
      | .french => true
      | .english => proceedingAndSupportIncluded)

end QuebecLaw.FinancialSector.HistoricalTribunalProcedureCommencement
