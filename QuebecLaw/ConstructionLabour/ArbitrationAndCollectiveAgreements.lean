namespace QuebecLaw.ConstructionLabour.ArbitrationAndCollectiveAgreements

inductive ArbitrationForum where
  | arbitrator | council (members : Nat) (includesChair : Bool)

def validArbitrationForum : ArbitrationForum → Prop
  | .arbitrator => True
  | .council members chair => members = 3 ∧ chair = true

structure ArbitrationAgreement where
  written : Prop
  section61_1Dispute : Prop
  representativeAssociations : Nat
  associationsRepresentOverHalf : Prop
  employersAssociationAgrees : Prop
  mandatingSectorEmployerAssociations : Nat
  mandatesRepresentOverHalf : Prop
  relevantSectorEmployerAssociationAgrees : Prop

/-- Section 45: all disputes require a written agreement; the employer side differs by matter. -/
def validArbitrationAgreement (f : ArbitrationAgreement) (forum : ArbitrationForum) : Prop :=
  f.written ∧ validArbitrationForum forum ∧ 3 ≤ f.representativeAssociations ∧
    f.associationsRepresentOverHalf ∧
    (f.section61_1Dispute →
      f.employersAssociationAgrees ∧ 2 ≤ f.mandatingSectorEmployerAssociations ∧
        f.mandatesRepresentOverHalf) ∧
    (¬f.section61_1Dispute → f.relevantSectorEmployerAssociationAgrees)

inductive ArbitrationTerm where
  | appointment | feesAndExpenses | apportionment

def ministerMaySetArbitrationTerm (_term : ArbitrationTerm) (unsettledInAgreement : Prop) : Prop :=
  unsettledInAgreement

def ministerialTermBindsAsAgreement (validMinisterialDecision : Prop) : Prop :=
  validMinisterialDecision

def compliantPromptAgreementNotice (copySentToMinister ministerDecided partiesPromptlyInformed : Prop) :
    Prop := copySentToMinister ∧ (ministerDecided → partiesPromptlyInformed)

/-- Section 45.0.1: settlement efforts are discretionary. -/
def mayAttemptSettlement (considersAppropriate : Prop) : Prop := considersAppropriate

/-- Section 45.0.2: a valid council's majority must include its chair. -/
def councilDecisionSupported (supportingMembers : Nat) (chairSupports : Prop) : Prop :=
  2 ≤ supportingMembers ∧ supportingMembers ≤ 3 ∧ chairSupports

inductive LabourCodeReference where
  | section76 | sections79To91_1 | section92SecondSentence | section93 | sections139To140
  | section78

/-- Section 45.0.3: section 78 is specific to solo arbitration. -/
def labourCodeReferenceApplies (reference : LabourCodeReference) (forum : ArbitrationForum) : Prop :=
  match reference, forum with
  | .section78, .council _ _ => False
  | _, _ => True

def copiesOfAwardAndSchedulesCompliant (number : Nat) (arbitratorOrCouncilChair
    sentToMinister duplicateOriginalsOrTrueCopies schedulesIncluded : Prop) : Prop :=
  number = 3 ∧ arbitratorOrCouncilChair ∧ sentToMinister ∧ duplicateOriginalsOrTrueCopies ∧
    schedulesIncluded

/-- Section 45.1: unresolved matters fall within exclusive arbitral jurisdiction. -/
def arbitratorHasExclusiveJurisdiction (matterPreviouslyAgreed : Prop) : Prop :=
  ¬matterPreviouslyAgreed

def compliantDecisionBasis (mediationOccurred basedOnMediatorReport : Prop) : Prop :=
  mediationOccurred → basedOnMediatorReport

/-- Section 45.2: keep agreed terms subject to necessary consistency adaptations. -/
def mustRecordAgreedStipulation (agreementEvidencedInMediatorReport partiesAgreeOnDisputedMatter :
    Prop) : Prop := agreementEvidencedInMediatorReport ∨ partiesAgreeOnDisputedMatter

def agreedStipulationAmendmentPermitted (adaptationNecessaryForAwardConsistency : Prop) : Prop :=
  adaptationNecessaryForAwardConsistency

