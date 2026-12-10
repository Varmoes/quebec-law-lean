namespace QuebecLaw.WildlifeConservation.ZoneAndSanctuaryAdministration

def administratorReport106_0_0_5
    (filedWithMinister beforeTermExpiry withinMinisterDeadline findingsAndRecommendations allRequiredInformation : Prop) : Prop :=
  filedWithMinister ∧ beforeTermExpiry ∧ withinMinisterDeadline ∧ findingsAndRecommendations ∧ allRequiredInformation

def observationsAfterReport106_0_0_6
    (copySentToBoard : Prop) (daysAllowed : Nat): Prop :=
  copySentToBoard ∧ 10 ≤ daysAllowed

def interventionAfterReport106_0_0_7
    (reviewedReportAndObservations warrantedForRemedyOrPrevention : Prop) : Prop :=
  reviewedReportAndObservations ∧ warrantedForRemedyOrPrevention

def terminationRequired106_0_0_8
    (reportDoesNotConfirmSection106002Situation : Prop) : Prop :=
  reportDoesNotConfirmSection106002Situation

def reasonedDecision106_0_0_9
    (statesReasons promptlyForwardedToDirectors : Prop) : Prop :=
  statesReasons ∧ promptlyForwardedToDirectors

def finalAccounting106_0_0_10
    (submittedToMinister atTermination sufficientlyDetailed booksAndVouchers : Prop) : Prop :=
  submittedToMinister ∧ atTermination ∧ sufficientlyDetailed ∧ booksAndVouchers

def agencyBearsCosts106_0_0_11
    (ministerDecidesOtherwise : Prop) : Prop :=
  ¬ ministerDecidesOtherwise

def protectionFromProsecution106_0_0_12
    (withinEnumeratedPowersAndDuties goodFaith : Prop) : Prop :=
  withinEnumeratedPowersAndDuties ∧ goodFaith

def recreationalFees106_0_1
    (agencyIsAgreementParty controlledZoneRecreation agreementIncludesPlanSpecifyingFees : Prop) : Prop :=
  agencyIsAgreementParty ∧ controlledZoneRecreation ∧ agreementIncludesPlanSpecifyingFees

def feePosting106_0_3
    (postedAtRegistration qualifyingRequest copySupplied : Prop) : Prop :=
  postedAtRegistration ∧ (qualifyingRequest → copySupplied)

def regulationsActExcluded106_0_4
    (section10601FeesSetByAgreementParty : Prop) : Prop :=
  section10601FeesSetByAgreementParty

def feeUse106_1
    (agreementPartyCollectsCoveredFees usedForZoneManagement contributionCompliant : Prop) : Prop :=
  agreementPartyCollectsCoveredFees ∧ usedForZoneManagement ∧ contributionCompliant

def annualTransitAgreement106_2
    (agencyParty qualifyingCounterparty agreedAnnualAmount coveredNecessaryTransit : Prop) : Prop :=
  agencyParty ∧ qualifyingCounterparty ∧ agreedAnnualAmount ∧ coveredNecessaryTransit

def representativeCertification106_3
    (nonprofitLegalPerson representsAllInApplicableGroup satisfiesMinisterConditions : Prop) : Prop :=
  nonprofitLegalPerson ∧ representsAllInApplicableGroup ∧ satisfiesMinisterConditions

def representativeFunctions106_4
    (consultsRepresentedAgencies fostersConsultation requestedUsefulMandate completedMandate : Prop) : Prop :=
  consultsRepresentedAgencies ∧ fostersConsultation ∧ (requestedUsefulMandate → completedMandate)

def certificationPublished106_5
    (noticePublishedInGazette : Prop) : Prop :=
  noticePublishedInGazette

def feeContributionRequired106_6
    (agencyAgreementParty certifiedLegalPersonRepresentsAgency : Prop) : Prop :=
  agencyAgreementParty ∧ certifiedLegalPersonRepresentsAgency

def agencyCertificationNotice106_7
    (copySentToRepresentedAgency statesPrescribedShareAndPaymentTerms : Prop) : Prop :=
  copySentToRepresentedAgency ∧ statesPrescribedShareAndPaymentTerms

def representativeAnnualReport106_8
    (activitiesReport financialStatementAuditedByAccountant otherRequiredInformation : Prop) (monthsAfterYearEnd : Nat): Prop :=
  activitiesReport ∧ financialStatementAuditedByAccountant ∧ otherRequiredInformation ∧ monthsAfterYearEnd ≤ 4

def mayCancelCertification106_9
    (membershipBelowRequirement certificationConditionsBreached annualReportObligationBreached : Prop) : Prop :=
  membershipBelowRequirement ∨ certificationConditionsBreached ∨ annualReportObligationBreached

def governmentReporting106_10
    (initialReportBeforeJune2022 repeatedEveryThreeYears correctTablingAnchor : Prop) (daysToTable : Nat): Prop :=
  initialReportBeforeJune2022 ∧ repeatedEveryThreeYears ∧ correctTablingAnchor ∧ daysToTable ≤ 15

def zoneImprovements107
    (appropriate useful qualifyingAgreementAgency conditionsSatisfied : Prop) : Prop :=
  appropriate ∧ useful ∧ qualifyingAgreementAgency ∧ conditionsSatisfied

def commercialZoneAuthorization109
    (ministerAuthorized conditionsCompliedWith : Prop) : Prop :=
  ministerAuthorized ∧ conditionsCompliedWith

def zoneRegulationAuthority110
    (governmentRegulation subjectWithinEnumeratedPowers : Prop) : Prop :=
  governmentRegulation ∧ subjectWithinEnumeratedPowers

