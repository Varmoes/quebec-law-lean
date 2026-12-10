namespace QuebecLaw.TrustCompanies.CorporateCapitalAndGovernance

def repurchaseRequired180 (organizationEndedWithoutAuthorization cashConsideration shareholderRefused :
    Prop) : Prop :=
  organizationEndedWithoutAuthorization ∧ cashConsideration ∧ ¬ shareholderRefused

def unpaidBalanceProtected180 (couldNotLawfullyPayInFull positiveUnpaidBalance : Prop) : Prop :=
  couldNotLawfullyPayInFull ∧ positiveUnpaidBalance

def titleCeasesToApply181 (allNonrefusedSharesRepurchased appliesSection180ParagraphThree : Prop) :
    Prop :=
  allNonrefusedSharesRepurchased ∧ ¬ appliesSection180ParagraphThree

def businessCorporationsNameProvisionExcluded182 (sectionNumber : Nat) : Prop :=
  sectionNumber = 23 ∨ sectionNumber = 27

def authorityExercisesRegistrarPowers182 (otherChapterFourDivisionOneNameProvision : Prop) :
    Prop := otherChapterFourDivisionOneNameProvision

def proceedingMayContinueUnderNewName183 (corporationChangedName partyToProceeding : Prop) :
    Prop := corporationChangedName ∧ partyToProceeding

def publicityActConflictControlledByChapter184 (conflictWithChapterNameRules : Prop) :
    Prop := conflictWithChapterNameRules

def mayRequireControlledLegalPerson185 (outsideTrustAndDepositActivities operatesEnterprise
    authorityFindsEnforcementImpaired : Prop) (activityIncome grossIncome : Nat) : Prop :=
  outsideTrustAndDepositActivities ∧ operatesEnterprise ∧ authorityFindsEnforcementImpaired ∧
    2 * grossIncome ≤ 100 * activityIncome

def debtIssueRequirements186 (shortTermLiquidity unsecured withinApplicableUnsecuredLimit
    boardResolutionSetsTerms compliesWithApplicableRegulatoryTerms : Prop) : Prop :=
  (shortTermLiquidity ∨ unsecured) ∧ (unsecured → withinApplicableUnsecuredLimit) ∧
    boardResolutionSetsTerms ∧ compliesWithApplicableRegulatoryTerms

def movableSecurityPermitted187 (authorityAuthorized shortTermLiquidity complianceUndertakingsMet :
    Prop) : Prop :=
  shortTermLiquidity ∨ (authorityAuthorized ∧ complianceUndertakingsMet)

def shareIssuePaymentRequirement188 (fullyPaid : Prop) : Prop := fullyPaid

def sharePurchasePaymentBarred189 (businessCorporationsGround reasonableSection46Concern : Prop) :
    Prop := businessCorporationsGround ∨ reasonableSection46Concern

def issuedCapitalReductionBarred190 (businessCorporationsGround reasonableSection46Concern : Prop) :
    Prop := businessCorporationsGround ∨ reasonableSection46Concern

def dividendBarred191 (shareOptionOrAcquisitionRightDividend businessCorporationsGround
    reasonableSection46Concern : Prop) : Prop :=
  ¬ shareOptionOrAcquisitionRightDividend ∧
    (businessCorporationsGround ∨ reasonableSection46Concern)

def advanceNoticeRequired192 (intendsSignificantInterest intendingControl alreadySignificantHolder
    alreadyControls : Prop) : Prop :=
  intendsSignificantInterest ∨ (intendingControl ∧ alreadySignificantHolder ∧ ¬ alreadyControls)

def advanceNoticeTimely192 (sentDay acquisitionDay : Nat) : Prop :=
  sentDay + 30 ≤ acquisitionDay

def noticeContents193 (nameAndAddress describesVotingShares naturalPerson resumeIncluded
    groupApplicant juridicalFormIncluded groupHasController controllerIdentified : Prop) : Prop :=
  nameAndAddress ∧ describesVotingShares ∧ (naturalPerson → resumeIncluded) ∧
    (groupApplicant → juridicalFormIncluded ∧ (groupHasController → controllerIdentified))

