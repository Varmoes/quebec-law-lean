namespace QuebecLaw.Cooperatives.FederationGovernanceAndPenalties

def formationAttachments2301 {Cooperative : Type} (founder attestsCompliance229
    attestsDesignatedSignatories : Cooperative → Prop) (section12DocumentsIncluded : Prop) : Prop :=
  section12DocumentsIncluded ∧
    ∀ cooperative, founder cooperative →
      attestsCompliance229 cooperative ∧ attestsDesignatedSignatories cooperative

def nameRequirements231 (includesFederation indicatesCooperativeClass indicatesRecruitmentRegion :
    Prop) : Prop :=
  includesFederation ∧ indicatesCooperativeClass ∧ indicatesRecruitmentRegion

def federationMembership232 (relatedObjects applies acceptsBylaws qualifyingSharesPaid tradeAgreementRequired
    agreesToTradeThroughFederation boardAdmitted foundingCooperative : Prop) : Prop :=
  relatedObjects ∧ acceptsBylaws ∧ qualifyingSharesPaid ∧
    (tradeAgreementRequired → agreesToTradeThroughFederation) ∧
    (foundingCooperative ∨ (applies ∧ boardAdmitted))

def resignationRequirements2321 (boardResolution ratifiedByGeneralMeetingBeforeResignation : Prop) :
    Prop :=
  boardResolution ∧ ratifiedByGeneralMeetingBeforeResignation

def federationInspectionOfBooks233 (member indebtedCooperative : Prop) : Prop :=
  member ∨ indebtedCooperative

def federationManagementAgreement233 (member consents specifiedPeriod : Prop) : Prop :=
  member ∧ consents ∧ specifiedPeriod

def affairsInspection2331 (member bylawsAuthorize particularCaseAndMannerUnderBylaws : Prop) : Prop :=
  member ∧ bylawsAuthorize ∧ particularCaseAndMannerUnderBylaws

def inspectionCosts2331 (inspectionOccurred permittedUnderBylaws : Prop) : Prop :=
  inspectionOccurred ∧ permittedUnderBylaws

def inspectionReport2332 (reasonableTime reportPresentedToGeneralMeeting recommendationsCommunicated :
    Prop) : Prop :=
  reasonableTime ∧ reportPresentedToGeneralMeeting ∧ recommendationsCommunicated

def inspectionMembershipContinues2333 (inspected reportPresentedToGeneralMeeting : Prop) : Prop :=
  inspected ∧ ¬ reportPresentedToGeneralMeeting

def generalMeetingParticipant235 (representativeOfMemberCooperative : Prop) : Prop :=
  representativeOfMemberCooperative

def representationBylaw236 (representationProcess numberAndCalculationOfRepresentatives voteAllocation :
    Prop) : Prop :=
  representationProcess ∧ numberAndCalculationOfRepresentatives ∧ voteAllocation

def additionalVoteLimit236 (additionalBusinessVotes membershipBasedVotes : Nat) : Prop :=
  additionalBusinessVotes ≤ membershipBasedVotes

def boardBylaw237 (constitutionMethod boardSize electionMethod quorumSpecified : Prop) : Prop :=
  constitutionMethod ∧ boardSize ∧ electionMethod ∧ quorumSpecified

def boardMayExceedFifteen238 : Bool := true

def majorityFromMemberBoards239 (fromMemberBoards total : Nat) : Prop :=
  fromMemberBoards ≤ total ∧ total < 2 * fromMemberBoards

def electedCandidate239 (federationEmployee memberBoardDirector financialCooperativeRepWithGroup83
    memberOrOfficerBylawEligible : Prop) : Prop :=
  ¬ federationEmployee ∧
    (memberBoardDirector ∨ financialCooperativeRepWithGroup83 ∨ memberOrOfficerBylawEligible)