def bestFinalOfferClauseByClauseRequired (partiesRequest : Prop) : Prop := partiesRequest

/-- Section 45.3: an award cannot apply retroactively. -/
def awardTimingPermitted (awardDate effectDate : Nat) : Prop := awardDate ≤ effectDate

structure SectorActionFacts where
  mediationOccurred : Prop
  mediationPeriodOfNinetyDaysExpired : Prop
  dayAfterOrLaterThanAgreementToArbitrate : Prop
  matterUnderSection61_1 : Prop

/-- Section 45.4, first, fifth and sixth paragraphs, common to both language versions. -/
def sectorActionCommonPrerequisites (f : SectorActionFacts) : Prop :=
  f.mediationOccurred ∧ f.mediationPeriodOfNinetyDaysExpired ∧
    ¬f.dayAfterOrLaterThanAgreementToArbitrate ∧ ¬f.matterUnderSection61_1

inductive Section45_4Reading where
  | french | english

/-- Preserve the archived wording discrepancy instead of resolving it within Lean. -/
def versionSpecificActionTiming (reading : Section45_4Reading)
    (englishReferencedTwentyOneDaysExpired : Prop) : Prop :=
  match reading with
  | .french => True
  | .english => englishReferencedTwentyOneDaysExpired

def strikeRepresentativeness (reading : Section45_4Reading)
    (represented total : Nat) : Prop :=
  0 < total ∧ represented ≤ total ∧
    match reading with
    | .french => total < 2 * represented
    | .english => total ≤ 2 * represented

def strikeAuthorized (reading : Section45_4Reading) (f : SectorActionFacts)
    (englishReferencedTwentyOneDaysExpired sectorWide secretBallotVotingMajorities : Prop)
    (associations represented total : Nat) : Prop :=
  sectorActionCommonPrerequisites f ∧ versionSpecificActionTiming reading
    englishReferencedTwentyOneDaysExpired ∧ sectorWide ∧ secretBallotVotingMajorities ∧
    3 ≤ associations ∧ strikeRepresentativeness reading represented total

def lockoutAuthorized (reading : Section45_4Reading) (f : SectorActionFacts)
    (englishReferencedTwentyOneDaysExpired imposedByRelevantAssociation
    sectorWide secretBallot section44ConditionsAndProcedure : Prop) : Prop :=
  sectorActionCommonPrerequisites f ∧ versionSpecificActionTiming reading
    englishReferencedTwentyOneDaysExpired ∧ imposedByRelevantAssociation ∧ sectorWide ∧
    secretBallot ∧ section44ConditionsAndProcedure

def filingStartsSectorAction (properFilersFiledWithMinister : Prop) : Prop :=
  properFilersFiledWithMinister

def compliantActionNoticeCopies (copiedToParties copiedToCommission : Prop) : Prop :=
  copiedToParties ∧ copiedToCommission

/-- Section 46: sector breadth and one agreement, subject to Chapter VI.1. -/
def compliantSectorAgreementScope (allSectorTradesAndEmployments chapterVI_1Exception : Prop)
    (sectorAgreements : Nat) : Prop :=
  allSectorTradesAndEmployments ∧ (¬chapterVI_1Exception → sectorAgreements = 1)

def agreementAbsolutelyNull (constructionEmploymentTerms madeInAccordanceWithAct : Prop) : Prop :=
  constructionEmploymentTerms ∧ ¬madeInAccordanceWithAct

/-- Section 47: the negotiating parties' agreement applies sector-wide, with a four-year expiry cycle. -/
def appliesToWholeSector (madeBySectorNegotiatorsUnderAct : Prop) : Prop :=
  madeBySectorNegotiatorsUnderAct

def scheduledExpiryYear (year : Nat) : Prop := 2013 ≤ year ∧ (year - 2013) % 4 = 0

def april30ExpiryDeemedForSpecifiedProvisions (year : Nat)
    (forChapterIVOrSection42Or44_3 : Prop) : Prop :=
  scheduledExpiryYear year ∧ forChapterIVOrSection42Or44_3

