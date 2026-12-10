import Std

namespace QuebecLaw.FinancialCooperatives.ReservesAndOfficerDuties

/-- Section 87.1. -/
def mayDrawFederationReserve (reserveCreatedByBylaw elementAllocatedUnderSection87
    elementRealized drawIncreasesDistributableSurplus : Prop) : Prop :=
  reserveCreatedByBylaw ∧ elementAllocatedUnderSection87 ∧ elementRealized ∧
    drawIncreasesDistributableSurplus

/-- Sections 88–89. The regulatory or federation capital shortfall is a
supplied amount. Transfer from each source is capped at its available balance. -/
structure GeneralReserveTransfers where
  futureDividendReserve : Nat
  stabilizationReserve : Nat
  communityDevelopmentFund : Nat
  unmetCapitalNeed : Nat
  deriving DecidableEq

def capitalTopUp (capitalNeed futureDividends stabilization communityDevelopment : Nat) :
    GeneralReserveTransfers :=
  let fromFuture := min capitalNeed futureDividends
  let fromStabilization := min (capitalNeed - fromFuture) stabilization
  let fromCommunity := min (capitalNeed - fromFuture - fromStabilization) communityDevelopment
  ⟨fromFuture, fromStabilization, fromCommunity,
    capitalNeed - fromFuture - fromStabilization - fromCommunity⟩

/-- Section 90. -/
def mayPayInterestOnCapitalSharesFromStabilizationReserve
    (section62Paragraph2ConditionsMet fundsNotTransferredToGeneralReserve : Prop) : Prop :=
  section62Paragraph2ConditionsMet ∧ fundsNotTransferredToGeneralReserve

/-- Section 90.1. -/
def futureDividendReserveUseComplies (dividendAllocationOrCommunityFundTransfer
    conformsToFederationStandards : Prop) : Prop :=
  dividendAllocationOrCommunityFundTransfer → conformsToFederationStandards

/-- Section 91. -/
def dividendsComply (formProvidedInCooperativeBylaws isCreditUnion
    allocationAndFormComplyWithFederationStandards : Prop) : Prop :=
  formProvidedInCooperativeBylaws ∧ (isCreditUnion → allocationAndFormComplyWithFederationStandards)

/-- Section 92, restricted to officers of a financial services cooperative. -/
def isFinancialCooperativeOfficer (boardDirector creditUnionSupervisoryBoardMember
    federationEthicsAndProfessionalConductBoardMember : Prop) : Prop :=
  boardDirector ∨ creditUnionSupervisoryBoardMember ∨ federationEthicsAndProfessionalConductBoardMember

/-- Section 93. -/
def isCooperativeManager (chiefManager appointedToManagerialPosition designatedByBoard : Prop) :
    Prop :=
  chiefManager ∨ appointedToManagerialPosition ∨ designatedByBoard

/-- Section 94. -/
def managerialAppointmentComplies (createdByBoard appointmentByBoard prohibitedByAct : Prop) :
    Prop :=
  createdByBoard ∧ appointmentByBoard ∧ ¬ prohibitedByAct

/-- Section 95. -/
def managerialPositionCreationWithinFederationLimits (creditUnionIsFederationMember
    authorizedByFederationBylaws : Prop) : Prop :=
  creditUnionIsFederationMember → authorizedByFederationBylaws

/-- Section 96. -/
def chiefManagerBoardOfficeProhibited (isCreditUnionChiefManager
    isPresidentOrVicePresidentOfItsBoard : Prop) : Prop :=
  isCreditUnionChiefManager ∧ isPresidentOrVicePresidentOfItsBoard

/-- Section 97. -/
def chiefManagerAdministrationComplies (exercisesFunctionsUnderBoardDirection
    remunerationDeterminedByBoard : Prop) : Prop :=
  exercisesFunctionsUnderBoardDirection ∧ remunerationDeterminedByBoard

/-- Section 98. -/
def chiefManagerEntitledToMeetingParticipation (chiefManagerIsNotDirector : Prop) : Prop :=
  chiefManagerIsNotDirector

def chiefManagerMustWithdraw (isDirector presenceUnderDiscussion boardRequestsWithdrawal : Prop) :
    Prop :=
  boardRequestsWithdrawal ∨ (¬ isDirector ∧ presenceUnderDiscussion)

/-- Section 99. -/
def directorPresumedMandatary (isDirectorOfFinancialServicesCooperative : Prop) : Prop :=
  isDirectorOfFinancialServicesCooperative

/-- Section 100. -/
def officerOrManagerNoticeTimely (daysSinceElectionOrAppointment : Nat)
    (nameAndAddressFurnishedToAuthority : Prop) : Prop :=
  daysSinceElectionOrAppointment ≤ 30 ∧ nameAndAddressFurnishedToAuthority

/-- Section 102. -/
def officerOrManagerMandataryDutiesCompliedWith (prudent diligent honest loyal actsInInterest
    civilCodeAndDivisionDutiesSatisfied : Prop) : Prop :=
  prudent ∧ diligent ∧ honest ∧ loyal ∧ actsInInterest ∧ civilCodeAndDivisionDutiesSatisfied

/-- Section 103. The source classifications encode the corresponding
competence, confidence, independence and federation-membership conditions. -/
inductive RelianceSource where
  | trustedCompetentCooperativeOrNetworkManager
  | retainedAndTrustedExpertWithinExpertise
  | trustedBoardCommitteeOfWhichOfficerIsNotMember
  | federationOrRetainedPersonForOfficerOfMemberCreditUnion

