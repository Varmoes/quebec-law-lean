namespace QuebecLaw.MunicipalElections.Provisions641To680

/-- E-2.2 s. 512.1. Authorization gate. -/
def privateIntervenorExpenseAuthorizationRequired (expenseWithinSection453Para9 : Prop) : Prop :=
  expenseWithinSection453Para9

/-- E-2.2 s. 512.2. Core elector application declarations. -/
def electorAuthorizationApplicationCoreRequirements
    (personalParticulars qualifiedElectorDeclaration directPromotionOppositionDisclaimer
      purposeStated : Prop) : Prop :=
  personalParticulars ∧ qualifiedElectorDeclaration ∧ directPromotionOppositionDisclaimer ∧ purposeStated

/-- E-2.2 s. 512.3. Core group particulars and majority declaration. -/
def groupAuthorizationApplicationCoreRequirements
    (groupParticulars leaderParticulars memberCount qualifiedElectorMajorityDeclaration : Prop) :
      Prop :=
  groupParticulars ∧ leaderParticulars ∧ memberCount ∧ qualifiedElectorMajorityDeclaration

/-- E-2.2 s. 512.4. Inclusive filing period and proper office.. -/
def privateIntervenorApplicationFiledTimely
    (daysBeforePoll : Nat) (filedWithProperReturningOfficer : Prop) : Prop :=
  20 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 40 ∧ filedWithProperReturningOfficer

/-- E-2.2 s. 512.4.1. Threshold for funding disclosure. -/
def privateIntervenorFundingDisclosureThreshold (dollarsProvided : Nat) : Prop :=
  100 ≤ dollarsProvided

/-- E-2.2 s. 512.5. Prompt issue and number for compliant applications. -/
def privateIntervenorAuthorizationIssuanceRequired (applicationComplies : Prop) : Prop :=
  applicationComplies

/-- E-2.2 s. 512.7. List delivery deadline and recipients. -/
def privateIntervenorAuthorizationListTransmissionTimely
    (daysBeforePoll : Nat) (sentToAuthorizedPartiesAndCandidates : Prop) : Prop :=
  15 ≤ daysBeforePoll ∧ sentToAuthorizedPartiesAndCandidates

/-- E-2.2 s. 512.8. One authorization per period and representative scope.. -/
def privateIntervenorAuthorizationUseComplies
    (authorizationsInPeriod : Nat) (usedOnlyInApplicablePeriod representativeOnlyActsForOwnGroup :
      Prop) : Prop :=
  authorizationsInPeriod ≤ 1 ∧ usedOnlyInApplicablePeriod ∧ representativeOnlyActsForOwnGroup

/-- E-2.2 s. 512.9. Five-day expense report and vouchers. -/
def resignedIntervenorRepresentativeReportTimely
    (daysSinceResignation : Nat) (reportAndVouchersToLeader : Prop) : Prop :=
  daysSinceResignation ≤ 5 ∧ reportAndVouchersToLeader

/-- E-2.2 s. 512.10. Replacement triggers. -/
def replacementIntervenorRepresentativeRequired (died resigned dismissed unableToAct : Prop) : Prop :=
  died ∨ resigned ∨ dismissed ∨ unableToAct

/-- E-2.2 s. 512.11. Party membership prohibition during election period.. -/
def intervenorPartyJoiningProhibited
    (electorIntervenorOrRepresentative duringElectionPeriod : Prop) : Prop :=
  electorIntervenorOrRepresentative ∧ duringElectionPeriod

/-- E-2.2 s. 512.12. Purpose scope and direct promotion or opposition prohibition.. -/
def intervenorExpensePurposeComplies
    (relatedToAuthorizedPurpose directlyPromotesOrOpposesCandidateOrParty : Prop) : Prop :=
  relatedToAuthorizedPurpose ∧ ¬ directlyPromotesOrOpposesCandidateOrParty

/-- E-2.2 s. 512.13. Prohibits joint or coordinated expense.. -/
def intervenorExpenseIndependenceComplies
    (jointExpense incurredByAgreementCollusionOrAssociation : Prop) : Prop :=
  ¬ jointExpense ∧ ¬ incurredByAgreementCollusionOrAssociation

/-- E-2.2 s. 512.14. Funding and permitted payment routes. -/
def intervenorExpensePaymentComplies
    (groupIntervenor : Bool) (ownFunds electorMembersFunds qualifyingAccount
      authorizedSignedChequeOrOrder transferFromAccount : Prop) : Prop :=
  (if groupIntervenor then electorMembersFunds else ownFunds) ∧ qualifyingAccount ∧
    (authorizedSignedChequeOrOrder ∨ transferFromAccount)

