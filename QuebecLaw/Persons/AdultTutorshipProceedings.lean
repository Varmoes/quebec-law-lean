namespace QuebecLaw.Persons

/-- Article 271. Application and effect are separate legal events. -/
def adultTutorshipApplicationMayPrecedeMajority (withinYearBeforeMajority : Bool) : Bool :=
  withinYearBeforeMajority

def anticipatoryAdultTutorshipJudgmentTakesEffect (personAttainsMajority : Bool) : Bool :=
  personAttainsMajority

inductive AdultTutorshipStage where
  | beforeImminentProceedings
  | beforeOtherProceedings
  | proceedings

/-- Article 272. Custody authority includes action on the court's own motion. -/
def courtMayDecideAdultCustody
    (proceedingsPending clearInabilityToCareForSelf custodyNeededToPreventSeriousInjury : Bool) :
    Bool :=
  proceedingsPending && clearInabilityToCareForSelf && custodyNeededToPreventSeriousInjury

def courtMayDesignateProvisionalPersonalProtectionOrRepresentation
    (stage : AdultTutorshipStage) (actionNeededToPreventSeriousInjury : Bool) : Bool :=
  match stage with
  | .beforeOtherProceedings => false
  | _ => actionNeededToPreventSeriousInjury

/-- Article 273. -/
def existingAdministrationActContinues
    (existingAdministrationAct revokedByCourtForSeriousReason : Bool) : Bool :=
  existingAdministrationAct && !revokedByCourtForSeriousReason

def managementOfAnothersBusinessRulesApply
    (adultMandate courtMandateUnderArticle444 : Bool) : Bool :=
  !adultMandate && !courtMandateUnderArticle444

/-- The pre-proceeding route modeled here requires both urgency and imminence. -/
def actorMayPerformEmergencyPreservationAct
    (stage : AdultTutorshipStage)
    (adultMandate courtMandateUnderArticle444 publicCuratorOrQualifiedApplicant
      emergency actRequiredToPreservePatrimony : Bool) : Bool :=
  let timingPermitsAction := match stage with
    | .beforeOtherProceedings => false
    | _ => true
  timingPermitsAction && managementOfAnothersBusinessRulesApply adultMandate courtMandateUnderArticle444 &&
    publicCuratorOrQualifiedApplicant && emergency && actRequiredToPreservePatrimony

inductive ProvisionalAdultPropertyRole where
  | specificAct
  | simpleAdministration

/-- Article 274. The imminent-application route is stated separately from the ordinary route. -/
def courtMayDesignateProvisionalPropertyActor
    (stage : AdultTutorshipStage) (_role : ProvisionalAdultPropertyRole)
    (mandate managementOfAnothersBusiness neededToPreventSeriousInjury : Bool) : Bool :=
  neededToPreventSeriousInjury && match stage with
    | .beforeImminentProceedings => true
    | .beforeOtherProceedings => false
    | .proceedings => !mandate && !managementOfAnothersBusiness

/-- Article 275, during or after proceedings. -/
def dwellingAndFurnishingsKeptAvailable (duringOrAfterProceedings : Bool) : Bool :=
  duringOrAfterProceedings

def ordinaryAdministrationAllowsDwellingAgreement
    (duringOrAfterProceedings precariousEnjoyment : Bool) : Bool :=
  duringOrAfterProceedings && precariousEnjoyment

def precariousEnjoymentCeasesOnReturn (precariousEnjoyment adultReturned : Bool) : Bool :=
  precariousEnjoyment && adultReturned

def disposalPermittedUnderAdultDwellingRule
    (necessaryOrInAdultsInterest councilAuthorized souvenirOrPersonalEffect compellingReason : Bool) :
    Bool :=
  necessaryOrInAdultsInterest && councilAuthorized && (!souvenirOrPersonalEffect || compellingReason)

def establishmentMustKeepPersonalEffectsAvailable
    (personalEffects keepingAvailablePossible : Bool) : Bool :=
  personalEffects && keepingAvailablePossible

structure AdultTutorshipInstitutionReview where
  councilCandidatesAdviceConsidered : Bool
  medicalAndPsychosocialEvidenceConsidered : Bool
  expressedWishesAndPreferencesConsidered : Bool
  autonomyConsidered : Bool
  adultGivenOpportunityToBeHeard : Bool
  hearingThroughRepresentative : Bool
  healthRequiresRepresentative : Bool

/-- Article 276. The opportunity encompasses the merits and, where applicable,
    tutorship terms and the proposed representative. -/
def AdultTutorshipInstitutionReview.meetsArticle276 (facts : AdultTutorshipInstitutionReview) :
    Bool :=
  facts.councilCandidatesAdviceConsidered && facts.medicalAndPsychosocialEvidenceConsidered &&
    facts.expressedWishesAndPreferencesConsidered && facts.autonomyConsidered &&
    facts.adultGivenOpportunityToBeHeard &&
    (!facts.hearingThroughRepresentative || facts.healthRequiresRepresentative)

/-- Article 277. -/
def adultTutorshipJudgmentReviewableAtAnyTime : Bool := true

inductive AdultReassessmentKind where
  | medical
  | psychosocial