def transactionReportRequired194 (intentionNoticeReceived : Prop) : Prop := intentionNoticeReceived

def reportRequirements194 (effectsOnCorporationAndDevelopment effectsOnRelevantQuebecMarkets
    transmittedToMinister : Prop) : Prop :=
  effectsOnCorporationAndDevelopment ∧ effectsOnRelevantQuebecMarkets ∧ transmittedToMinister

def ministerMayApprove195 (acquisitionUnder192 ministerConsidersAdvisable : Prop) : Prop :=
  acquisitionUnder192 ∧ ministerConsidersAdvisable

def votingRightsAdministratorOrder196 (interestUnder192 ministerApproved
    administratorAppointedByAuthority : Prop) : Prop :=
  interestUnder192 ∧ ¬ ministerApproved ∧ administratorAppointedByAuthority

def votingRightsAlternativeOrder197 (authorizationActionAvailable controllerOrSignificantHolder
    administratorAppointedByAuthority : Prop) (durationYears : Nat) : Prop :=
  authorizationActionAvailable ∧ controllerOrSignificantHolder ∧
    administratorAppointedByAuthority ∧ durationYears ≤ 5

inductive ReviewDisposition where
  | confirm
  | quash
  deriving DecidableEq

def canContestOrder198 (orderUnder196Or197 notified : Prop) (elapsedDays : Nat) : Prop :=
  orderUnder196Or197 ∧ notified ∧ elapsedDays ≤ 30

def quebecResidentMajority199 (residentDirectors directorsInOffice : Nat) : Prop :=
  residentDirectors ≤ directorsInOffice ∧ directorsInOffice < 2 * residentDirectors

/-- The caller supplies the qualifying conviction classification after bilingual interpretation. -/
def directorDisqualified200 (civilCodeDisqualified qualifyingConviction pardoned
    votingRightsDisplacedByOrder : Prop) : Prop :=
  civilCodeDisqualified ∨ (qualifyingConviction ∧ ¬ pardoned) ∨ votingRightsDisplacedByOrder

def removalGround201 (holdsOffice disqualified : Prop) : Prop := holdsOffice ∧ disqualified

def priorNotice202 (writtenJ3NoticeToDirector writtenJ3NoticeToCorporation : Prop)
    (observationsDays : Nat) : Prop :=
  writtenJ3NoticeToDirector ∧ writtenJ3NoticeToCorporation ∧ 10 ≤ observationsDays

def canContestRemoval203 (decisionUnder201 notified : Prop) (elapsedDays : Nat) : Prop :=
  decisionUnder201 ∧ notified ∧ elapsedDays ≤ 30

def boardQuorumMinimum204 (quorum directorsInOffice : Nat) : Prop :=
  quorum ≤ directorsInOffice ∧ directorsInOffice < 2 * quorum

def correctionDutiesTriggered205 (directorLearnsAfterAnnualMeeting materiallyAffectsStatements :
    Prop) : Prop :=
  directorLearnsAfterAnnualMeeting ∧ materiallyAffectsStatements

def correctionDutiesSatisfied205 (directorImmediatelyInformsAuditorAndBoard
    boardPromptlySendsRevisedStatementsToAuditor : Prop) : Prop :=
  directorImmediatelyInformsAuditorAndBoard ∧ boardPromptlySendsRevisedStatementsToAuditor

def replacementReference206 (paragraph : Nat) : Option Nat :=
  match paragraph with
  | 3 => some 189
  | 4 => some 191
  | _ => none

inductive ArticlesChange where
  | amendment | consolidation | correction | obviousErrorCorrection
  | cancellation | cancelAmalgamation | cancelContinuance
  deriving DecidableEq

inductive PermissionGiver where
  | authority | minister
  deriving DecidableEq

def articlesPermission207 : ArticlesChange → Option PermissionGiver
  | .obviousErrorCorrection => none
  | .cancelAmalgamation | .cancelContinuance => some .minister
  | _ => some .authority

def mayOrderConsolidation208 (regulatedCorporation : Prop) : Prop := regulatedCorporation

def applicationGoesToAuthority209 (permissionRequired : Prop) : Prop := permissionRequired

end QuebecLaw.TrustCompanies.CorporateCapitalAndGovernance
