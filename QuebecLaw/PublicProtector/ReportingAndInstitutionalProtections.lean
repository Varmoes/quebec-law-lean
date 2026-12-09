namespace QuebecLaw.PublicProtector.ReportingAndInstitutionalProtections

/-- Sections 27 and 27.3: reports to the Assembly may be special or annual. -/
inductive AssemblyReportKind where
  | special | annual

/-- Section 27: discretionary written notice when the chief executive's response is inadequate. -/
def mayNotifyGovernmentInWriting (recommendedToChiefExecutive
    noSatisfactoryMeasureInReasonableTime : Prop) : Prop :=
  recommendedToChiefExecutive ∧ noSatisfactoryMeasureInReasonableTime

def mayReportUnremediedCase (_kind : AssemblyReportKind) (recommendedToChiefExecutive
    noSatisfactoryMeasureInReasonableTime considersExpedient : Prop) : Prop :=
  mayNotifyGovernmentInWriting recommendedToChiefExecutive
    noSatisfactoryMeasureInReasonableTime ∧ considersExpedient

/-- Section 27.1: prompt notice of results to the interested person or group. -/
def compliantInterventionResultNotice (recipientInterestsConcerned promptlyInformedOfResult : Prop) :
    Prop := recipientInterestsConcerned → promptlyInformedOfResult

/-- Section 27.2: annual minimum, body and accountable-person coverage, and per-intervention details. -/
def compliantChiefExecutiveSummary (sentAtLeastAnnually includesBodyAndAccountablePersonInterventions
    statesCount natureAndOutcomeForEach : Prop) : Prop :=
  sentAtLeastAnnually ∧ includesBodyAndAccountablePersonInterventions ∧
    statesCount ∧ natureAndOutcomeForEach

inductive ReformRecipient where
  | chiefExecutive | government

inductive ReformKind where
  | legislative | regulatory | administrative

/-- Section 27.3: proposed reforms address prejudicial situations noted in interventions. -/
def mayCallAttentionToReform (_recipient : ReformRecipient) (_reform : ReformKind)
    (prejudicialSituationNoted aimsToRemedyPreventRecurrenceOrSimilar consideredInPublicInterest :
      Prop) : Prop :=
  prejudicialSituationNoted ∧ aimsToRemedyPreventRecurrenceOrSimilar ∧ consideredInPublicInterest

def mayReportReformSituation (_kind : AssemblyReportKind)
    (qualifyingReformSituation considersExpedient : Prop) : Prop :=
  qualifyingReformSituation ∧ considersExpedient

inductive CommentSubject where
  | reportSubmittedToAssembly | completedIntervention | ongoingIntervention

/-- Section 27.4: distinguish the public-interest and involved-party-interest routes. -/
def mayCommentPublicly (subject : CommentSubject)
    (considersPublicInterest considersNecessaryForInvolvedInterests : Prop) : Prop :=
  match subject with
  | .reportSubmittedToAssembly => considersPublicInterest
  | .completedIntervention => considersPublicInterest ∨ considersNecessaryForInvolvedInterests
  | .ongoingIntervention => considersNecessaryForInvolvedInterests

/-- Section 28: prior calendar-year report, due September 30, with specified cases and corrections. -/
def annualReportCompliant (sentToAssemblyPresident bySeptember30 forPriorCalendarYear
    section26_2RecommendationCases section27NoticeCases applicableCorrectiveMeasures : Prop) : Prop :=
  sentToAssemblyPresident ∧ bySeptember30 ∧ forPriorCalendarYear ∧
    section26_2RecommendationCases ∧ section27NoticeCases ∧ applicableCorrectiveMeasures

/-- Section 29: the session status selects receipt or resumption as the tabling trigger. -/
def timelyAssemblyTabling (inSessionOnReceipt : Bool) (daysFromReceipt daysFromResumption : Nat) :
    Prop := (if inSessionOnReceipt then daysFromReceipt else daysFromResumption) ≤ 3

def compliantReportPublication (publishedByOfficialPublisher distributedByOfficialPublisher
    usesProtectorSpecifiedConditionsAndManner : Prop) : Prop :=
  publishedByOfficialPublisher ∧ distributedByOfficialPublisher ∧
    usesProtectorSpecifiedConditionsAndManner

inductive ProtectedOffice where
  | publicProtector | deputyPublicProtector | publicServant | employee

/-- Section 30: good-faith performance of official duties grounds immunity from proceedings. -/
def proceedingsBarredForOfficialAct (_role : ProtectedOffice)
    (officialAct inPerformanceOfDuties goodFaith : Prop) : Prop :=
  officialAct ∧ inPerformanceOfDuties ∧ goodFaith

inductive Remedy where
  | judicialReviewUnderCodeOfCivilProcedure | injunction

/-- Section 31: both listed remedies are barred against persons acting in official capacity. -/
def remedyBarredAgainstOfficial (_role : ProtectedOffice) (_remedy : Remedy)
    (actingInOfficialCapacity : Prop) : Prop :=
  actingInOfficialCapacity

inductive ImpugnedDisposition where
  | decision | order | injunction

/-- Section 32: a Court of Appeal judge may act summarily on application. -/
def maySummarilyAnnul (_disposition : ImpugnedDisposition)
    (courtOfAppealJudge application contraryToSection30Or31 : Prop) : Prop :=
  courtOfAppealJudge ∧ application ∧ contraryToSection30Or31

inductive StaffInformationRole where
  | deputyPublicProtector | publicServant | employee

/-- Section 33: unauthorized disclosure of information obtained in a listed staff role. -/
def unauthorizedDisclosureOffence (_role : StaffInformationRole)
    (obtainedInDuties disclosed dulyAuthorized : Prop) : Prop :=
  obtainedInDuties ∧ disclosed ∧ ¬dulyAuthorized

/-- Section 33.1: any section 22 contravention triggers the stated schedule. -/
def section22ContraventionOffence (contravenesSection22 : Prop) : Prop := contravenesSection22

structure FineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq

def disclosureOrSection22Fine : FineRange := ⟨5000, 30000⟩

/-- Section 33.2: double both fine endpoints for a subsequent offence. -/
def fineForRecidivism (subsequentOffence : Bool) (range : FineRange) : FineRange :=
  if subsequentOffence then ⟨2 * range.minimumDollars, 2 * range.maximumDollars⟩ else range

inductive Compulsion where
  | testimony | documentProduction

inductive InformationRequest where
  | access | correction

/-- Section 34: protected information is shielded from the listed compulsion and request routes. -/
def compulsionBarred (_role : ProtectedOffice) (compulsion : Compulsion)
    (informationObtainedInDuties documentContainsProtectedInformation : Prop) : Prop :=
  match compulsion with
  | .testimony => informationObtainedInDuties
  | .documentProduction => documentContainsProtectedInformation

def accessOrCorrectionBarred (_role : ProtectedOffice) (_request : InformationRequest)
    (informationObtainedInDuties : Prop) : Prop :=
  informationObtainedInDuties

inductive ReportPublication where
  | wholeReport | extract | summary

/-- Section 35: publication of a covered whole report is privileged, and other forms require good faith. -/
def publicationCivilActionBarred (publication : ReportPublication)
    (reportUnderAct actionBecauseOfPublication publicationInGoodFaith : Prop) : Prop :=
  reportUnderAct ∧ actionBecauseOfPublication ∧
    match publication with
    | .wholeReport => True
    | .extract | .summary => publicationInGoodFaith

end QuebecLaw.PublicProtector.ReportingAndInstitutionalProtections