/-- Section 48: filing and two public notices by the sector association, with a fallback filer. -/
def countedFilingRequirementsMet (copies newspapers : Nat) (validCopiesWithSchedules
    qualifyingDailyNewspapers noticePublished : Prop) : Prop :=
  copies = 3 ∧ newspapers = 2 ∧ validCopiesWithSchedules ∧ qualifyingDailyNewspapers ∧
    noticePublished

def onTimeSectorEmployerFiling (daysAfterMaking : Nat) : Prop := daysAfterMaking ≤ 10

def representativeMayFileAndPublish (sectorEmployerAssociationDefaulted : Prop) : Prop :=
  sectorEmployerAssociationDefaulted

def requiredAgreementDistributionComplete (ministerPromptlySentCertifiedFilingPackageToCommission
    sectorAssociationSentToEmployersAssociation representativeSentToMembers employersSentToMembers :
    Prop) : Prop :=
  ministerPromptlySentCertifiedFilingPackageToCommission ∧
    sectorAssociationSentToEmployersAssociation ∧ representativeSentToMembers ∧ employersSentToMembers

def agreementOperativeAfterFiling (filed : Prop) : Prop := filed

def operativeAgreementCoversFrom (filed : Bool) (signingDate : Nat)
    (specifiedEffectiveDate : Option Nat) : Option Nat :=
  if filed then some (specifiedEffectiveDate.getD signingDate) else none

/-- Section 48.1: the certified Commission copy is admissible with original weight. -/
def commissionCopyAdmissibleWithOriginalWeight (suitUnderAct printedUnderCommissionAuthority
    chairOrDesigneeCertifiedAgainstSection48Copy : Prop) : Prop :=
  suitUnderAct ∧ printedUnderCommissionAuthority ∧ chairOrDesigneeCertifiedAgainstSection48Copy

/-- Section 50: coverage extends to every employer and employee performing or causing covered work. -/
def clausesExecutableAgainstPerson (personIsEmployerOrEmployee performsOrCausesWorkInSector
    agreementOperative coveredDateReached : Prop) : Prop :=
  personIsEmployerOrEmployee ∧ performsOrCausesWorkInSector ∧ agreementOperative ∧ coveredDateReached

/-- Sections 52 and 53: compliant filing separately supports the presumption and obliges the clauses. -/
def agreementPresumedMadeAsPrescribed (filedInAccordanceWith48 : Prop) : Prop :=
  filedInAccordanceWith48

def allAgreementClausesObligatory (filedInAccordanceWith48 : Prop) : Prop :=
  filedInAccordanceWith48

/-- Section 53.1: interim job-site assignment compliance ends on Tribunal disposition if any. -/
def committeeAssignmentBindingNow (agreementProvidesCommittee affectedPersonOrAssociation
    committeeDecisionAppliesToSite tribunalHasDecidedConflict : Prop) : Prop :=
  agreementProvidesCommittee ∧ affectedPersonOrAssociation ∧
    committeeDecisionAppliesToSite ∧ ¬tribunalHasDecidedConflict

structure WageSolidarityFacts where
  subcontractorWagesDue : Prop
  contractingOrIntermediaryChainRole : Prop
  employerHasRequiredLicence : Prop
  sixMonthsFromEndOfEmployerWorkExpired : Prop
  timelyWageComplaintToCommission : Prop
  timelyCivilAction : Prop
  timelyCommissionClaimUnder122 : Prop

/-- Section 54: the six-month extinction rule operates only for licensed employers. -/
def subcontractWageSolidarity (f : WageSolidarityFacts) : Prop :=
  f.subcontractorWagesDue ∧ f.contractingOrIntermediaryChainRole ∧
    ((f.employerHasRequiredLicence ∧ f.sixMonthsFromEndOfEmployerWorkExpired) →
      f.timelyWageComplaintToCommission ∨ f.timelyCivilAction ∨ f.timelyCommissionClaimUnder122)

def clientWageSolidarity (clientContractedDirectlyOrByIntermediary contractorUnlicensed
    contractorOrSubcontractorWagesDue : Prop) : Prop :=
  clientContractedDirectlyOrByIntermediary ∧ contractorUnlicensed ∧ contractorOrSubcontractorWagesDue

end QuebecLaw.ConstructionLabour.ArbitrationAndCollectiveAgreements
