namespace QuebecLaw.CourtsOfJustice.CriminalTermsAndCourtOfQuebecJurisdiction

/-- Section 70. Original criminal jurisdiction and Part XXVII appeals, plus venue and justice-of-the-peace rules. -/
def superiorCourtCriminalJurisdiction
    (originalCriminalJurisdictionConferredByCompetentAuthority appealUnderCriminalCodePartXXVII
    : Prop) : Prop :=
  originalCriminalJurisdictionConferredByCompetentAuthority ∨ appealUnderCriminalCodePartXXVII

/-- Section 71. One judge is a quorum and may exercise the court's powers and jurisdiction. -/
def superiorCourtCriminalQuorum
    (judgesPresent : Nat) : Prop :=
  1 ≤ judgesPresent

/-- Section 73. Eligible clerk categories and bar on Québec advocacy while holding office. -/
def superiorCourtCriminalClerkEligible
    (superiorCourtClerk courtOfQuebecClerk : Prop) : Prop :=
  superiorCourtClerk ∨ courtOfQuebecClerk

/-- Section 74. Three original criminal terms per district per year. -/
def annualDistrictCriminalTermsComply
    (termsHeldInDistrict : Nat) : Prop :=
  3 ≤ termsHeldInDistrict

/-- Section 75. Authorized chief judge sets dates posted in district office. -/
def criminalTermDatesComply
    (fixedByAuthorizedChiefJustice postedAtDistrictCourtOffice : Prop) : Prop :=
  fixedByAuthorizedChiefJustice ∧ postedAtDistrictCourtOffice

/-- Section 76. Closure condition and separate adjournment rule. -/
def criminalTermMayClose
    (courtFindsNoMatterCannotConvenientlyWait : Prop) : Prop :=
  courtFindsNoMatterCannotConvenientlyWait

/-- Section 78. Extraordinary term conditions and continuing ordinary criminal-term rules. -/
def extraordinaryCriminalTermAvailable
    (districtPresidingJudge dispatchOfBusinessRequires appropriateDate : Prop) : Prop :=
  districtPresidingJudge ∧ dispatchOfBusinessRequires ∧ appropriateDate

/-- Section 79. General original and specified administrative or appeal jurisdiction. -/
def courtOfQuebecGeneralJurisdiction
    (civilCriminalPenalYouthOrFamilyOriginalMatter administrativeOrAppealCaseProvidedByLaw :
    Prop) : Prop :=
  civilCriminalPenalYouthOrFamilyOriginalMatter ∨ administrativeOrAppealCaseProvidedByLaw

/-- Section 80. Three divisions, specialized division and Unified Family Tribunal. -/
def courtOfQuebecOrganizationComplies
    (civil criminalAndPenal youth specialistDivisionWithinCriminalAndPenal unifiedFamilyTribunal
    : Prop) : Prop :=
  civil ∧ criminalAndPenal ∧ youth ∧ specialistDivisionWithinCriminalAndPenal ∧
    unifiedFamilyTribunal

/-- Section 81. Civil jurisdiction conferred within legal limits, including Civil Division judges. -/
def civilJurisdictionAvailable
    (civilProceedingUnderCCPOrOtherAct withinStatutoryLimits : Prop) : Prop :=
  civilProceedingUnderCCPOrOtherAct ∧ withinStatutoryLimits

/-- Section 82. Criminal and penal jurisdiction within legal limits, including Criminal and Penal Division judges. -/
def criminalAndPenalJurisdictionAvailable
    (proceedingUnderCriminalOrPenalCodeOrOtherAct withinStatutoryLimits : Prop) : Prop :=
  proceedingUnderCriminalOrPenalCodeOrOtherAct ∧ withinStatutoryLimits

/-- Section 82.1. Specified family subjects, judicial assignments and separate exclusivity rule. -/
def familyJurisdictionAvailable
    (surrogacyFiliation civilUnion parentalUnion withinStatutoryLimits : Prop) : Prop :=
  (surrogacyFiliation ∨ civilUnion ∨ parentalUnion) ∧ withinStatutoryLimits

/-- Section 83. Four youth categories, alternative age tests, separate assignments and exclusivity. -/
def youthJurisdictionAvailable
    (youthJustice youthProtection penalProceeding defendantCurrentlyUnder18
    defendantUnder18AtOffence adoption withinStatutoryLimits : Prop) : Prop :=
  withinStatutoryLimits ∧ (youthJustice ∨ youthProtection ∨ (penalProceeding ∧
    (defendantCurrentlyUnder18 ∨ defendantUnder18AtOffence)) ∨ adoption)

/-- Section 83.0.1. Specialized division procedural scope and prosecutor referral, with phased rollout, victim services and training/reporting duties. -/
def specializedDivisionReferralRequired
    (prosecutorFindsCoveredViolence regulationAllowsAndDistrictImplemented : Prop) : Prop :=
  prosecutorFindsCoveredViolence ∧ regulationAllowsAndDistrictImplemented

