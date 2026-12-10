namespace QuebecLaw.FinancialDistribution.LegacyCertificatesAndFundTransition

inductive LegacyCertificateRoute where
  | marketIntermediaryCertificate | insuranceOfPersonsIntermediary | restrictedBrokerRepresentative

inductive CertificateEffect where
  | correspondingCertificate | individualAndGroupInsurance | correspondingWithPriorConditions
  deriving DecidableEq

def certificateEffect : LegacyCertificateRoute → CertificateEffect
  | .marketIntermediaryCertificate => .correspondingCertificate
  | .insuranceOfPersonsIntermediary => .individualAndGroupInsurance
  | .restrictedBrokerRepresentative => .correspondingWithPriorConditions

def legacyCertificateEntitlement (naturalPerson heldQualifyingStatusOnJuly18_1999 : Prop) :
    Prop := naturalPerson ∧ heldQualifyingStatusOnJuly18_1999

def groupInsuranceQualificationRuleApplies (date : Nat) : Prop := 20020719 ≤ date

def groupInsuranceQualificationsCompliant (prescribedSkills schooling experience : Prop) :
    Prop := prescribedSkills ∧ schooling ∧ experience

def legacySuspensionContinues (section534Person suspendedOnJuly18_1999 : Prop) : Prop :=
  section534Person ∧ suspendedOnJuly18_1999

def firstCertificateFeeOffsetRequired (firstCertificateForSection534NaturalPerson
    earlierFeesCoverPeriodAfterCertificateEffect : Prop) : Prop :=
  firstCertificateForSection534NaturalPerson ∧ earlierFeesCoverPeriodAfterCertificateEffect

def damageAgentCertificateEntitlement (legacySection4Paragraph1NaturalPerson
    actedAsDamageAgentOnJuly18_1999 : Prop) : Prop :=
  legacySection4Paragraph1NaturalPerson ∧ actedAsDamageAgentOnJuly18_1999

def brokerAdjusterProofMayBeSubmitted (damageBrokerAdjustedOnJuly18_1999
    firstCertificateApplication proofOfAuthorityOnThatDate : Prop) : Prop :=
  damageBrokerAdjustedOnJuly18_1999 ∧ firstCertificateApplication ∧ proofOfAuthorityOnThatDate

def brokerAdjusterScope (certificateGrantedUnder539 policiesEffectedByAttachedFirm : Prop) :
    Prop := certificateGrantedUnder539 ∧ policiesEffectedByAttachedFirm

inductive AdjusterCredential where
  | administrationDegreeInsuranceMajor | insuranceAdministrationTechniquesDiploma
  | damageInsuranceCollegeAttestation | insuranceInstituteAssociateExams

def qualifiedAdjusterEmployeeEntitled (insurerEmployeeAdjustingAsPrincipalActivityOnJuly18_1999 :
    Prop) (holds : AdjusterCredential → Prop) : Prop :=
  insurerEmployeeAdjustingAsPrincipalActivityOnJuly18_1999 ∧ ∃ credential, holds credential

def experiencedAdjusterEntitled (insurerEmployeeHasNoSpecifiedCredential
    employerCertifiesOneYearByJuly18_1999 : Prop) : Prop :=
  insurerEmployeeHasNoSpecifiedCredential ∧ employerCertifiesOneYearByJuly18_1999

def adjusterExamRequired (insurerEmployeeWithoutSpecifiedCredential
    lessThanOneYearAdjusting : Prop) : Prop :=
  insurerEmployeeWithoutSpecifiedCredential ∧ lessThanOneYearAdjusting

def financialPlannerTitleCertificateEntitlement (heldInstituteDiplomaOnJuly18_1999 : Prop) :
    Prop := heldInstituteDiplomaOnJuly18_1999

def constitutionFeeExemption (heldMarketIntermediaryCertificateOnJune20_1998
    establishesLegalPersonToActAsFirmWithinTwoYears : Prop) : Prop :=
  heldMarketIntermediaryCertificateOnJune20_1998 ∧ establishesLegalPersonToActAsFirmWithinTwoYears

def independentPracticeGrandfathering (section128Representative
    heldPriorCertificateOnJuly18_1999 : Prop) : Prop :=
  section128Representative ∧ heldPriorCertificateOnJuly18_1999

def legacyAgentIndependentRegistrationAvailable (heldPermittedAgentCertificateOnJune20_1998
    withinTwoYearsFromJuly19_1999 : Prop) : Prop :=
  heldPermittedAgentCertificateOnJune20_1998 ∧ withinTwoYearsFromJuly19_1999

