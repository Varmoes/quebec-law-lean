namespace QuebecLaw.Derivatives.OffencesAndRegulation

def materialOrderInformation (relatesToOrderProjectedUnexecutedOrIntended
    likelySignificantEffectOnStandardizedDerivativePrice : Prop) : Prop :=
  relatesToOrderProjectedUnexecutedOrIntended ∧ likelySignificantEffectOnStandardizedDerivativePrice

inductive OrderInformationConduct where
  | trade | recommend | disclose

structure OrderInformationExceptions where
  reasonablyBelievedOtherAlreadyKnew : Prop
  necessaryBusinessDisclosureWithoutReasonToExpectMisuse : Prop
  priorWrittenAutomaticPlan : Prop
  priorWrittenObligation : Prop
  qualifyingPrincipalInstructions : Prop

/-- Section 145.1. Prior plans, obligations and instructions apply to transaction
conduct, while the necessary course-of-business exception concerns disclosure. -/
def materialOrderConductProhibited (conduct : OrderInformationConduct)
    (knowsMaterialOrderInformation concernsSubjectDerivativeOrInformation : Prop)
    (e : OrderInformationExceptions) : Prop :=
  knowsMaterialOrderInformation ∧ concernsSubjectDerivativeOrInformation ∧
    ¬ (e.reasonablyBelievedOtherAlreadyKnew ∨
      match conduct with
      | .trade => e.priorWrittenAutomaticPlan ∨ e.priorWrittenObligation ∨
          e.qualifyingPrincipalInstructions
      | .recommend => False
      | .disclose => e.necessaryBusinessDisclosureWithoutReasonToExpectMisuse)

def authorityEndorsementClaimProhibited (claimsFavourableOpinionOnCoveredSubject : Prop) :
    Prop := claimsFavourableOpinionOnCoveredSubject

def registrationRepresentationAllowed (truthfullyRegistered specifiesCategory : Prop) :
    Prop := truthfullyRegistered ∧ specifiesCategory

def churningProhibited (dealerOrAdviser multipleClientTransactions solePurposeHigherPay : Prop) :
    Prop := dealerOrAdviser ∧ multipleClientTransactions ∧ solePurposeHigherPay

inductive OversightOffence where
  | violatesDecision | breachesUndertaking | missedDocumentOrInformationDeadline
  | investigationDefaultOrRefusal | attemptedObstruction | falseMaterialOrAccess

def oversightOffenceCommitted (proved : OversightOffence → Prop) : Prop :=
  ∃ ground, proved ground

def employmentOffence (registeredDealerOrAdviser employsNaturalPerson
    unregisteredRepresentative prescribedRemuneratedActivity : Prop) : Prop :=
  registeredDealerOrAdviser ∧ employsNaturalPerson ∧
    (unregisteredRepresentative ∨ prescribedRemuneratedActivity)

def unfairInfluenceOffence (influencesOrAttemptsToInfluenceDerivativeOrUnderlyingPriceOrValue
    unfairImproperOrFraudulentPractice : Prop) : Prop :=
  influencesOrAttemptsToInfluenceDerivativeOrUnderlyingPriceOrValue ∧
    unfairImproperOrFraudulentPractice

def marketConductOffence (engagesOrParticipates knowsOrOughtToKnow
    misleadingActivityOrArtificialPrice fraudOnPerson : Prop) : Prop :=
  engagesOrParticipates ∧ knowsOrOughtToKnow ∧ (misleadingActivityOrArtificialPrice ∨ fraudOnPerson)

def section151AttemptOffence (attemptToCommitSection151FirstParagraph : Prop) : Prop :=
  attemptToCommitSection151FirstParagraph

inductive MisrepresentationContext where
  | derivativeOfferingOrTrading | riskDocumentOrOtherSection70Information | statutoryRecord

def misrepresentationOffence (_ : MisrepresentationContext)
    (factLikelyInfluencesClientOrReasonableInvestor misleadingInformationOrOmission : Prop) :
    Prop := factLikelyInfluencesClientOrReasonableInvestor ∧ misleadingInformationOrOmission

def reimbursementClaimOffence (dealerAdviserOrRepresentative coveredDerivativesActivity
    claimsMarginOrPremiumReimbursementToClient : Prop) : Prop :=
  dealerAdviserOrRepresentative ∧ coveredDerivativesActivity ∧
    claimsMarginOrPremiumReimbursementToClient

