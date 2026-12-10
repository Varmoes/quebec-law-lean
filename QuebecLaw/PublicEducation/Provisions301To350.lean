namespace QuebecLaw.PublicEducation.Provisions301To350

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 175.1. English-language board ethics code for parent and community representatives. -/
def englishBoardCode (c : Context) (englishCentre codeAdoptedByBylaw parentAndCommunityMembersCovered : Prop) : Prop :=
  c.sectionApplies "175.1" ∧
    (englishCentre → codeAdoptedByBylaw ∧ parentAndCommunityMembersCovered)

/-- Section 175.2. Protection against prosecution for good-faith acts in assigned ethics functions. -/
def ethicsOfficerGoodFaithProtection (c : Context) (assignedEthicsFunction actingInDuties goodFaith : Prop) : Prop :=
  c.sectionApplies "175.2" ∧
    (assignedEthicsFunction ∧ actingInDuties ∧ goodFaith)

/-- Section 175.3. Liability to State for value of benefit derived from ethics breach. -/
def repayEthicsBenefit (c : Context) (breachUnder175_1Or457_8 benefitDerived : Prop) (value repayment : Nat) : Prop :=
  c.sectionApplies "175.3" ∧
    (breachUnder175_1Or457_8 ∧ benefitDerived ∧ repayment = value)

/-- Section 175.4. Written conflict disclosure and nonparticipation duties. -/
def englishRepresentativeConflictCompliance (c : Context) (coveredRepresentative conflictingInterest writtenDisclosureToDirector timely abstains avoidsInfluence withdraws : Prop) : Prop :=
  c.sectionApplies "175.4" ∧
    (coveredRepresentative ∧ conflictingInterest → writtenDisclosureToDirector ∧ timely ∧ abstains ∧ avoidsInfluence ∧ withdraws)

/-- Section 175.5. Subdivision scope and special English-language category. -/
def vacancySubdivisionScope (c : Context) (frenchBoard englishSubparagraphThreeMember : Prop) : Prop :=
  c.sectionApplies "175.5" ∧
    (frenchBoard ∨ englishSubparagraphThreeMember)

/-- Section 175.6. Vacancy events with qualification savings. -/
def ordinaryBoardVacancy (c : Context) (qualificationLost savedQualification ineligible disqualified incapable resigned deceased termRevoked : Prop) : Prop :=
  c.sectionApplies "175.6" ∧
    ((qualificationLost ∧ ¬ savedQualification) ∨ ineligible ∨ disqualified ∨ incapable ∨ resigned ∨ deceased ∨ termRevoked)

/-- Section 175.7. Termination after unexcused absences and missed subsequent meeting, subject to grace. -/
def absenceTerminatesTerm (c : Context) (threeConsecutiveUnexcused missedNext validGraceGiven missedNextRegularAfterGrace : Prop) : Prop :=
  c.sectionApplies "175.7" ∧
    (threeConsecutiveUnexcused ∧ missedNext ∧ (¬ validGraceGiven ∨ missedNextRegularAfterGrace))

/-- Section 175.8. Written resignation effective when sent or on indicated later date. -/
def resignationEffectiveDate (c : Context) (writtenNoticeToSecretaryGeneral : Prop) (sentDate : Nat) (laterDate : Option Nat) (effectiveDate : Nat) : Prop :=
  c.sectionApplies "175.8" ∧
    (writtenNoticeToSecretaryGeneral ∧ effectiveDate = max sentDate (laterDate.getD sentDate))

/-- Section 175.9. Secretary general notifies board at next meeting. -/
def notifyBoardOfVacancyFact (c : Context) (secretaryGeneralAscertainedCoveredFact notifiedNextMeeting : Prop) : Prop :=
  c.sectionApplies "175.9" ∧
    (secretaryGeneralAscertainedCoveredFact → notifiedNextMeeting)

/-- Section 175.10. Parent representative replacement procedure and unexpired term. -/
def fillParentVacancy (c : Context) (usedPrescribedDesignationProcedure : Prop) (term unexpired : Nat) : Prop :=
  c.sectionApplies "175.10" ∧
    (usedPrescribedDesignationProcedure ∧ term = unexpired)