def associatedInsurerRegistrationException (distributesThroughSection545IndependentRepresentative :
    Prop) : Prop := distributesThroughSection545IndependentRepresentative

def legacyAgentReregistrationBar (registeredUnder545 registrationCancelledOrWithdrawn :
    Prop) : Prop := registeredUnder545 ∧ registrationCancelledOrWithdrawn

def declaredEmployeeMayContinueActivity (formerDamageIntermediaryEmployee
    properlyDeclaredByJune12_1998 previouslyPermittedActivity : Prop) : Prop :=
  formerDamageIntermediaryEmployee ∧ properlyDeclaredByJune12_1998 ∧ previouslyPermittedActivity

def existingFranchiseMayContinue (agreementInForceOnJune20_1998 subjectToSection97 : Prop) :
    Prop := agreementInForceOnJune20_1998 ∧ subjectToSection97

def firmRegistrationFeeOffsetRequired (firmPaidCoveredFeesByJuly18_1999
    earlierFeesCoverPeriodAfterRegistrationEffect : Prop) : Prop :=
  firmPaidCoveredFeesByJuly18_1999 ∧ earlierFeesCoverPeriodAfterRegistrationEffect

def bureauReimbursementRequired (feeReductionUnder537Or550 : Prop) : Prop :=
  feeReductionUnder537Or550

def inspectorReimbursementDrawnFromConsolidatedFund (requiredForInspectorReimbursement :
    Prop) : Prop := requiredForInspectorReimbursement

inductive EarlyInstrument where
  | representativeCertificate | restrictedCertificate | firmRegistration
  | independentRepresentativeRegistration | independentPartnershipRegistration

def bureauMayIssueEarly (_ : EarlyInstrument) (issueDate : Nat) : Prop := issueDate < 19991001

def earlyInstrumentEffectiveDate : Nat := 19991001

inductive LegacyTitle where
  | charteredInsuranceBroker | associateInsuranceBroker | charteredLifeUnderwriter
  | registeredLifeUnderwriter

def legacyTitleMayContinue (title : LegacyTitle) (authorizedForTitleOnSeptember30_1999
    currentDamageBrokerAuthorization currentInsuranceOfPersonsAuthorization : Prop) : Prop :=
  authorizedForTitleOnSeptember30_1999 ∧
    match title with
    | .charteredInsuranceBroker | .associateInsuranceBroker => currentDamageBrokerAuthorization
    | _ => currentInsuranceOfPersonsAuthorization

inductive FormerBody where
  | personsAssociation | damageAssociation | personsCouncil | damageCouncil
  | personsIndemnityFund | damageIndemnityFund | plannersIndemnityFund

inductive SuccessorBody where
  | financialSecurityChamber | damageInsuranceChamber | bureau | financialServicesIndemnityFund
  deriving DecidableEq

def statutorySuccessor : FormerBody → SuccessorBody
  | .personsAssociation => .financialSecurityChamber
  | .damageAssociation => .damageInsuranceChamber
  | .personsCouncil | .damageCouncil => .bureau
  | _ => .financialServicesIndemnityFund

def formerBodyDissolved (_ : FormerBody) : Prop := True

def recordsTransferToBureau (coveredInspectorOrCommissionRecords section562Allows : Prop) :
    Prop := coveredInspectorOrCommissionRecords ∧ section562Allows

def historicalClaimWindow (actDate : Nat) : Prop :=
  19910901 ≤ actDate ∧ actDate ≤ 19990930

def segregatedFundUsePermitted (actDate : Nat)
    (claimForSection175Act operatingAmounts : Prop) : Prop :=
  (historicalClaimWindow actDate ∧ claimForSection175Act) ∨ operatingAmounts

def historicalClaimAdmissibilityProcedureApplies (actDate : Nat) : Prop :=
  historicalClaimWindow actDate

def applicableHistoricClaimLawVersion : Nat := 19990930

inductive ContributionSector where
  | insuranceOfPersons | damageAgent | damageBroker | claimsAdjuster

def specialContributionRequired (sector : ContributionSector)
    (personsFundInsufficient damageFundInsufficient : Prop) : Prop :=
  match sector with
  | .insuranceOfPersons => personsFundInsufficient
  | _ => damageFundInsufficient

def specialContributionPaymentTimely (daysAfterAssessmentNoticeMailed : Nat) : Prop :=
  daysAfterAssessmentNoticeMailed ≤ 30

def governmentMayAuthorizeFundIntegration (date : Nat) : Prop := 20041001 ≤ date

end QuebecLaw.FinancialDistribution.LegacyCertificatesAndFundTransition