def dealingInUnqualifiedOrUnauthorizedDerivativeOffence (dealerAdviserOrRepresentative
    offersTradesOrTransacts creatorOrMarketerQualified requiredDerivativeAuthorizationObtained :
    Prop) : Prop :=
  dealerAdviserOrRepresentative ∧ offersTradesOrTransacts ∧
    (¬ creatorOrMarketerQualified ∨ ¬ requiredDerivativeAuthorizationObtained)

def compensatedPublicInformationOffence (registeredDealerAdviserOrRepresentative
    publicInformationCouldInfluenceDerivativesUse advantageBeyondOrdinaryPay : Prop) : Prop :=
  ¬ registeredDealerAdviserOrRepresentative ∧ publicInformationCouldInfluenceDerivativesUse ∧
    advantageBeyondOrdinaryPay

def publicOfferingQualificationOffence (createsOrMarkets offeredToPublic qualificationBeforeOffer
    requiredAuthorizationBeforeOffer : Prop) : Prop :=
  createsOrMarkets ∧ offeredToPublic ∧ (¬ qualificationBeforeOffer ∨ ¬ requiredAuthorizationBeforeOffer)

inductive PortfolioConflict where
  | loanOrGuaranteeToRelatedEntity | purchaseDerivativeOnRelatedEntitySecurities
  | derivativesTransactionWithCoveredPerson | loanOrGuaranteeToCoveredPerson

def portfolioConflictOffence (conflict : PortfolioConflict)
    (managerKnowinglyParticipatesDuringMandate writtenInformedClientAuthorization : Prop) :
    Prop :=
  managerKnowinglyParticipatesDuringMandate ∧
    match conflict with
    | .loanOrGuaranteeToRelatedEntity | .purchaseDerivativeOnRelatedEntitySecurities =>
        ¬ writtenInformedClientAuthorization
    | .derivativesTransactionWithCoveredPerson | .loanOrGuaranteeToCoveredPerson => True

def corporateAssociate (qualifyingClass : Prop) (ownershipNumerator classTotal : Nat) :
    Prop := qualifyingClass ∧ 0 < classTotal ∧ classTotal < 10 * ownershipNumerator

def powersObstructionOffence (hindersAuthorityOrAuthorizedPerson
    exercisesSection115Or116Power : Prop) : Prop :=
  hindersAuthorityOrAuthorizedPerson ∧ exercisesSection115Or116Power

structure FineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq

def generalFine (naturalPerson : Bool) (profit : Nat) : FineRange :=
  ⟨max (if naturalPerson then 2000 else 3000) (2 * profit),
    max (if naturalPerson then 150000 else 200000) (4 * profit)⟩

def regulationContraventionOffence (contravenesRegulationMadeUnderAct : Prop) : Prop :=
  contravenesRegulationMadeUnderAct

def enhancedFine (profit invested : Nat) : FineRange :=
  ⟨max 5000 (max (2 * profit) (2 * invested)), max 5000000 (max (4 * profit) (4 * invested))⟩

def directingParticipationLiability (principalOfficerDirectorOrEmployee
    authorizesOrPermitsOffence : Prop) : Prop :=
  principalOfficerDirectorOrEmployee ∧ authorizesOrPermitsOffence

def conspiracyOffence (conspiresToCommitOffenceUnderAct : Prop) : Prop :=
  conspiresToCommitOffenceUnderAct

def participationOffence (offenceCommitted aidsByActOrOmission inducesByEncouragementAdviceOrOrder :
    Prop) : Prop :=
  offenceCommitted ∧ (aidsByActOrOmission ∨ inducesByEncouragementAdviceOrOrder)

inductive ImprisonmentGround where
  | section82Transaction | section145_1 | section150 | section151FirstParagraph
  | section152OfferingOrClientInformation | section163 | section164 | section165

inductive PrisonMaximum where
  | fiveYearsLessOneDay

def imprisonmentMaximum (_ : ImprisonmentGround) : PrisonMaximum := .fiveYearsLessOneDay

def continuingOffenceCount (days : Nat) : Option Nat :=
  if 1 < days then some days else none