/-- Section 175.10.1. Community seat designation by board and unexpired term. -/
def fillCommunityVacancy (c : Context) (designatedByFullBoard qualifiedAndEligible : Prop) (term unexpired : Nat) : Prop :=
  c.sectionApplies "175.10.1" ∧
    (designatedByFullBoard ∧ qualifiedAndEligible ∧ term = unexpired)

/-- Section 175.11. Staff vacancy filled by substitute or ordinary procedure for unexpired term. -/
def fillStaffVacancy (c : Context) (substituteDesignated designatedSubstituteUsed prescribedProcedureFollowed : Prop) (term unexpired : Nat) : Prop :=
  c.sectionApplies "175.11" ∧
    (term = unexpired ∧ ((substituteDesignated ∧ designatedSubstituteUsed) ∨ (¬ substituteDesignated ∧ prescribedProcedureFollowed)))

/-- Section 175.12. Discretionary ministerial replacement if covered vacancy remains open too long. -/
def ministerMayFillVacancy (c : Context) (coveredVacancy reasonableTimeExpired qualifiedAndEligible : Prop) : Prop :=
  c.sectionApplies "175.12" ∧
    (coveredVacancy ∧ reasonableTimeExpired ∧ qualifiedAndEligible)

/-- Section 176. English-language parent or community seat disqualification for prescribed corrupt practice. -/
def electoralCorruptionDisqualification (c : Context) (englishParentOrCommunitySeat qualifyingConviction statutoryPeriodActive : Prop) : Prop :=
  c.sectionApplies "176" ∧
    (englishParentOrCommunitySeat ∧ qualifyingConviction ∧ statutoryPeriodActive)

/-- Section 176.1. Board role and service-improvement duty. -/
def boardServiceImprovementDuties (c : Context) (respectsRoles seeksServiceImprovement : Prop) : Prop :=
  c.sectionApplies "176.1" ∧
    (respectsRoles ∧ seeksServiceImprovement)

/-- Section 177. Board member protection against prosecution for good-faith acts in office. -/
def boardGoodFaithProtection (c : Context) (member actingInFunctions goodFaith : Prop) : Prop :=
  c.sectionApplies "177" ∧
    (member ∧ actingInFunctions ∧ goodFaith)

/-- Section 177.1. Selected director care, prudence, diligence, honesty and loyalty obligations. -/
def boardMemberConduct (c : Context) (withinPowers reasonablyCarefulPrudentDiligent honestAndLoyal centreAndPopulationInterests : Prop) : Prop :=
  c.sectionApplies "177.1" ∧
    (withinPowers ∧ reasonablyCarefulPrudentDiligent ∧ honestAndLoyal ∧ centreAndPopulationInterests)

/-- Section 177.2. Centre assumes defence in third-party proceedings for board functions. -/
def centreDefenceDuty (c : Context) (boardMember thirdPartyProceedings actsInBoardFunctions defenceAssumed : Prop) : Prop :=
  c.sectionApplies "177.2" ∧
    (boardMember ∧ thirdPartyProceedings ∧ actsInBoardFunctions → defenceAssumed)

/-- Section 178. Participation in employee liability insurance on the same conditions while in office. -/
def coveredOfficialMayJoinInsurance (c : Context) (coveredBoardOrCommitteeMember remainsInOffice sameEmployeeConditions : Prop) : Prop :=
  c.sectionApplies "178" ∧
    (coveredBoardOrCommitteeMember ∧ remainsInOffice ∧ sameEmployeeConditions)

/-- Section 183. Management advisory committee composition and leadership. -/
def managementAdvisoryCommittee (c : Context) (directorGeneralDirects requiredPrincipalsAndExecutives principalsFormMajority : Prop) : Prop :=
  c.sectionApplies "183" ∧
    (directorGeneralDirects ∧ requiredPrincipalsAndExecutives ∧ principalsFormMajority)

/-- Section 184. Replacement by regional and central committees and consultation. -/
def regionalManagementCommitteeOption (c : Context) (regionalCommittees centralDelegatesAndExecutives consultedPrincipals : Prop) : Prop :=
  c.sectionApplies "184" ∧
    (regionalCommittees ∧ centralDelegatesAndExecutives ∧ consultedPrincipals)

