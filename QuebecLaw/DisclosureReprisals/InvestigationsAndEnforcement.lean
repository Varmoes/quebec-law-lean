namespace QuebecLaw.DisclosureReprisals.InvestigationsAndEnforcement

inductive MediationOutcome where
  | refused | endedWithoutSettlement | other
  deriving DecidableEq

/-- Section 18: qualifying mediation and consent are necessary, and competing recourse bars action. -/
def publicProtectorMayInvestigateOrRecommend (outcome : MediationOutcome)
    (complainantConsents tribunalRecourseExercised qualifyingCivilRecourseExercised : Prop) :
    Prop :=
  (outcome = .refused ∨ outcome = .endedWithoutSettlement) ∧ complainantConsents ∧
    ¬(tribunalRecourseExercised ∨ qualifyingCivilRecourseExercised)

def publicProtectorMustEndInvestigation
    (investigationOrAuditStarted qualifyingRecourseExercisedAfterStart : Prop) : Prop :=
  investigationOrAuditStarted ∧ qualifyingRecourseExercisedAfterStart

inductive PublicBodyCategory where
  | family | municipal | other

inductive RecommendationRecipient where
  | ministerOfFamilies | familyBodyBoard | naturalPersonDayCarePermitHolder
  | highestAdministrativeAuthority | ministerOfMunicipalAffairs | municipalBodyBoardOrCouncil
  | tiedLocalMunicipality | responsibleMinister

structure RecipientFacts where
  circumstancesWarrantAlternateMinister : Prop
  circumstancesWarrantAdditionalRecipient : Prop
  concernedBodyIsLocalMunicipality : Prop
  recipientMunicipalityHasTies : Prop

/-- Within each category, optional additional recipients are distinct from the primary routing. -/
def permittedRecommendationRecipient (category : PublicBodyCategory)
    (recipient : RecommendationRecipient) (facts : RecipientFacts) : Prop :=
  match category, recipient with
  | .family, .ministerOfFamilies => True
  | .family, .familyBodyBoard | .family, .naturalPersonDayCarePermitHolder =>
    facts.circumstancesWarrantAdditionalRecipient
  | .municipal, .highestAdministrativeAuthority | .other, .highestAdministrativeAuthority => True
  | .municipal, .ministerOfMunicipalAffairs | .other, .responsibleMinister =>
    facts.circumstancesWarrantAlternateMinister
  | .municipal, .municipalBodyBoardOrCouncil => facts.circumstancesWarrantAdditionalRecipient
  | .municipal, .tiedLocalMunicipality =>
    facts.circumstancesWarrantAdditionalRecipient ∧ ¬facts.concernedBodyIsLocalMunicipality ∧
      facts.recipientMunicipalityHasTies
  | _, _ => False

inductive AdministrativeAuthorityCase where
  | ordinary | section2Paragraph5Other | section2Paragraph5SchoolBoard | scheduleIIHealthInstitution

inductive AdministrativeAuthority where
  | dailyManagementOfficial | boardOfDirectors | councilOfCommissioners | santeQuebecPresidentCEO
  deriving DecidableEq

def highestAdministrativeAuthority : AdministrativeAuthorityCase → AdministrativeAuthority
  | .ordinary => .dailyManagementOfficial
  | .section2Paragraph5Other => .boardOfDirectors
  | .section2Paragraph5SchoolBoard => .councilOfCommissioners
  | .scheduleIIHealthInstitution => .santeQuebecPresidentCEO

/-- Section 19: unsatisfactory action within a reasonable time triggers written ministerial notice. -/
def writtenMinisterialNoticeRequired (recommendationsMade noSatisfactoryMeasureInReasonableTime :
    Prop) : Prop := recommendationsMade ∧ noSatisfactoryMeasureInReasonableTime

def mayReportToAssembly (recommendationsMade noSatisfactoryMeasureInReasonableTime
    protectorConsidersExpedient specialOrActivityReport : Prop) : Prop :=
  writtenMinisterialNoticeRequired recommendationsMade noSatisfactoryMeasureInReasonableTime ∧
    protectorConsidersExpedient ∧ specialOrActivityReport

/-- Section 20: discipline is discretionary and can reach dismissal. -/
def mayDisciplineUpToDismissal (employee prohibitedReprisalOrThreat seeksIdentificationBecauseOfDisclosure
    seeksIdentificationBecauseOfProtectedCooperation : Prop) : Prop :=
  employee ∧ (prohibitedReprisalOrThreat ∨ seeksIdentificationBecauseOfDisclosure ∨
    seeksIdentificationBecauseOfProtectedCooperation)

inductive OffenderClass where
  | naturalPerson | other

structure FineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq

/-- Section 21: penalty for a section 3 contravention. -/
def section21Offence (contravenesSection3 : Prop) : Prop := contravenesSection3

def reprisalFine : OffenderClass → FineRange
  | .naturalPerson => ⟨5000, 30000⟩
  | .other => ⟨15000, 250000⟩

/-- Section 22: interference, refusal of access or production, or interference with documents. -/
def section22Offence (hindersOrAttemptsToHinder refusesRequiredInformationOrDocument
    concealsOrDestroysRelevantDocument : Prop) : Prop :=
  hindersOrAttemptsToHinder ∨ refusesRequiredInformationOrDocument ∨
    concealsOrDestroysRelevantDocument

def obstructionFine : OffenderClass → FineRange
  | .naturalPerson => ⟨5000, 30000⟩
  | .other => ⟨15000, 100000⟩

inductive InducementMethod where
  | encouragement | advice | consent | authorization | order

/-- Section 23: committing the same offence by aid or by inducing its commission. -/
def sameOffenceByParticipation (underlyingOffenceUnderAct aidedByActOrOmission : Prop)
    (inducedBy : InducementMethod → Prop) : Prop :=
  underlyingOffenceUnderAct ∧ (aidedByActOrOmission ∨ ∃ method, inducedBy method)

/-- Section 24: both endpoints of the fine range are doubled on subsequent offence. -/
def fineForOffence (subsequent : Bool) (fine : FineRange) : FineRange :=
  if subsequent then ⟨2 * fine.minimumDollars, 2 * fine.maximumDollars⟩ else fine

/-- Section 25: knowledge-based prescription and independent outside limit. -/
def penalProceedingWithinPrescription (withinThreeYearsOfProsecutorKnowledge
    notMoreThanSevenYearsFromOffence : Prop) : Prop :=
  withinThreeYearsOfProsecutorKnowledge ∧ notMoreThanSevenYearsFromOffence

/-- Section 26: the Public Protector has a public information duty. -/
def publicInformationDutyMet (informedPublicAboutProtectionUnderAct : Prop) : Prop :=
  informedPublicAboutProtectionUnderAct

inductive IncorporatedDisclosureRule where
  | section11 | section11_1 | section13FirstTwoParagraphs | section14 | section14_1 | section17_0_1
  | sections26_2Through29 | section29_1FirstParagraph | section32

/-- Section 27: enumerated D-11.1 rules apply with adaptations within these functions. -/
def adaptedDisclosureRuleApplies (_rule : IncorporatedDisclosureRule)
    (publicProtectorActingUnderThisAct : Prop) : Prop := publicProtectorActingUnderThisAct

/-- Section 28: application to the Assembly is conditional on its Office's regulation. -/
def appliesToNationalAssembly (withinOfficeRegulationScope meetsOfficeRegulationConditions : Prop) :
    Prop := withinOfficeRegulationScope ∧ meetsOfficeRegulationConditions

structure AnnualIntegrityReport where
  complaintsByEntityClass : Prop
  mediations : Prop
  settlementsAfterMediation : Prop
  representedRecourses : Prop
  recourseSettlementsAndDiscontinuances : Prop
  section17RecommendationsCount : Prop
  recommendationsDeemedAppropriate : Prop

/-- Section 29: annual report preparation and inclusion in the activity report. -/
def completeAnnualIntegrityReport (deputyPreparedAnnually includedInActivityReport : Prop)
    (f : AnnualIntegrityReport) : Prop :=
  deputyPreparedAnnually ∧ includedInActivityReport ∧ f.complaintsByEntityClass ∧ f.mediations ∧
    f.settlementsAfterMediation ∧ f.representedRecourses ∧ f.recourseSettlementsAndDiscontinuances ∧
    f.section17RecommendationsCount ∧ f.recommendationsDeemedAppropriate

/-- Section 30: the Ethics Commissioner processes qualifying complaints against the Public Protector. -/
def ethicsCommissionerProcessesComplaint (believesSubjectedToSection3ReprisalOrThreat
    attributedToPublicProtector : Prop) : Prop :=
  believesSubjectedToSection3ReprisalOrThreat ∧ attributedToPublicProtector

def ethicsCommissionerAdaptsSection (sectionNumber : Nat) : Prop :=
  (1 ≤ sectionNumber ∧ sectionNumber ≤ 18) ∨ sectionNumber = 22 ∨
    sectionNumber = 27 ∨ sectionNumber = 29

/-- Section 31: the chair of the Conseil du trésor has administrative responsibility. -/
def ministerResponsibleForAdministration (ministerChairsConseilDuTresor : Prop) : Prop :=
  ministerChairsConseilDuTresor

end QuebecLaw.DisclosureReprisals.InvestigationsAndEnforcement