/-- E-2.2 s. 512.15. Exclusive representative power. -/
def groupIntervenorExpenseMustBeIncurredByRepresentative (incurredByGroupRepresentative : Prop) : Prop :=
  incurredByGroupRepresentative

/-- E-2.2 s. 512.16. Itemized invoice from $25 inclusive.. -/
def intervenorExpenseVoucherComplies
    (dollars : Nat) (itemizedInvoiceWithGoodsServicesAndPrice : Prop) : Prop :=
  25 ≤ dollars → itemizedInvoiceWithGoodsServicesAndPrice

/-- E-2.2 s. 512.17. Reporting deadline, form and supporting vouchers.. -/
def intervenorExpenseReportTimely
    (daysAfterPoll : Nat) (prescribedReportToTreasurer vouchersOrCertifiedCopies : Prop) : Prop :=
  daysAfterPoll ≤ 30 ∧ prescribedReportToTreasurer ∧ vouchersOrCertifiedCopies

/-- E-2.2 s. 512.18. Applies sections 499–501 and 506 with modifications. -/
def intervenorReportCrossReferencesApply (reportUnder51217 : Prop) : Prop :=
  reportUnder51217

/-- E-2.2 s. 512.19. Three withdrawal grounds. -/
def intervenorAuthorizationWithdrawalGround
    (falseOrInaccurateApplication applicantOrRepresentativeNoLongerQualifies
      contraventionOfApplicableAct : Prop) : Prop :=
  falseOrInaccurateApplication ∨ applicantOrRepresentativeNoLongerQualifies ∨ contraventionOfApplicableAct

/-- E-2.2 s. 512.20. Judicial contestation and prior service. -/
def intervenorAuthorizationContestationAllowed
    (rejectedOrWithdrawn priorServiceOnProperOfficer applicationToCourtOfQuebec : Prop) : Prop :=
  rejectedOrWithdrawn ∧ priorServiceOnProperOfficer ∧ applicationToCourtOfQuebec

/-- E-2.2 s. 513. Annual report tabling and routing.. -/
def treasurerOperationsReportComplies
    (applicable tabledByApril1 transmittedToChiefElectoralOfficer : Prop) : Prop :=
  applicable → tabledByApril1 ∧ transmittedToChiefElectoralOfficer

/-- E-2.2 s. 513.0.1. Scope of enforcement directive.. -/
def chiefElectoralOfficerEnforcementDirectiveInScope
    (directiveConcernsEnforcementOfChapter : Prop) : Prop :=
  directiveConcernsEnforcementOfChapter

/-- E-2.2 s. 513.1. Candidate disclosure and expenses return deadline with separate contribution threshold.. -/
def limitedRegimeCandidateReportTimely
    (daysAfterScheduledPoll : Nat) (coveredCandidate listAndReturnSentToTreasurer : Prop) : Prop :=
  coveredCandidate ∧ daysAfterScheduledPoll ≤ 90 ∧ listAndReturnSentToTreasurer

/-- E-2.2 s. 513.1.0.1. Nil declaration conditions and timing. -/
def nilCandidateDeclarationTimely
    (daysAfterPoll : Nat) (coveredCandidate noGiftReceivedOrCollected noElectionExpense
      prescribedDeclarationToTreasurer : Prop) : Prop :=
  coveredCandidate ∧ noGiftReceivedOrCollected ∧ noElectionExpense ∧ daysAfterPoll ≤ 90 ∧
    prescribedDeclarationToTreasurer

/-- E-2.2 s. 513.1.1. Individual gift and separate own-candidate contribution caps.. -/
def limitedRegimeGiftAndOwnContributionLimits
    (giftTotalPerCandidate candidateOwnTotal : Nat) (donorNaturalPerson : Prop) : Prop :=
  donorNaturalPerson ∧ giftTotalPerCandidate ≤ 200 ∧ candidateOwnTotal ≤ 800

/-- E-2.2 s. 513.1.2. Payment form for gifts over $50. -/
def limitedRegimeGiftPaymentComplies
    (dollars : Nat) (signedOrderFromQualifyingAccount payableToCandidate : Prop) : Prop :=
  50 < dollars → signedOrderFromQualifyingAccount ∧ payableToCandidate