def otherCandidate2391 (bylawsAuthorize boardRecommendsToMeeting : Prop) : Prop :=
  bylawsAuthorize ∧ boardRecommendsToMeeting

def specialSeatLimit2392 (combinedSpecialPositions allPositions : Nat) : Prop :=
  3 * combinedSpecialPositions ≤ allPositions

def chairIsPresidentByDefault240 (bylawsProvideOtherwise : Prop) : Prop := ¬ bylawsProvideOtherwise

def otherCommittee2401 (bylawsAuthorize composedOfDirectors reportsToBoard : Prop) : Prop :=
  bylawsAuthorize ∧ composedOfDirectors ∧ reportsToBoard

def confederationNotice241 (councilNotified receivesApplicationAndArticlesCopies : Prop) : Prop :=
  councilNotified ∧ receivesApplicationAndArticlesCopies

def confederationConstitution241 (ministerConsidersAdvisable section241TimingSatisfied : Prop)
    (federations : Nat) : Prop :=
  ministerConsidersAdvisable ∧ section241TimingSatisfied ∧ 2 ≤ federations

def secondConfederationBar242 (existingConfederationOfFederationsWithSimilarOrRelatedMemberObjects :
    Prop) : Prop :=
  existingConfederationOfFederationsWithSimilarOrRelatedMemberObjects

def applicableTitles243 : List Nat := [1, 3]

def regulationTopics244 : List Nat := [1, 3, 6, 7, 8, 11, 12, 13]

def priorGazetteNoticeRequired245 (underTitleOrTitleVIII feeRegulation section279Regulation : Prop) :
    Prop :=
  underTitleOrTitleVIII ∧ ¬ (feeRegulation ∨ section279Regulation)

def priorGazetteNoticeSatisfies245 (textPublished : Prop) (noticeDays : Nat) : Prop :=
  textPublished ∧ 30 ≤ noticeDays

def regulationEffectiveDay245 (publicationDay : Nat) (specifiedDay : Option Nat) : Nat :=
  max publicationDay (specifiedDay.getD publicationDay)

def references246 : List String := ["49.5", "90(8)", "124", "127", "127.1", "131", "132", "184"]

def references2461 : List String :=
  ["16(2)", "16.1(2)", "20(2)", "33", "48", "54.1", "133", "135", "141", "221.2.3",
   "221.2.4", "221.6.1(2)", "221.7(3)", "226.2(2)"]

def fineBounds246 (naturalPersonRate : Bool) : Nat × Nat :=
  if naturalPersonRate then (1000, 4000) else (3000, 12000)

def fineBounds2461 (naturalPersonRate : Bool) : Nat × Nat :=
  if naturalPersonRate then (2500, 10000) else (7500, 30000)

def fineBounds2462 (naturalPersonRate : Bool) : Nat × Nat :=
  if naturalPersonRate then (5000, 20000) else (15000, 60000)

def repeatOffenceMultiplier2463 (priorOffences : Nat) : Nat := min 3 (priorOffences + 1)

def naturalPersonRate2464 (naturalPerson coveredDirectorOrOfficer : Bool) : Bool :=
  naturalPerson && !coveredDirectorOrOfficer

def participation247 (offenceUnderAct assistanceEncouragementPermissionAuthorizationOrOrderByActOrOmission :
    Prop) : Prop :=
  offenceUnderAct ∧ assistanceEncouragementPermissionAuthorizationOrOrderByActOrOmission

def additionalFineAvailable2481 (findingOfGuilt applicationFiledWithStatement : Prop)
    (offenceParagraph : Nat) : Prop :=
  findingOfGuilt ∧ applicationFiledWithStatement ∧ 4 ≤ offenceParagraph ∧ offenceParagraph ≤ 8

def additionalFineAmount2481 (propertyValue : Nat) : Nat := propertyValue

def penalPrescriptionPeriodYears2482 : Nat := 3

end QuebecLaw.Cooperatives.FederationGovernanceAndPenalties
