namespace QuebecLaw.ConstructionLabour.TribunalVisitsAndAssociationElections

/-- Section 22. A Tribunal member can act on request or on the member's initiative. -/
def visitPermitted (memberConsidersUseful premisesRelatedToMatter reasonableTime : Bool) :
    Bool :=
  memberConsidersUseful && premisesRelatedToMatter && reasonableTime

def visitNoticeComplies (personResponsibleInformed partiesInvited : Bool) : Bool :=
  personResponsibleInformed && partiesInvited

def examinePropertyPermitted (duringVisit propertyRelatedToMatter : Bool) : Bool :=
  duringVisit && propertyRelatedToMatter

def questionPersonPermitted (duringVisit personOnPremises : Bool) : Bool :=
  duringVisit && personOnPremises

def responsiblePersonMustProvideAccess (visitUnderSection22 responsibleForPremises : Bool) :
    Bool :=
  visitUnderSection22 && responsibleForPremises

/-- Section 23. Obstruction must concern a member acting in office. -/
def interferenceProhibited (hindersOrImpedes memberExercisingFunctions : Bool) : Bool :=
  hindersOrImpedes && memberExercisingFunctions

inductive CoveredPosition where
  | associationManagementOrRepresentation | jobSiteSteward | commissionDirector
  | statutoryCommitteeMember | other

inductive ConvictionClass where
  | subsection1Listed | subsection1ConstructionRelated | subsection2Listed | other

structure DisqualificationFacts where
  hasConviction : Bool
  hasPardonOrRecordSuspension : Bool
  constructionActivityRelated : Bool
  fiveYearsCompletedFromStatutoryTrigger : Bool

/-- Section 26. The trigger is the end of the imprisonment term fixed by the
sentence, or conviction for a fine-only or suspended sentence. -/
def positionDisqualified (facts : DisqualificationFacts) (position : CoveredPosition)
    (conviction : ConvictionClass) : Bool :=
  let covered := match position with
    | .other => false
    | _ => true
  covered && facts.hasConviction && !facts.hasPardonOrRecordSuspension &&
    match conviction with
    | .subsection1Listed => !facts.fiveYearsCompletedFromStatutoryTrigger
    | .subsection1ConstructionRelated =>
      facts.constructionActivityRelated && !facts.fiveYearsCompletedFromStatutoryTrigger
    | .subsection2Listed => true
    | .other => false

/-- Section 27. Construction associations use the specialized collective regime. -/
def constructionAssociationUsesOrdinaryCertification : Bool := false

def fairRepresentationComplaintWithinTime (believesAssociationContravenedSection47_2 : Bool)
    (monthsSinceApplicableTrigger : Nat) : Bool :=
  believesAssociationContravenedSection47_2 && monthsSinceApplicableTrigger ≤ 6

/-- Both texts supply a 30-day replacement election limit. The trigger is supplied
under the chosen reading, pending reconciliation of the referenced decision-maker. -/
def authorizedReplacementElectionWithinTime (tribunalAuthorized : Bool)
    (daysSinceDecisionUnderApplicableText : Nat) : Bool :=
  tribunalAuthorized && daysSinceDecisionUnderApplicableText ≤ 30

inductive CandidateAssociation where
  | csdConstruction | csnConstruction | international | ftqConstruction | sqc | other

/-- Section 28. The application is made in the first five days of month 25. -/
def representativenessApplicationInTime (association : CandidateAssociation)
    (monthsBeforeExpiry dayOfMonth : Nat) : Bool :=
  let designated := match association with
    | .other => false
    | _ => true
  designated && monthsBeforeExpiry == 25 && 1 ≤ dayOfMonth && dayOfMonth ≤ 5

/-- Section 29. The Commission must use both designated publication venues. -/
def associationPublicationComplies (publishedByEndOfMonth25 inGazette inFrenchDaily : Bool) :
    Bool :=
  publishedByEndOfMonth25 && inGazette && inFrenchDaily

/-- Section 30. Count hours in the first twelve of fifteen preceding monthly periods. -/
def voterEligibleForList (hasQualifyingCompetencyCertificate : Bool)
    (quebecHoursDuringStatutoryWindow : Nat) : Bool :=
  hasQualifyingCompetencyCertificate && 300 ≤ quebecHoursDuringStatutoryWindow

def electoralListSentInTime (daysBeforePoll : Nat) : Bool := 15 ≤ daysBeforePoll

/-- Section 31. Solicitation must be within the campaign period and off-site. -/
def membershipSolicitationPermitted (fromStartOfMonth24 beforeVotingStarts
    outsidePlaceOfWork : Bool) : Bool :=
  fromStartOfMonth24 && beforeVotingStarts && outsidePlaceOfWork

/-- Section 32. The base day is the first working day of month 23. -/
def votingPeriodEndOffsetDays : Nat := 20

def disputePeriodDays : Nat := 30

def ballotIncludedInCount (receivedByStartOfCounting : Bool) : Bool :=
  receivedByStartOfCounting

def qualifiedPresidingOfficer (independentUnderSection3_2 : Bool) : Bool :=
  independentUnderSection3_2

def priorChoiceCarriesForward (eligible noChoiceExpressed priorChoiceUnderAct
    priorAssociationPublished : Bool) : Bool :=
  eligible && noChoiceExpressed && priorChoiceUnderAct && priorAssociationPublished

/-- Section 33. List the choices recognized under section 32. -/
def recordedElectoralChoices {Employee Association : Type}
    (choices : List (Employee × Option Association)) : List (Employee × Association) :=
  choices.filterMap fun (employee, choice) =>
    choice.map fun association => (employee, association)

/-- Section 34. The certificate takes effect at the start of the monthly period
covered by the report for month 20 preceding expiry. -/
def representativenessCertificateMonthBeforeExpiry : Nat := 20

def issuedRepresentativenessCertificate (associationNamePublishedUnderSection29 : Bool) : Bool :=
  associationNamePublishedUnderSection29

end QuebecLaw.ConstructionLabour.TribunalVisitsAndAssociationElections
