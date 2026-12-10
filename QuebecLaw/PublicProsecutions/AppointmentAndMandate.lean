namespace QuebecLaw.PublicProsecutions.AppointmentAndMandate

inductive AgreementRoute where
  | governmentCounterpart
  | governmentDepartment
  | municipalityBodyOrPerson

inductive TerminationRoute where
  | civil (publicBody beforeMeritsJudgment : Prop)
  | disciplinary (coveredComplaint : Prop)
  | fiscal (qualifyingTiming : Prop)

/-- Section 1. Office directs State prosecutions with statutory independence and Deputy Attorney General status. -/
def directorStatusApplies
    (holdsOffice : Prop) : Prop :=
  holdsOffice

/-- Section 2. Assembly supermajority, advocate experience, nomination and selection prerequisites. -/
def directorAppointmentGate
    (members approving practiceYears : Nat) (primeMinisterMoves ministerRecommended selectionCommitteeQualified singlePrivateMeetingHeld : Prop) : Prop :=
  0 < members ∧ approving ≤ members ∧ 2 * members ≤ 3 * approving ∧ 10 ≤ practiceYears ∧ primeMinisterMoves ∧ ministerRecommended ∧ selectionCommitteeQualified ∧ singlePrivateMeetingHeld

/-- Section 3. Reopen applications when evaluation yields fewer than two qualified candidates. -/
def renewedInvitationRequired
    (evaluationConcluded : Prop) (qualifiedCandidates : Nat) : Prop :=
  evaluationConcluded ∧ qualifiedCandidates < 2

/-- Section 4. Seven-year non-renewable term. -/
def directorTermSatisfied
    (years : Nat) (renewed : Prop) : Prop :=
  years = 7 ∧ ¬ renewed

/-- Section 5. At most three deputies, at least one qualifying prosecutor, and five-to-seven year terms. -/
def deputyAppointmentsSatisfied
    (deputies qualifyingProsecutors : Nat) (eachTerm : Nat → Prop) : Prop :=
  1 ≤ qualifyingProsecutors ∧ qualifyingProsecutors ≤ deputies ∧ deputies ≤ 3 ∧ ∀ term, eachTerm term → (5 ≤ term ∧ term ≤ 7)

/-- Section 6. Assembly-only dismissal for cause on motion, recommendation and Ethics Commissioner report with two-thirds approval. -/
def directorDismissalGate
    (members approving : Nat) (cause primeMinisterMotion ministerRecommendation reportReceived : Prop) : Prop :=
  0 < members ∧ approving ≤ members ∧ 2 * members ≤ 3 * approving ∧ cause ∧ primeMinisterMotion ∧ ministerRecommendation ∧ reportReceived

/-- Section 6.1. Unpaid deputy suspension for cause after recommendation and written report, up to three months. -/
def deputyUnpaidSuspensionGate
    (months : Nat) (cause governmentActs ministerRecommendation reportReceived : Prop) : Prop :=
  months ≤ 3 ∧ cause ∧ governmentActs ∧ ministerRecommendation ∧ reportReceived

/-- Section 6.2. Ethics Commissioner investigates and reports in writing on sufficient cause. -/
def ethicsInquiryReportSatisfied
    (inquiryConducted writtenReportToMinister addressesSufficientCause : Prop) : Prop :=
  inquiryConducted ∧ writtenReportToMinister ∧ addressesSufficientCause

/-- Section 7. Once set, Director and deputy remuneration cannot be reduced. -/
def salaryProtectionSatisfied
    (remunerationSet remunerationReduced : Prop) : Prop :=
  remunerationSet → ¬ remunerationReduced

/-- Section 8. Schedule 1 oath before chief judge and entry into office. -/
def officeOathSatisfied
    (scheduleOneOath beforeTakingOffice beforeChiefJudgeOfCourtOfQuebec : Prop) : Prop :=
  scheduleOneOath ∧ beforeTakingOffice ∧ beforeChiefJudgeOfCourtOfQuebec