/-- E-2.2 s. 513.2. Tabling triggers.. -/
def treasurerTablesCandidateDisclosure (listAndReturnReceived nilDeclarationReceived : Prop) : Prop :=
  listAndReturnReceived ∨ nilDeclarationReceived

/-- E-2.2 s. 513.3. Section 364 definition and sections 376 and 376.1 apply. -/
def candidateDisclosureTreasurerInterpretationApplies (chapterTreasurer : Prop) : Prop :=
  chapterTreasurer

/-- E-2.2 s. 514. Reference date for ordinary measure passage. -/
def ordinaryReferendumReferenceDate (measurePassageDate : Nat) : Nat := measurePassageDate

/-- E-2.2 s. 515. Territorial scope and village exclusions.. -/
def referendumTitleMunicipalScope (localMunicipality northernCreeOrNaskapiVillage : Prop) : Prop :=
  localMunicipality ∧ ¬ northernCreeOrNaskapiVillage

/-- E-2.2 s. 516. Consultative and statutory approval routes.. -/
def referendumTitleSubjectScope
    (coveredConsultativeReferendum statutoryReferendumOnMunicipalInstrument approvalPrecondition :
      Prop) : Prop :=
  coveredConsultativeReferendum ∨ (statutoryReferendumOnMunicipalInstrument ∧ approvalPrecondition)

/-- E-2.2 s. 516.1. Adapted Title I Chapter V Division IV cross-reference.. -/
def referendumImportsTitleIAdministrativeRules (withinReferendumTitle : Prop) : Prop :=
  withinReferendumTitle

/-- E-2.2 s. 517. Competence, constituencies, question form and resolution.. -/
def consultativeReferendumQuestionComplies
    (withinCouncilCompetence properElectorate yesOrNo questionDefinedByResolution : Prop) : Prop :=
  withinCouncilCompetence ∧ properElectorate ∧ yesOrNo ∧ questionDefinedByResolution

/-- E-2.2 s. 518. Domicile and property routes with personal qualifications, assessed at reference date.. -/
def qualifiedReferendumVoter
    (disqualifiedUnder524 naturalPerson adult canadianCitizen disqualifiedByCivilCode288
      localDomicile sixMonthsInQuebec qualifyingPropertyOrBusiness : Prop) : Prop :=
  ¬ disqualifiedUnder524 ∧ ((naturalPerson ∧ localDomicile ∧ sixMonthsInQuebec) ∨
    qualifyingPropertyOrBusiness) ∧ (naturalPerson → adult ∧ canadianCitizen ∧ ¬
    disqualifiedByCivilCode288)

/-- E-2.2 s. 519. One-year deeming and government-duty exception. -/
def referendumDomicileChangeDeemed
    (principalQuebecEstablishmentLeftMoreThanOneYear governmentDutiesOutsideQuebec : Prop) : Prop :=
  principalQuebecEstablishmentLeftMoreThanOneYear ∧ ¬ governmentDutiesOutsideQuebec

/-- E-2.2 s. 520. Detention alone preserves domicile.. -/
def referendumDomicileUnaffectedByDetention (detained : Prop) : Prop :=
  detained

/-- E-2.2 s. 521. Choice through list revision and persistence conditions. -/
def alternateReferendumDomicileElectionContinues
    (qualifyingResidence applicationDuringRevision choiceRevoked remainsAtSamePlace : Prop) : Prop
      :=
  qualifyingResidence ∧ applicationDuringRevision ∧ ¬ choiceRevoked ∧ remainsAtSamePlace

/-- E-2.2 s. 522. Ownership reference to Civil Code opposability requirements.. -/
def referendumImmovableOwnershipUsesCivilOpposability
    (ownershipDeterminedUnderThirdPersonOpposabilityRules : Prop) : Prop :=
  ownershipDeterminedUnderThirdPersonOpposabilityRules

/-- E-2.2 s. 523. Current eligibility and actual or deemed entry. -/
def referendumVoteExerciseComplies
    (qualifiedNow registeredAtVote deemedEnteredAfterAdmission : Prop) : Prop :=
  qualifiedNow ∧ (registeredAtVote ∨ deemedEnteredAfterAdmission)

/-- E-2.2 s. 513.1. Per-person disclosure threshold, including combined gifts. -/
def limitedRegimeContributionDisclosed (totalDollars : Nat) : Prop :=
  50 < totalDollars

end QuebecLaw.MunicipalElections.Provisions641To680