def presumedPrudentAndDiligent (_source : RelianceSource)
    (reliedOnReportInformationOrOpinion inGoodFaith reasonableGrounds : Prop) : Prop :=
  reliedOnReportInformationOrOpinion ∧ inGoodFaith ∧ reasonableGrounds

/-- Section 104. Legality of a credit or investment does not remove
section 102 duties. -/
def investmentOrCreditComplianceAloneDischargesSection102Duties : Bool := false

/-- Section 105. Supply the applicable exclusion under the legislation; the
French refers to honesty and loyalty and the English to honesty and fairness. -/
def liabilityWithinRequiredInsuranceScope (coveredOfficerManagerOrRequestedExternalDirector
    liabilityInThatCapacity statutoryConductExclusionApplies : Prop) : Prop :=
  coveredOfficerManagerOrRequestedExternalDirector ∧ liabilityInThatCapacity ∧
    ¬ statutoryConductExclusionApplies

/-- Section 106. -/
def mayCommunicateCooperativeOrMemberInformation (permittedByApplicableEthicsOrSupervisionRules :
    Prop) : Prop :=
  permittedByApplicableEthicsOrSupervisionRules

/-- Section 107. -/
def mustDefendAndPayCivilDamages (coveredCurrentOrFormerOfficerOrManager
    thirdPartyProceeding forActInPerformanceOfDuties grossFault separablePersonalFault : Prop) :
    Prop :=
  coveredCurrentOrFormerOfficerOrManager ∧ thirdPartyProceeding ∧ forActInPerformanceOfDuties ∧
    ¬ grossFault ∧ ¬ separablePersonalFault

def criminalOrPenalDefenceExpenseCondition (reasonableGroundsToBelieveConductLawful
    dischargedOrAcquitted proceedingsWithdrawnOrDismissed : Prop) : Prop :=
  reasonableGroundsToBelieveConductLawful ∨ dischargedOrAcquitted ∨ proceedingsWithdrawnOrDismissed

/-- Section 108. -/
def cooperativeProsecutionExpensesOwing (cooperativeProsecutedCoveredPersonForOfficialAct
    cooperativeLost courtRequiresPayment : Prop) : Prop :=
  cooperativeProsecutedCoveredPersonForOfficialAct ∧ cooperativeLost ∧ courtRequiresPayment

def courtMaySetPartialSuccessExpenses (cooperativeProsecutedCoveredPersonForOfficialAct
    cooperativeOnlyPartlySucceeded : Prop) : Prop :=
  cooperativeProsecutedCoveredPersonForOfficialAct ∧ cooperativeOnlyPartlySucceeded

/-- Section 109. -/
def externalDirectorOrOfficerReceivesDefenceProtections (actedAtCooperativesRequest
    actedAsDirectorOrOfficer cooperativeShareholderOrCreditorOfEntity : Prop) : Prop :=
  actedAtCooperativesRequest ∧ actedAsDirectorOrOfficer ∧ cooperativeShareholderOrCreditorOfEntity

/-- Section 110. -/
def repurchaseOrRedemptionSolidaryLiability (officerAuthorized unlawfulRepurchaseOrRedemption
    cooperativeDisbursedSums : Prop) : Prop :=
  officerAuthorized ∧ unlawfulRepurchaseOrRedemption ∧ cooperativeDisbursedSums

/-- Section 111. -/
def investmentOrCreditSolidaryLiability (officerAuthorized contravenedApplicableRule
    resultingLossesToCooperative : Prop) : Prop :=
  officerAuthorized ∧ contravenedApplicableRule ∧ resultingLossesToCooperative

/-- Section 112. -/
inductive KnowledgeBody where
  | creditUnionSupervisionBoard | federationEthicsAndProfessionalConductBoard

def officerLiabilityPrescriptionYears (_body : KnowledgeBody) : Nat := 3

/-- Section 113. The four routes carry distinct formal notice and inaction prerequisites. -/
inductive ClaimantRoute where
  | cooperative | federationAfterCreditUnionInaction
  | authorityAfterFederationInaction | authorityAfterUnaffiliatedCreditUnionInaction

def mayExerciseOfficerLiabilityAction (route : ClaimantRoute)
    (formalNoticeAndInactionPrerequisites opportunityForCooperativeObservations : Prop) :
    Prop :=
  match route with
  | .cooperative => True
  | _ => formalNoticeAndInactionPrerequisites ∧ opportunityForCooperativeObservations

/-- Section 113.1, for sections 110, 111 and 479.2. -/
def reasonableCareBarsOfficerLiability (reasonablePrudenceAndDiligenceInCircumstances : Prop) :
    Prop :=
  reasonablePrudenceAndDiligenceInCircumstances

def courtMayRelieveOfficerLiability (reasonable honest loyal courtConsidersFairToExcuse : Prop) :
    Prop :=
  reasonable ∧ honest ∧ loyal ∧ courtConsidersFairToExcuse

/-- Section 114. -/
def suspensionRemovesOfficerBoardRights (officerCurrentlySuspended : Prop) : Prop :=
  officerCurrentlySuspended

def suspensionBarsOfficerOrManagerFunctions (officerOrManagerCurrentlySuspended
    functionsInCooperativeOrSameFinancialGroupLegalPerson : Prop) : Prop :=
  officerOrManagerCurrentlySuspended ∧ functionsInCooperativeOrSameFinancialGroupLegalPerson

def termEndDuringSuspension (prescribedTermEnd : Nat) : Nat := prescribedTermEnd

end QuebecLaw.FinancialCooperatives.ReservesAndOfficerDuties