/-- Section 9. Vacancy interim deputy route with ten years as advocate and cap of 18 months. -/
def vacancyDesignationAvailable
    (practiceYears months : Nat) (vacant designatedDeputy prosecutor : Prop) : Prop :=
  vacant ∧ designatedDeputy ∧ prosecutor ∧ 10 ≤ practiceYears ∧ months ≤ 18

/-- Section 10. Full-time functions and prohibition on partisan political activity. -/
def serviceRestrictionsSatisfied
    (fullTime partisanActivity : Prop) : Prop :=
  fullTime ∧ ¬ partisanActivity

/-- Section 11. Recognizes Director, deputy and delegated personnel signature routes. -/
def directorSignatureBinding
    (directorSigned deputySigned personnelSigned delegationCoversSignature : Prop) : Prop :=
  directorSigned ∨ deputySigned ∨ (personnelSigned ∧ delegationCoversSignature)

/-- Section 12. Head office within Québec City with Gazette notice. -/
def headOfficeRequirementsSatisfied
    (inVilleDeQuebec noticePublishedInGazette : Prop) : Prop :=
  inVilleDeQuebec ∧ noticePublishedInGazette

/-- Section 13. Director prosecutes under named criminal and penal frameworks. -/
def prosecutionMandateApplies
    (criminalCode youthJustice otherFederalWithQuebecAuthority penalProcedure : Prop) : Prop :=
  criminalCode ∨ youthJustice ∨ otherFederalWithQuebecAuthority ∨ penalProcedure

/-- Section 14. Director carries out federal property custody and management responsibilities for Attorney General. -/
def federalPropertyManagementMandateApplies
    (directorSeizedOfCase propertySeizedRestrainedOrForfeitedUnderFederalLaw : Prop) : Prop :=
  directorSeizedOfCase ∧ propertySeizedRestrainedOrForfeitedUnderFederalLaw

/-- Section 15. Prompt notice on specified appeals and cases. -/
def promptAttorneyGeneralNoticeRequired
    (supremeCourtAppeal appealCourtGeneralInterest caseMayRaiseGeneralInterestOrRequireIntervention : Prop) : Prop :=
  supremeCourtAppeal ∨ appealCourtGeneralInterest ∨ caseMayRaiseGeneralInterestOrRequireIntervention

/-- Section 16. Supervised delegation of essential functions excludes Deputy Attorney General Criminal Code powers. -/
def ordinaryFunctionDelegationAvailable
    (underDirectorAuthority essentialToResponsibilities remainsSupervised deputyAttorneyGeneralCriminalCodePower : Prop) : Prop :=
  underDirectorAuthority ∧ essentialToResponsibilities ∧ remainsSupervised ∧ ¬ deputyAttorneyGeneralCriminalCodePower

/-- Section 17. Director may participate in listed inquiries on request or intervene on own initiative. -/
def inquiryParticipationAvailable
    (qualifyingInquiry requestedByInquiryAuthority directorInitiative : Prop) : Prop :=
  qualifyingInquiry ∧ (requestedByInquiryAuthority ∨ directorInitiative)

/-- Section 18. Prosecution instructions incorporate ministerial policies and are accessible to public. -/
def prosecutorInstructionsSatisfied
    (incorporatesMinisterPolicies publiclyAccessible : Prop) : Prop :=
  incorporatesMinisterPolicies ∧ publiclyAccessible

/-- Section 19. Provide requested expertise on statutes within mandate. -/
def attorneyGeneralExpertiseDuty
    (attorneyGeneralRequested relevantActs : Prop) : Prop :=
  attorneyGeneralRequested ∧ relevantActs

/-- Section 20. Director may require additional investigation into a referred case from qualifying personnel. -/
def furtherInvestigationRequestAvailable
    (referredCase requestedOfAuthorizedLawEnforcement : Prop) : Prop :=
  referredCase ∧ requestedOfAuthorizedLawEnforcement

/-- Section 21. Classifies prosecution agreement routes and added Minister authorization for municipality, body or person. -/
def prosecutionAgreementAvailable
    (route : AgreementRoute) (applicableLawAllows ministerAuthorized : Prop) : Prop :=
  applicableLawAllows ∧ (match route with | .governmentCounterpart | .governmentDepartment => True | .municipalityBodyOrPerson => ministerAuthorized)