def generalMeetingBylawApproval110_1
    (noticeToMinisterAndMembers bylawAttached meetingWithinStatutoryWindow : Prop) (noticeDays votesFor attending : Nat): Prop :=
  noticeToMinisterAndMembers ∧ bylawAttached ∧ meetingWithinStatutoryWindow ∧ 30 ≤ noticeDays ∧ 0 < attending ∧ votesFor ≤ attending ∧ 2 * attending ≤ 3 * votesFor

def replacementZoneBylaw110_2
    (regulatoryNoncompliance section106InstrumentNoncompliance adoptionRulesBreached : Prop) : Prop :=
  regulatoryNoncompliance ∨ section106InstrumentNoncompliance ∨ adoptionRulesBreached

def zoneBylawPublication110_3
    (postedNearRegistration eligibleUserRequests copySupplied : Prop) : Prop :=
  postedNearRegistration ∧ (eligibleUserRequests → copySupplied)

def ministerDelegation110_6
    (coveredPower departmentOfficer inWriting : Prop) : Prop :=
  coveredPower ∧ departmentOfficer ∧ inWriting

def sanctuaryEstablishment111
    (stateLand consultedNaturalResourcesMinister dedicatedToStatutoryPurposes : Prop) : Prop :=
  stateLand ∧ consultedNaturalResourcesMinister ∧ dedicatedToStatutoryPurposes

def sanctuaryContinuesAfterTransfer111_1
    (stateLandInSanctuary soldOrTransferred : Prop) : Prop :=
  stateLandInSanctuary ∧ soldOrTransferred

def sanctuaryDesignation112
    (writtenMinisterAuthorization : Prop) : Prop :=
  writtenMinisterAuthorization

def sanctuaryImprovementsContract118
    (ministerAuthorizes conditionsInContract coveredPersonAssociationOrBody : Prop) : Prop :=
  ministerAuthorizes ∧ conditionsInContract ∧ coveredPersonAssociationOrBody

def societeSanctuaryAuthority118_0_1
    (societeActor thirdPartyRightsAndAuthorizationsRespected : Prop) : Prop :=
  societeActor ∧ thirdPartyRightsAndAuthorizationsRespected

def societeSanctuaryFees118_1
    (ministerApprovedPlan compliesWithDirectives listsRecreationAndFees changedFees authorizedChange : Prop) : Prop :=
  ministerApprovedPlan ∧ compliesWithDirectives ∧ listsRecreationAndFees ∧ (changedFees → authorizedChange)

def commercialSanctuaryAuthorization120
    (societeActor contractWithMinister conditionsMet : Prop) : Prop :=
  societeActor ∨ (contractWithMinister ∧ conditionsMet)

def sanctuaryRightGrant120_1
    (consultedMinisterBeforeGrant : Prop) : Prop :=
  consultedMinisterBeforeGrant

def sanctuaryRegulationAuthority121
    (governmentRegulation subjectWithinEnumeratedPowers : Prop) : Prop :=
  governmentRegulation ∧ subjectWithinEnumeratedPowers

def sanctuaryBylawApproval121_1
    (qualifyingActor enactedBylaw sentCopyForApproval : Prop) : Prop :=
  qualifyingActor ∧ enactedBylaw ∧ sentCopyForApproval

def replacementSanctuaryBylaw121_2
    (governmentRegulationConditionsBreached : Prop) : Prop :=
  governmentRegulationConditionsBreached

def sanctuaryBylawPublication121_3
    (postedNearRegistration eligibleUserRequests copySupplied : Prop) : Prop :=
  postedNearRegistration ∧ (eligibleUserRequests → copySupplied)

def preserveEstablishment122
    (preservesWildlifeHabitat includesPrivateLand priorOwnerAgreement : Prop) : Prop :=
  preservesWildlifeHabitat ∧ (includesPrivateLand → priorOwnerAgreement)

def preserveContinuesAfterTransfer122_1
    (stateLandInPreserve soldOrTransferred : Prop) : Prop :=
  stateLandInPreserve ∧ soldOrTransferred

def preserveDesignation123
    (writtenMinisterAuthorization : Prop) : Prop :=
  writtenMinisterAuthorization

def preserveRegulationAuthority125
    (governmentRegulation subjectWithinEnumeratedPowers : Prop) : Prop :=
  governmentRegulation ∧ subjectWithinEnumeratedPowers


def extensionDuration106_0_0_7 (days : Nat) : Prop := days ≤ 90

def removedDirectorBar106_0_0_7 (removedUnderSection : Prop) (yearsSinceDeclaration : Nat) : Prop :=
  removedUnderSection ∧ yearsSinceDeclaration < 5

/-- Test the statutory “at least 50% plus one” threshold on whole agency counts. -/
def agencyMembershipThreshold106_5 (members eligible : Nat) : Prop :=
  members ≤ eligible ∧ eligible + 2 ≤ 2 * members

def agencyBylawEffectiveDay110_1 (sentDay : Nat) (approvalReceivedDay : Option Nat) : Nat :=
  approvalReceivedDay.getD (sentDay + 30)

def sanctuaryBylawEffectiveDay121_1 (sentDay : Nat) (approvalReceivedDay : Option Nat) : Nat :=
  approvalReceivedDay.getD (sentDay + 30)

def privateInclusion111 (agreementWithOwner : Prop) : Prop := agreementWithOwner

def transferredLandAccess111_1 (ownerConsents : Prop) : Prop := ownerConsents

def transferredLandAccess122_1 (ownerConsents : Prop) : Prop := ownerConsents

end QuebecLaw.WildlifeConservation.ZoneAndSanctuaryAdministration