/-- Section 185. Selected representation on the student services advisory committee. -/
def studentServicesAdvisoryComposition (c : Context) (parentsDesignated staffRepresentatives serviceOrganizationRepresentatives principalRepresentative : Prop) : Prop :=
  c.sectionApplies "185" ∧
    (parentsDesignated ∧ staffRepresentatives ∧ serviceOrganizationRepresentatives ∧ principalRepresentative)

/-- Section 186. Strict parental majority on the advisory committee. -/
def parentMajority (c : Context) (parents members : Nat) : Prop :=
  c.sectionApplies "186" ∧
    (parents ≤ members ∧ members < 2 * parents)

/-- Section 187. Selected advisory functions on organization and resource allocation. -/
def studentServicesCommitteeAdvisoryRole (c : Context) (advisesCentreOnOrganization advisesAllocationCommittee : Prop) : Prop :=
  c.sectionApplies "187" ∧
    (advisesCentreOnOrganization ∧ advisesAllocationCommittee)

/-- Section 187.1. Annual communication of available resources and their allocation. -/
def annualStudentServicesResourceDisclosure (c : Context) (annualAmountReported annualAllocationReported considersMinisterPolicies : Prop) : Prop :=
  c.sectionApplies "187.1" ∧
    (annualAmountReported ∧ annualAllocationReported ∧ considersMinisterPolicies)

/-- Section 188. Transportation advisory committee when centre provides transportation. -/
def transportAdvisoryCommitteeDuty (c : Context) (providesTransportation establishedCompliantCommittee : Prop) : Prop :=
  c.sectionApplies "188" ∧
    (providesTransportation → establishedCompliantCommittee)

/-- Section 189. Selected parents’ committee representation rules. -/
def parentsCommitteeMembership (c : Context) (oneElectedRepresentativePerSchool designatedStudentServicesRepresentative : Prop) : Prop :=
  c.sectionApplies "189" ∧
    (oneElectedRepresentativePerSchool ∧ designatedStudentServicesRepresentative)

/-- Section 190. Annual election meeting deadline and caller. -/
def parentsCommitteeChairElectionMeeting (c : Context) (calledBeforeFirstSundayNovember properCaller chairElectionPurpose : Prop) : Prop :=
  c.sectionApplies "190" ∧
    (calledBeforeFirstSundayNovember ∧ properCaller ∧ chairElectionPurpose)

/-- Section 191. Regional and central parents’ committee replacement structure. -/
def regionalParentsCommitteeSubstitution (c : Context) (regionsHaveCommittees centralDelegatesAndStudentServicesRepresentative : Prop) : Prop :=
  c.sectionApplies "191" ∧
    (regionsHaveCommittees ∧ centralDelegatesAndStudentServicesRepresentative)

/-- Section 192. Selected parents’ committee functions. -/
def parentsCommitteeEngagement (c : Context) (raisesPublicEducationAwareness proposesParentalInvolvementSupport : Prop) : Prop :=
  c.sectionApplies "192" ∧
    (raisesPublicEducationAwareness ∧ proposesParentalInvolvementSupport)

/-- Section 193. Parents’ committee consultation on territorial reorganization. -/
def consultOnReorganization (c : Context) (territorialDivisionAnnexationOrMerger consultedParentsCommittee : Prop) : Prop :=
  c.sectionApplies "193" ∧
    (territorialDivisionAnnexationOrMerger → consultedParentsCommittee)

/-- Section 193.0.1. Two directions of document forwarding. -/
def forwardParentCommitteeDocuments (c : Context) (committeeRequestedMailing addressedToParents forwardedToParents parentWishesToSend forwardedToCommittee : Prop) : Prop :=
  c.sectionApplies "193.0.1" ∧
    ((committeeRequestedMailing ∧ addressedToParents → forwardedToParents) ∧ (parentWishesToSend → forwardedToCommittee))

/-- Section 193.1. Board establishment of three required committees. -/
def requiredGovernanceCommittees (c : Context) (governanceEthics audit humanResources : Prop) : Prop :=
  c.sectionApplies "193.1" ∧
    (governanceEthics ∧ audit ∧ humanResources)