/-- Article 278. Delays are measured in whole years in this check. -/
def adultReassessmentDeadlineWithinLimit
    (kind : AdultReassessmentKind) (years : Nat) (clearlyUnchangedSituation : Bool) : Bool :=
  match kind with
  | .medical => decide (years ≤ if clearlyUnchangedSituation then 10 else 5)
  | .psychosocial => decide (years ≤ 5)

structure AdultReassessmentDeadlineReview where
  assessmentRecommendationsConsidered : Bool
  natureOfIncapacityConsidered : Bool
  extentOfNeedsConsidered : Bool
  otherCircumstancesConsidered : Bool

def AdultReassessmentDeadlineReview.considersRequiredFactors
    (facts : AdultReassessmentDeadlineReview) : Bool :=
  facts.assessmentRecommendationsConsidered && facts.natureOfIncapacityConsidered &&
    facts.extentOfNeedsConsidered && facts.otherCircumstancesConsidered

def tutorMustEnsureAssessmentWithinFixedDeadline : Bool := true
def adultMayRequestReassessmentAtAnyTime : Bool := true

inductive AdultTutorshipReportGround where
  | situationChangedSufficiently
  | reassessmentDeadlineShouldChange

structure AdultTutorshipAssessorReport where
  statesGroundAndApplicableProposal : Bool
  sentToAdult : Bool
  sentToTutor : Bool
  sentToCompetentInstitutionalPerson : Bool
  competentPersonObtainedOtherReport : Bool
  otherReportCopiedToAdult : Bool
  otherReportCopiedToTutor : Bool
  competentPersonFiledBothReports : Bool
  tutorFiledReport : Bool

/-- Article 278.1. Institutional competence includes the statutory territorial fallback. -/
def AdultTutorshipAssessorReport.followsRequiredRoute
    (facts : AdultTutorshipAssessorReport) (ground : AdultTutorshipReportGround) : Bool :=
  facts.statesGroundAndApplicableProposal && facts.sentToAdult && facts.sentToTutor &&
    match ground with
    | .situationChangedSufficiently =>
      facts.sentToCompetentInstitutionalPerson && facts.competentPersonObtainedOtherReport &&
        facts.otherReportCopiedToAdult && facts.otherReportCopiedToTutor &&
        facts.competentPersonFiledBothReports
    | .reassessmentDeadlineShouldChange => facts.tutorFiledReport

/-- Article 279. Competence is under the law governing the institution providing care or services. -/
def competentPersonMustAttestAndFileCessation
    (competentPerson incapacityCeased needForRepresentationCeased : Bool) : Bool :=
  competentPerson && (incapacityCeased || needForRepresentationCeased)

def cessationReportContainsRequiredAssessments (medical psychosocial : Bool) : Bool :=
  medical && psychosocial

inductive AdultTutorshipReviewKind where
  | release
  | modification
  | reassessmentDeadline

structure AdultTutorshipReviewFiling where
  requiredReportsFiled : Bool
  clerkNotifiedAdultTutorAndQualifiedIntervenors : Bool
  thirtyDayNoticePeriodExpired : Bool
  objectionWithinPeriod : Bool

/-- Article 280. A clerk's attestation follows effect by operation of law. -/
def AdultTutorshipReviewFiling.takesEffectByLaw
    (facts : AdultTutorshipReviewFiling) (_kind : AdultTutorshipReviewKind) : Bool :=
  facts.requiredReportsFiled && facts.clerkNotifiedAdultTutorAndQualifiedIntervenors &&
    facts.thirtyDayNoticePeriodExpired && !facts.objectionWithinPeriod

def reviewAttestationMustBeSentWithoutDelay
    (takesEffectByLaw : Bool) : Bool :=
  takesEffectByLaw

/-- Articles 286–287. -/
def tutorHasSimpleAdministration (adultUnableToAdministerProperty : Bool) : Bool :=
  adultUnableToAdministerProperty

def tutorFollowsMinorPropertyAdministrationRules
    (adultUnableToAdministerProperty courtDecidedOtherwise : Bool) : Bool :=
  tutorHasSimpleAdministration adultUnableToAdministerProperty && !courtDecidedOtherwise

def adaptedCivilRightsRulesForMinorsApply (adultUnderTutorship : Bool) : Bool :=
  adultUnderTutorship

structure AdultTutorshipCapacityReview where
  facultiesConsidered : Bool
  medicalAndPsychosocialReportsConsidered : Bool
  applicableCouncilOrCandidatesAdviceConsidered : Bool
  adultsOpinionCanBeConsidered : Bool
  adultsOpinionConsidered : Bool

inductive AdultTutorshipActDesignation where
  | adultActsAlone
  | adultActsWithTutorAssistance
  | adultRequiresRepresentation

/-- Article 288. Designations, when necessary, are supplied by the court act by act. -/
def AdultTutorshipCapacityReview.considersRequiredFactors (facts : AdultTutorshipCapacityReview) :
    Bool :=
  facts.facultiesConsidered && facts.medicalAndPsychosocialReportsConsidered &&
    facts.applicableCouncilOrCandidatesAdviceConsidered &&
    (!facts.adultsOpinionCanBeConsidered || facts.adultsOpinionConsidered)

end QuebecLaw.Persons