/-- Section 22. Minister publishes policies and measures and brings them to Director’s attention. -/
def ministerPolicyCommunicationSatisfied
    (gazettePublished directorInformed : Prop) : Prop :=
  gazettePublished ∧ directorInformed

/-- Section 23. Consultation, notice or instructions and prompt Gazette publication unless properly delayed. -/
def attorneyGeneralTakeoverProcedureSatisfied
    (directorConsulted noticeOrInstructionsGiven promptPublicationOrProperDelay : Prop) : Prop :=
  directorConsulted ∧ noticeOrInstructionsGiven ∧ promptPublicationOrProperDelay

/-- Section 24. Attorney General may intervene at first instance or on appeal after Director notice for exceptional public interest. -/
def attorneyGeneralInterventionAvailable
    (exceptionalPublicInterest directorNotified : Prop) : Prop :=
  exceptionalPublicInterest ∧ directorNotified

/-- Section 24.1. Cooperating-witness termination routes for civil, disciplinary and fiscal matters under statutory criteria. -/
def cooperationTerminationAvailable
    (publicInterestAllows qualifyingAgreement factsOfWitnessStatement : Prop) (route : TerminationRoute) : Prop :=
  publicInterestAllows ∧ qualifyingAgreement ∧ factsOfWitnessStatement ∧ (match route with | .civil publicBody beforeMeritsJudgment => publicBody ∧ beforeMeritsJudgment | .disciplinary coveredComplaint => coveredComplaint | .fiscal qualifyingTiming => qualifyingTiming)

/-- Section 24.2. Civil termination requires party notice and filing in court office. -/
def civilTerminationNoticeSatisfied
    (notifiedParties filedWithCourt : Prop) : Prop :=
  notifiedParties ∧ filedWithCourt

/-- Section 24.3. Public body and cooperating witness each bear own legal expenses after civil termination. -/
def terminationExpensesKeptSeparate
    (civilTerminated publicBodyPaysOwn witnessPaysOwn : Prop) : Prop :=
  civilTerminated → (publicBodyPaysOwn ∧ witnessPaysOwn)

/-- Section 24.4. Termination for a covered agreement reason requires notice to section 24.2 recipients. -/
def cooperationEndNoticeRequired
    (terminatedAgreement agreementGround statementOrTestimonyRelated : Prop) : Prop :=
  terminatedAgreement ∧ agreementGround ∧ statementOrTestimonyRelated

/-- Section 24.5. Eligible body, complainant or Minister can reinstate on notice, with prescription restarting on notification date. -/
def reinstatementAndPrescriptionGate
    (section24Point4NoticeReceived eligibleActor previouslyTerminatedUnder24Point1 : Prop) : Prop :=
  section24Point4NoticeReceived ∧ eligibleActor ∧ previouslyTerminatedUnder24Point1

/-- Section 25. Director appoints Québec-authorized advocate who takes Schedule 2 oath before office. -/
def prosecutorEntryRequirementsSatisfied
    (authorizedQuebecAdvocate directorAppointed oathBeforeDirectorOrDeputy beforeEntry : Prop) : Prop :=
  authorizedQuebecAdvocate ∧ directorAppointed ∧ oathBeforeDirectorOrDeputy ∧ beforeEntry

/-- Section 26. Director appoints chief and assistant chief attorneys from prosecutors. -/
def chiefAttorneyAppointmentAvailable
    (criminalAndPenalProsecutingAttorney directorAppoints : Prop) : Prop :=
  criminalAndPenalProsecutingAttorney ∧ directorAppoints

/-- Section 27. Exclusive duties except outside office or employment with authorization. -/
def outsideEmploymentRestrictionSatisfied
    (holdsOtherOfficeOrEmployment directorAuthorized : Prop) : Prop :=
  holdsOtherOfficeOrEmployment → directorAuthorized

end QuebecLaw.PublicProsecutions.AppointmentAndMandate