/-- Section 193.2. Fifteen-member ceiling, principal majority and leadership. -/
def allocationCommitteeComposition (c : Context) (principals members : Nat) (directorGeneralDirects requiredRepresentation : Prop) : Prop :=
  c.sectionApplies "193.2" ∧
    (members ≤ 15 ∧ principals ≤ members ∧ members < 2 * principals ∧ directorGeneralDirects ∧ requiredRepresentation)

/-- Section 193.3. Recommendations on annual revenue allocation and criteria. -/
def allocationRecommendations (c : Context) (annualObjectivesAndPrinciples criteriaAndAllocation : Prop) : Prop :=
  c.sectionApplies "193.3" ∧
    (annualObjectivesAndPrinciples ∧ criteriaAndAllocation)

/-- Section 193.4. Annual recommendation on educational institution surplus allocation. -/
def annualSurplusRecommendation (c : Context) (annualRecommendationToBoard compliesWith9624 : Prop) : Prop :=
  c.sectionApplies "193.4" ∧
    (annualRecommendationToBoard ∧ compliesWith9624)

/-- Section 193.5. Option to entrust allocation functions to management advisory committee. -/
def managementCommitteeMayAssumeAllocation (c : Context) (compliantComposition supplementedAsAuthorized : Prop) : Prop :=
  c.sectionApplies "193.5" ∧
    (compliantComposition ∨ supplementedAsAuthorized)

/-- Section 193.6. Eighteen-member ceiling, representation, required experience and leadership. -/
def studentSuccessCommitteeComposition (c : Context) (members : Nat) (requiredRepresentation experienceWithCoveredStudents designatedLeader : Prop) : Prop :=
  c.sectionApplies "193.6" ∧
    (members ≤ 18 ∧ requiredRepresentation ∧ experienceWithCoveredStudents ∧ designatedLeader)

/-- Section 193.7. Selected plan, results and recommendations functions. -/
def studentSuccessCommitteeFunctions (c : Context) (developsAndProposesPlan analyzesOutcomes recommendsImplementation : Prop) : Prop :=
  c.sectionApplies "193.7" ∧
    (developsAndProposesPlan ∧ analyzesOutcomes ∧ recommendsImplementation)

/-- Section 193.8. Required consultations in developing commitment-to-success plan. -/
def studentSuccessPlanConsultation (c : Context) (developingPlan requiredStakeholdersConsulted : Prop) : Prop :=
  c.sectionApplies "193.8" ∧
    (developingPlan → requiredStakeholdersConsulted)

/-- Section 193.9. Reasons and communication of minutes on board rejection. -/
def studentSuccessPlanRejection (c : Context) (rejected reasonsAtMeeting minutesSent : Prop) : Prop :=
  c.sectionApplies "193.9" ∧
    (rejected → reasonsAtMeeting ∧ minutesSent)

/-- Section 194. Access to centre premises, facilities and free administrative support. -/
def committeeSupport (c : Context) (premisesOrSupport requestedOnEstablishedTerms : Prop) : Prop :=
  c.sectionApplies "194" ∧
    (premisesOrSupport ∧ requestedOnEstablishedTerms)

/-- Section 195. Three sittings minimum under internal rules and interactive remote participation. -/
def committeeProcedure (c : Context) (annualSittings : Nat) (rulesEstablished remoteParticipation : Prop) (allCanCommunicate : Prop) : Prop :=
  c.sectionApplies "195" ∧
    (3 ≤ annualSittings ∧ rulesEstablished ∧ (remoteParticipation → allCanCommunicate))

/-- Section 196. Committee member protection for good-faith acts in discharge of functions. -/
def committeeGoodFaithProtection (c : Context) (committeeMember actingInFunctions goodFaith : Prop) : Prop :=
  c.sectionApplies "196" ∧
    (committeeMember ∧ actingInFunctions ∧ goodFaith)

/-- Section 197. Annual operating budget adoption, administration, accounting and balance. -/
def committeeBudgetDuty (c : Context) (annualBudgetAdopted administered accountedToCentre balanced : Prop) : Prop :=
  c.sectionApplies "197" ∧
    (annualBudgetAdopted ∧ administered ∧ accountedToCentre ∧ balanced)

end QuebecLaw.PublicEducation.Provisions301To350