/-- Section 83.0.2. Unified Family Tribunal subject matter and specified judicial divisions. -/
def unifiedFamilyTribunalJurisdiction
    (ccp37_2CivilMatter section82_1FamilyMatter youthProtectionOrAdoption : Prop) : Prop :=
  ccp37_2CivilMatter ∨ section82_1FamilyMatter ∨ youthProtectionOrAdoption

/-- Section 83.1. Exclusive designated judges, differing no-required-deference rules and adapted procedural defaults. -/
def designatedReviewJurisdiction
    (appealOfAdjudicativeDecisionOrAdministrativeContestation lawConfersJurisdiction
    chiefJudgeDesignated : Prop) : Prop :=
  appealOfAdjudicativeDecisionOrAdministrativeContestation ∧ lawConfersJurisdiction ∧
    chiefJudgeDesignated

/-- Section 84. Statutory status as court of record. -/
def courtOfQuebecIsCourtOfRecord
    (isCourtOfQuebec : Prop) : Prop :=
  isCourtOfQuebec

/-- Section 70. Part XXVII appeal sittings occur at the district's chief place or
at another place fixed by the Government. -/
def superiorCourtCriminalAppealVenue (districtChiefPlace governmentFixedOtherPlace : Prop) :
    Prop :=
  districtChiefPlace ∨ governmentFixedOtherPlace

/-- Section 70. Superior Court judges are justices of the peace throughout Québec. -/
def superiorJudgeIsJusticeOfPeace (superiorCourtJudge : Prop) : Prop :=
  superiorCourtJudge

/-- Section 73. Criminal clerks cannot practise as advocates in Québec while holding office. -/
def criminalClerkMayPractiseAsAdvocateInQuebec (holdsCriminalClerkOffice : Prop) : Prop :=
  ¬ holdsCriminalClerkOffice

/-- Section 76. Adjournment may be day-to-day or before the next term. -/
def criminalTermAdjournmentAvailable (courtThinksFit judgeNeededElsewhere
    dayToDayOrBeforeNextTerm : Prop) : Prop :=
  (courtThinksFit ∨ judgeNeededElsewhere) ∧ dayToDayOrBeforeNextTerm

/-- Sections 82.1 and 83. The court's covered family or youth jurisdiction is exclusive
unless the law provides otherwise. -/
def familyOrYouthJurisdictionExclusive (coveredJurisdiction lawProvidesOtherwise : Prop) : Prop :=
  coveredJurisdiction ∧ ¬ lawProvidesOtherwise

/-- Section 83. Civil Division judges also exercise youth protection and adoption jurisdiction. -/
def civilDivisionCanExerciseSpecifiedYouthJurisdiction (assignedToCivil
    youthProtectionOrAdoption : Prop) : Prop :=
  assignedToCivil ∧ youthProtectionOrAdoption

/-- Section 83.0.1. Gradual implementation by order requires consultation. -/
def specializedDivisionRolloutOrderAvailable (justiceMinister courtOfQuebecConsulted
    appropriateJusticePartnersConsulted : Prop) : Prop :=
  justiceMinister ∧ courtOfQuebecConsulted ∧ appropriateJusticePartnersConsulted

/-- Section 83.0.1. Victim services including support, safe premises and coordination
are offered regardless of which court hears the proceeding. -/
def specializedProceedingServicesComply (servicesIntegratedAndAdapted supportMeasures
    safeReassuringPremises fileCoordination : Prop) : Prop :=
  servicesIntegratedAndAdapted ∧ supportMeasures ∧ safeReassuringPremises ∧ fileCoordination

/-- Section 83.0.1. Ministerial continuity, continuing education, consultation and reporting duties. -/
def specializedProceedingMinisterialDutiesComply (sameProsecutorFavoured trainingEnsured
    appropriatePeopleAndBodiesConsulted trainingIncludedInAnnualReport : Prop) : Prop :=
  sameProsecutorFavoured ∧ trainingEnsured ∧ appropriatePeopleAndBodiesConsulted ∧
    trainingIncludedInAnnualReport

/-- Section 83.0.2. Judges in Civil and Youth Divisions are among those eligible to sit. -/
def listedUnifiedFamilyTribunalJudge (assignedCivil assignedYouth : Prop) : Prop :=
  assignedCivil ∨ assignedYouth

/-- Section 83.1. The no-required-deference rules distinguish appellate legal issues
from all issues respecting the challenged administrative decision. -/
def designatedReviewDeferenceNotRequired (adjudicativeAppeal legalIssueDecided
    administrativeContestation issueConcernsAdministrativeDecision : Prop) : Prop :=
  (adjudicativeAppeal ∧ legalIssueDecided) ∨
    (administrativeContestation ∧ issueConcernsAdministrativeDecision)

end QuebecLaw.CourtsOfJustice.CriminalTermsAndCourtOfQuebecJurisdiction
