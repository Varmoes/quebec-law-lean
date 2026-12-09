namespace QuebecLaw.OccupationalHealthAndSafety.ConstructionPrevention

/-- Section 192. Tribunal contestation does not suspend the Commission decision. -/
def commissionDecisionImmediatelyEffective (madeUnderSection191_1 : Bool) : Bool :=
  madeUnderSection191_1

/-- Section 193. The matter receives priority. Calendar counting is supplied by the caller. -/
def tribunalChallengeAvailable (madeUnderSection191_1 believesWronged : Bool)
    (daysSinceNotification : Nat) : Bool :=
  madeUnderSection191_1 && believesWronged && daysSinceNotification ≤ 10

def tribunalChallengeReceivesPriority (broughtUnderSection193 : Bool) : Bool :=
  broughtUnderSection193

/-- Section 194. The construction worker category includes qualifying placements. -/
def constructionWorker (chapterR20Employee studentPlacement underInstitutionResponsibility :
    Bool) : Bool :=
  chapterR20Employee || (studentPlacement && underInstitutionResponsibility)

/-- Section 195. Apply the other chapters with adaptations, subject to this chapter. -/
def otherChapterRuleApplies (employerOrConstructionWorker modifiedByThisChapter : Bool) :
    Bool :=
  employerOrConstructionWorker && !modifiedByThisChapter

/-- Section 196. Principal contractors share the employer obligations. -/
def employerObligationApplies (isEmployer isPrincipalContractor : Bool) : Bool :=
  isEmployer || isPrincipalContractor

/-- Section 197. The prescribed notice corresponds to the change in activity. -/
inductive SiteNotice where
  | opening | closing
  deriving DecidableEq

def siteNotices (activitiesBeginning activitiesEnding : Bool) : List SiteNotice :=
  (if activitiesBeginning then [.opening] else []) ++
    (if activitiesEnding then [.closing] else [])

/-- Sections 198, 200 and 204. The input is the maximum simultaneous headcount
foreseen at any stage of the work. -/
structure SiteRequirements where
  prepareBeforeWork : Bool
  sendToCommissionBeforeWork : Bool
  formCommitteeWhenWorkBegins : Bool
  deriving DecidableEq

def siteRequirements (foreseenSimultaneousWorkers : Nat) : SiteRequirements :=
  ⟨10 ≤ foreseenSimultaneousWorkers, 20 ≤ foreseenSimultaneousWorkers,
    20 ≤ foreseenSimultaneousWorkers⟩

inductive ProgramCopyRecipient where
  | safetyRepresentative | jointSectorConstructionAssociation
  deriving DecidableEq

/-- Section 198. The copy goes to both designated recipients. -/
def requiredSiteProgramCopies : List ProgramCopyRecipient :=
  [.safetyRepresentative, .jointSectorConstructionAssociation]

/-- Section 199. The section 59(2) cross-references include adapted paragraph 7. -/
def requiredSection59Paragraphs : List Nat := [1, 2, 3, 4, 5, 7, 8, 9]

/-- Section 201. The Commission can order amendment or a new submission. -/
inductive ProgramOrder where
  | revise | submitNew
  deriving DecidableEq

structure CommissionProgramDirection where
  order : ProgramOrder
  deadlineDay : Nat

/-- Section 202. The principal contractor must secure a written undertaking. -/
def writtenUndertakingRequired (employerWorksAtSite siteProgramImplemented : Bool) : Bool :=
  employerWorksAtSite && siteProgramImplemented

/-- Section 203. The site program prevails to the extent of incompatibility. -/
def siteProgramPrevails (incompatibleWithEstablishmentProgramOrPlan : Bool) : Bool :=
  incompatibleWithEstablishmentProgramOrPlan

/-- Section 205. Counts reflect who is present, subject to prescribed conditions. -/
structure CommitteeSeats where
  healthAndSafetyCoordinator : Nat
  principalContractorRepresentativesMinimum : Nat
  employerRepresentatives : Nat
  healthAndSafetyRepresentative : Nat
  representativeAssociationDelegates : Nat
  deriving DecidableEq

def committeeSeats (hasDesignatedCoordinator coordinatorPresent safetyRepresentativePresent : Bool)
    (employersPresent associationsWithAffiliatedWorkersPresent : Nat) : CommitteeSeats :=
  ⟨if hasDesignatedCoordinator && coordinatorPresent then 1 else 0,
    if hasDesignatedCoordinator then 0 else 1,
    employersPresent, if safetyRepresentativePresent then 1 else 0,
    associationsWithAffiliatedWorkersPresent⟩

/-- Section 206. Paragraphs 6 and 7 are repealed. -/
inductive SiteCommitteeFunction where
  | overseePrevention | ensureEmployerCoordination | receiveSuggestionsAndComplaints
  | receiveAccidentNoticesAndRecommend | receiveAndStudyInspectionReports
  deriving DecidableEq

def siteCommitteeFunctions : List SiteCommitteeFunction :=
  [.overseePrevention, .ensureEmployerCoordination, .receiveSuggestionsAndComplaints,
    .receiveAccidentNoticesAndRecommend, .receiveAndStudyInspectionReports]

end QuebecLaw.OccupationalHealthAndSafety.ConstructionPrevention
