namespace QuebecLaw.GeneralAndVocationalColleges.Provisions001To042

/-- The applicable statutory edition and provision must be verified for the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 2. Government establishment by letters patent under the Great Seal, on ministerial recommendation. -/
def establishmentAuthority (c : Context) (recommended greatSeal collegeInstruction : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (recommended ∧ greatSeal ∧ collegeInstruction)

/-- Section 3. Mandatory name, head office and five first designated members. -/
def patentRequiredContents (c : Context) (collegeName headOffice firstFiveMinisterialMembers : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (collegeName ∧ headOffice ∧ firstFiveMinisterialMembers)

/-- Section 4. Draft Gazette publication and notice, initiative or petition, recommendation and 45-day period. -/
def supplementaryPatentPublicationGate (c : Context) (petition ownInitiative recommended draftPublished noticeContents : Prop) (daysSincePublication : Nat) : Prop :=
  c.sectionApplies "4" ∧
    (((petition ∨ ownInitiative) ∧ recommended) ∧ draftPublished ∧ noticeContents ∧ 45 ≤ daysSincePublication)

/-- Section 5. Gazette notice for an issued original or supplementary patent. -/
def noticePublicationDuty (c : Context) (originalOrSupplementaryPatentIssued : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (originalOrSupplementaryPatentIssued)

/-- Section 6. College authority to implement a program authorized by the Minister; subparagraph repeal retained as a source limitation. -/
def authorizedProgramPower (c : Context) (ministerAuthorized : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (ministerAuthorized)

/-- Section 6.0.1. Ancillary-purpose and commercial-object limits, with applicable full-time student priority. -/
def ancillaryActivityGate (c : Context) (listedPurpose mainlyCommercial observesStudentPriority : Prop) : Prop :=
  c.sectionApplies "6.0.1" ∧
    (listedPurpose ∧ ¬ mainlyCommercial ∧ observesStudentPriority)

/-- Section 6.0.2. Deemed cancellation clause and effectiveness on receipt for reasonably threatening conduct during use. -/
def deemedCancellationEffective (c : Context) (immovableUseContract safetyThreat occurredDuringUse noticeReceived : Prop) : Prop :=
  c.sectionApplies "6.0.2" ∧
    (immovableUseContract ∧ safetyThreat ∧ occurredDuringUse ∧ noticeReceived)

/-- Section 6.1. Agreement with a qualifying school transportation provider under the Education Act. -/
def studentTransportationAgreement (c : Context) (eligibleProvider agreementUnderEducationAct : Prop) : Prop :=
  c.sectionApplies "6.1" ∧
    (eligibleProvider ∧ agreementUnderEducationAct)

/-- Section 7. Government permission, necessity and religious and educational use exclusions. -/
def expropriationGate (c : Context) (governmentAuthorized necessary religiousUse educationalUse : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (governmentAuthorized ∧ necessary ∧ ¬ religiousUse ∧ ¬ educationalUse)

/-- Section 8. Board membership on appointment or election for prescribed categories. -/
def boardMembershipAttaches (c : Context) (listedMember properlyAppointedOrElected : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (listedMember ∧ properlyAppointedOrElected)

/-- Section 8.1. Multisite board supermajority, maximum size, minority grouping and minimum seats. -/
def multisiteBoardChangeGate (c : Context) (locations yes members proposed parentStaffStudent other : Nat) (minimumByGroup : Prop) : Prop :=
  c.sectionApplies "8.1" ∧
    (2 ≤ locations ∧ 0 < members ∧ yes ≤ members ∧ 2 * members ≤ 3 * yes ∧ proposed ≤ 25 ∧ proposed = parentStaffStudent + other ∧ parentStaffStudent < other ∧ minimumByGroup)

/-- Section 9. Fixed versus maximum prescribed terms and no second consecutive renewal. -/
def boardTermGate (c : Context) (termYears statutoryYears consecutiveRenewals : Nat) (variableTerm : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (((variableTerm ∧ 0 < termYears ∧ termYears ≤ statutoryYears) ∨ (¬ variableTerm ∧ termYears = statutoryYears)) ∧ consecutiveRenewals ≤ 1)

/-- Section 10. Loss of qualifications and parent-member remainder of term exception. -/
def qualifiedOrSavedParentMember (c : Context) (qualifications retainedParentTerm : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (qualifications ∨ retainedParentTerm)

/-- Section 11. Holdover until reappointment or replacement subject to section 10. -/
def ordinaryHoldover (c : Context) (section10Allows remainsUnreplacedAndUnreappointed : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (section10Allows ∧ remainsUnreplacedAndUnreappointed)

/-- Section 12. Written disclosure, abstention, avoidance of influence and withdrawal for covered board members. -/
def enterpriseConflictCompliance (c : Context) (coveredMember interestConflicts disclosedInWriting toDirectorGeneral abstained avoidedInfluence withdrew : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (coveredMember ∧ interestConflicts → disclosedInWriting ∧ toDirectorGeneral ∧ abstained ∧ avoidedInfluence ∧ withdrew)

/-- Section 13. Exercise of college rights and powers by the statutory board. -/
def properBoardExercisesPowers (c : Context) (constitutedUnder8 : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (constitutedUnder8)

/-- Section 14. Eligibility for the ordinary annual choice of chair. -/
def ordinaryBoardChairCandidate (c : Context) (boardMember staffMember student : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (boardMember ∧ ¬ staffMember ∧ ¬ student)

/-- Section 15. Four yearly meetings at minimum and by-law intervals. -/
def boardMeetingFloor (c : Context) (annualMeetings : Nat) (meetsBylawIntervals : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (4 ≤ annualMeetings ∧ meetsBylawIntervals)

/-- Section 16. Ordinary administration and other powers assigned by by-law. -/
def executiveCommitteePower (c : Context) (ordinaryAdministration assignedByBylaw : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (ordinaryAdministration ∨ assignedByBylaw)

/-- Section 16.1. Multi-year strategic plan, student success plan, annual review, transmission and publication. -/
def strategicPlanCompliance (c : Context) (multiYear contextAndMinistryDirections objectivesAndMeasures studentSuccess annualReview updatedIfNecessary sentToMinister madePublic : Prop) : Prop :=
  c.sectionApplies "16.1" ∧
    (multiYear ∧ contextAndMinistryDirections ∧ objectivesAndMeasures ∧ studentSuccess ∧ annualReview ∧ updatedIfNecessary ∧ sentToMinister ∧ madePublic)

/-- Section 16.2. Clear and accessible explanatory document distributed to students and staff. -/
def successPlanCommunication (c : Context) (clear accessible distributedToStudents distributedToStaff : Prop) : Prop :=
  c.sectionApplies "16.2" ∧
    (clear ∧ accessible ∧ distributedToStudents ∧ distributedToStaff)

/-- Section 17. Creation and selected required academic council membership and representation. -/
def academicCouncilComposition (c : Context) (createdByBoard compositionByBylaw deanPresides programStaffAppointed teachingAndProfessionalRepsElected studentsAppointed : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (createdByBoard ∧ compositionByBylaw ∧ deanPresides ∧ programStaffAppointed ∧ teachingAndProfessionalRepsElected ∧ studentsAppointed)

/-- Section 17.0.1. Advisory jurisdiction over programs, attainment evaluation and certification. -/
def academicAdvisoryScope (c : Context) (programMatter learningEvaluation certification : Prop) : Prop :=
  c.sectionApplies "17.0.1" ∧
    (programMatter ∨ learningEvaluation ∨ certification)

/-- Section 17.0.2. Prior academic-council referral of listed proposals. -/
def academicCouncilPriorReferral (c : Context) (listedProposal referredBeforeDiscussion : Prop) : Prop :=
  c.sectionApplies "17.0.2" ∧
    (listedProposal → referredBeforeDiscussion)

/-- Section 17.1. Special technical program prerequisites and consultation for covered agricultural fields. -/
def technicalProgramSpecialStatusGate (c : Context) (collegeRequested specializedTrainingAndOrganization agriculturalFields affectedCollegesConsulted : Prop) : Prop :=
  c.sectionApplies "17.1" ∧
    (collegeRequested ∧ specializedTrainingAndOrganization ∧ (agriculturalFields → affectedCollegesConsulted))

/-- Section 17.2. Ministerial authorization after consulting concerned ministers for creating a technology transfer centre. -/
def technologyTransferCentreGate (c : Context) (ministerAuthorized concernedMinistersConsulted : Prop) : Prop :=
  c.sectionApplies "17.2" ∧
    (ministerAuthorized ∧ concernedMinistersConsulted)

/-- Section 18. Selected subject matter of the Government regulation governing college education. -/
def collegeEducationRegulationScope (c : Context) (admission registration programs evaluation certification : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (admission ∨ registration ∨ programs ∨ evaluation ∨ certification)

/-- Section 18.0.1. Selected statutory scope for regulations governing college immovable alienation; subparagraph repeal noted. -/
def immovableAlienationRegulationScope (c : Context) (standards conditions procedure nominalPriceCases : Prop) : Prop :=
  c.sectionApplies "18.0.1" ∧
    (standards ∨ conditions ∨ procedure ∨ nominalPriceCases)

/-- Section 18.0.2. Ministerial regulation on college policies, by-laws, registers and reporting; paragraph repeal noted. -/
def ministerialAdministrationRegulationScope (c : Context) (requiredBylawsOrPolicies registers reportsOrStatistics : Prop) : Prop :=
  c.sectionApplies "18.0.2" ∧
    (requiredBylawsOrPolicies ∨ registers ∨ reportsOrStatistics)

/-- Section 18.1. Scope for staff outside certified associations and Treasury Board authorization where required. -/
def uncertifiedStaffRegulationGate (c : Context) (staffNotAffiliated authorizationRequired treasuryAuthorized : Prop) : Prop :=
  c.sectionApplies "18.1" ∧
    (staffNotAffiliated ∧ (authorizationRequired → treasuryAuthorized))

/-- Section 19. By-law power for listed subjects subject to Act and regulations. -/
def collegeBylawGate (c : Context) (listedObject compliesWithActAndApplicableRegulations : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (listedObject ∧ compliesWithActAndApplicableRegulations)

/-- Section 19.1. Transmission of covered instruments and amendments on adoption. -/
def forwardAdoptedInstrument (c : Context) (coveredInstrumentOrAmendment copiedToMinisterUponAdoption : Prop) : Prop :=
  c.sectionApplies "19.1" ∧
    (coveredInstrumentOrAmendment → copiedToMinisterUponAdoption)

/-- Section 20. Three- to five-year appointment with academic council advice except first appointment. -/
def initialExecutiveAppointment (c : Context) (termYears : Nat) (firstAppointment academicCouncilConsulted : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (3 ≤ termYears ∧ termYears ≤ 5 ∧ (firstAppointment ∨ academicCouncilConsulted))

/-- Section 20.1. Conflicting-interest forfeiture and succession or gift exception. -/
def executiveInterestForfeiture (c : Context) (conflict inheritedOrGift promptRenunciationOrDisposal : Prop) : Prop :=
  c.sectionApplies "20.1" ∧
    (conflict ∧ ¬ (inheritedOrGift ∧ promptRenunciationOrDisposal))

/-- Section 20.2. At least two thirds of board members for dismissal or removal of director general or academic dean. -/
def executiveRemovalThreshold (c : Context) (yes members : Nat) : Prop :=
  c.sectionApplies "20.2" ∧
    (0 < members ∧ yes ≤ members ∧ 2 * members ≤ 3 * yes)

/-- Section 21. Same appointment method and only unexpired term for chair, executive committee or academic council vacancies. -/
def committeeCouncilOrChairVacancy (c : Context) (sameAppointmentMode : Prop) (replacementTerm remainingTerm : Nat) : Prop :=
  c.sectionApplies "21" ∧
    (sameAppointmentMode ∧ replacementTerm = remainingTerm)

/-- Section 22. Staff hiring preference from predecessor institutions, subject to consideration of needs and staff experience and competence. -/
def staffHiringPreferenceApplies (c : Context) (employedByPredecessor : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (employedByPredecessor)

/-- Section 24. Tuition protection for eligible Québec-resident full-time diploma or covered attestation students. -/
def collegeTuitionProhibition (c : Context) (courses periods : Nat) (regulatoryLesserLoad resident diploma coveredAttestation : Prop) : Prop :=
  c.sectionApplies "24" ∧
    ((4 ≤ courses ∨ 180 ≤ periods ∨ regulatoryLesserLoad) ∧ resident ∧ (diploma ∨ coveredAttestation))

end QuebecLaw.GeneralAndVocationalColleges.Provisions001To042