def authorityMayProsecute (offenceUnderAct : Prop) : Prop := offenceUnderAct

def courtFineBelongsToAuthority (courtImposedFine authorityConductsProsecution : Prop) :
    Prop := courtImposedFine ∧ authorityConductsProsecution

/-- Section 169. Explicit bare section numbers and the express decimal reference. -/
def specialPrescriptionListedSection (principal : Nat) (decimal : Option Nat) : Bool :=
  match decimal with
  | some 1 => principal == 145
  | some _ => false
  | none => [54, 56, 78, 80, 82, 84, 144].contains principal ||
      decide ((61 ≤ principal ∧ principal ≤ 65) ∨ (67 ≤ principal ∧ principal ≤ 74) ∨
        (146 ≤ principal ∧ principal ≤ 158))

def specialPrescriptionAllowsProceeding (listedOffence fiveYearsFromOpeningNotExpired :
    Prop) : Prop := listedOffence ∧ fiveYearsFromOpeningNotExpired

def recordOpeningCertificateConclusive (authoritySecretaryCertifiesDate contraryEvidence :
    Prop) : Prop := authoritySecretaryCertifiesDate ∧ ¬ contraryEvidence

def investigationCostsRecoverable (guiltyUnderActOrOtherDerivativesLegislation tariffCompliant
    statementPrepared presentedToCourtOfQuebec : Prop) (noticeDays : Nat) : Prop :=
  guiltyUnderActOrOtherDerivativesLegislation ∧ tariffCompliant ∧ statementPrepared ∧
    presentedToCourtOfQuebec ∧ 5 ≤ noticeDays

def costTaxationAppealAllowed (courtOfAppealJudgeGrantsLeave : Prop) : Prop :=
  courtOfAppealJudgeGrantsLeave

def foreignWarrantEndorsementPermitted (quebecCourtJudge satisfactorySignatureProof
    issuedByOtherCanadianProvinceOrTerritoryJudge chargeUnderThatDerivativesLaw : Prop) :
    Prop :=
  quebecCourtJudge ∧ satisfactorySignatureProof ∧ issuedByOtherCanadianProvinceOrTerritoryJudge ∧
    chargeUnderThatDerivativesLaw

def delegatedDecisionPowerPermitted (subjectToTitleSevenRequirements
    superintendentOrOtherDirectlyReportingOfficer : Prop) : Prop :=
  subjectToTitleSevenRequirements ∧ superintendentOrOtherDirectlyReportingOfficer

inductive Section34_1Actor where
  | authority | officer | staffMember | appointedAgent | delegate

def section34_1Applies : Section34_1Actor → Prop → Prop
  | .delegate, actsInAuthorityFunctionOrPower => actsInAuthorityFunctionOrPower
  | _, _ => True

inductive RegulationApprovalRoute where
  | section174Government | section175Minister

def regulationValidAuthority (route : RegulationApprovalRoute)
    (governmentApproved ministerApproved governmentActsAfterAMFDefault
     ministerActsAfterAMFDefault : Prop) : Prop :=
  match route with
  | .section174Government => governmentApproved ∨ governmentActsAfterAMFDefault
  | .section175Minister => ministerApproved ∨ ministerActsAfterAMFDefault

def section174PublicationCompliant (draftPublishedInBulletin regulationPublishedInBulletin : Prop) : Prop :=
  draftPublishedInBulletin ∧ regulationPublishedInBulletin

def section175DraftReady (bulletinPublished statutoryNotice thirtyDaysElapsed : Prop) :
    Prop := bulletinPublished ∧ statutoryNotice ∧ thirtyDaysElapsed

def section175Commencement (gazettePublication : Nat) (laterSpecifiedDate : Option Nat) : Nat :=
  max gazettePublication (laterSpecifiedDate.getD gazettePublication)

inductive GovernmentRegulationSubject where
  | derivativeTypesOrEquivalenceCriteria | section56RemuneratedActivities

def governmentNonapplicationExtends (regulationDoesNotApplyToGovernment listedPublicBody
    caisseOrSubsidiary : Prop) : Prop :=
  regulationDoesNotApplyToGovernment ∧ listedPublicBody ∧ ¬ caisseOrSubsidiary

end QuebecLaw.Derivatives.OffencesAndRegulation
