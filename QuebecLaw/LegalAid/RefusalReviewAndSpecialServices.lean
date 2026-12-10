namespace QuebecLaw.LegalAid.RefusalReviewAndSpecialServices


/-- Section 70. Five conduct grounds subject to sufficient cause, plus avoidance through inadequate-consideration asset disposal. -/
def refusalOrWithdrawalAvailable
    (sufficientCause failureToSupply willfulMisstatementReasonablyBelieved failureUnder68 neglectOfRights failureToCooperate inadequateDispositionToQualifyOrAvoidContribution : Prop) : Prop :=
  ((failureToSupply ∨ willfulMisstatementReasonablyBelieved ∨ failureUnder68 ∨ neglectOfRights ∨ failureToCooperate) ∧ ¬ sufficientCause) ∨ inadequateDispositionToQualifyOrAvoidContribution

/-- Section 71. Aid may continue for services covered by issued certificate despite loss of financial eligibility. -/
def certificateAidMayContinue
    (ceasedFinanciallyEligible serviceCoveredByIssuedCertificate : Prop) : Prop :=
  ceasedFinanciallyEligible ∧ serviceCoveredByIssuedCertificate

/-- Section 73. Written reasons for adverse aid decision and review notice for refusal or withdrawal. -/
def adverseAidNoticeSatisfied
    (written reasons refusalOrWithdrawal reviewRightAndDeadlineStated : Prop) : Prop :=
  written ∧ reasons ∧ (refusalOrWithdrawal → reviewRightAndDeadlineStated)

/-- Section 73.1. Repay costs on demand in regulated cases and to prescribed extent. -/
def aidCostRepaymentDue
    (casePrescribed extentPrescribed demandMade : Prop) : Prop :=
  casePrescribed ∧ extentPrescribed ∧ demandMade

/-- Section 73.2. Three years from due date ordinarily or from discovery for bad faith, limited to ten years from original due date. -/
def recoveryPrescribed
    (badFaith withinThreeYearsFromDue withinThreeYearsFromDiscovery withinTenYearsFromOriginalDue : Prop) : Prop :=
  (badFaith ∧ (¬ withinThreeYearsFromDiscovery ∨ ¬ withinTenYearsFromOriginalDue)) ∨ (¬ badFaith ∧ ¬ withinThreeYearsFromDue)

/-- Section 73.3. Demand states amount, reasons and review right, and interrupts prescription. -/
def demandNoticeSatisfied
    (amountStated reasonsStated reviewRightStated sentToDebtor : Prop) : Prop :=
  amountStated ∧ reasonsStated ∧ reviewRightStated ∧ sentToDebtor

/-- Section 73.4. Failure under agreed instalments makes debt payable in full. -/
def debtAccelerated
    (instalmentAgreement debtorFailedToComply : Prop) : Prop :=
  instalmentAgreement ∧ debtorFailedToComply

/-- Section 73.5. Certificate after nonpayment and review deadline or confirming decision. -/
def repaymentCertificateAvailable
    (notFullyRepaid authorizedIssuer noReviewAndReviewWindowExpired reviewDecisionConfirmsAtLeastInPart : Prop) : Prop :=
  notFullyRepaid ∧ authorizedIssuer ∧ (noReviewAndReviewWindowExpired ∨ reviewDecisionConfirmsAtLeastInPart)

/-- Section 73.6. Interest according to cases, terms and rate in regulation. -/
def regulatedInterestDue
    (prescribedCase termsSatisfied rateFixedByRegulation : Prop) : Prop :=
  prescribedCase ∧ termsSatisfied ∧ rateFixedByRegulation

/-- Section 74. Thirty-day committee review for refusal, withdrawal, repayment or contribution dispute. -/
def reviewApplicationTimely
    (refusedOrWithdrawn repaymentRequired contributionContested : Prop) (daysSinceDecision : Nat) : Prop :=
  (refusedOrWithdrawn ∨ repaymentRequired ∨ contributionContested) ∧ daysSinceDecision ≤ 30

/-- A section 70(a) review is decided by a single advocate.
    Other reviews use a three-member panel with at least one advocate. -/
def reviewPanelComposition (section70AReview : Bool) (members advocates : Nat) : Prop :=
  if section70AReview then members = 1 ∧ advocates = 1
  else members = 3 ∧ 1 ≤ advocates ∧ advocates ≤ members

/-- Section 75. Interested party contests financial eligibility before director general and may seek review within fifteen days. -/
def eligibilityContestReviewTimely
    (interestedParty contestedFinancialEligibilityBeforeDirectorGeneral : Prop) (daysSinceDecision : Nat) : Prop :=
  interestedParty ∧ contestedFinancialEligibilityBeforeDirectorGeneral ∧ daysSinceDecision ≤ 15

/-- Section 76. Writing, summary grounds and copy to retained professional if needed. -/
def applicationFormSatisfied
    (writing briefGrounds copyNeeded copySentToProfessional : Prop) : Prop :=
  writing ∧ briefGrounds ∧ (copyNeeded → copySentToProfessional)

/-- Section 77. Give applicant or recipient and applicable contestant opportunity to present observations. -/
def observationsOpportunitySatisfied
    (applicantOrRecipientInvited contestantExists contestantInvited : Prop) : Prop :=
  applicantOrRecipientInvited ∧ (contestantExists → contestantInvited)

/-- Section 78. Reasoned decision sent promptly to concerned persons and centre. -/
def reviewDecisionCommunicationSatisfied
    (reasoned sentWithoutDelayToConcernedPersons sentWithoutDelayToCentre : Prop) : Prop :=
  reasoned ∧ sentWithoutDelayToConcernedPersons ∧ sentWithoutDelayToCentre

/-- Section 79. Section 78 decision is final without appeal. -/
def reviewDecisionFinal
    (decisionUnder78 : Prop) : Prop :=
  decisionUnder78

/-- Section 80. Enabling power to prescribe family composition for aid eligibility. -/
def financialDefinitionRegulationAvailable
    (determinesFamilyCompositionForAid contextDoesNotDisplaceAuthority : Prop) : Prop :=
  determinesFamilyCompositionForAid ∧ contextDoesNotDisplaceAuthority

/-- Section 83.0.1. Free consultation up to four hours, irrespective of finances, and discretionary extra hours. -/
def violenceConsultationHoursCovered
    (victimOfSexualOrDomesticViolence legalIssueConnected : Prop) (hours extraHoursGranted : Nat) : Prop :=
  victimOfSexualOrDomesticViolence ∧ legalIssueConnected ∧ hours ≤ 4 + extraHoursGranted

/-- Section 83.1. Commission provides services after qualifying fair-trial or Criminal Code counsel order. -/
def courtOrderedCounselServiceRequired
    (criminalOrPenalAccused fairTrialRightRecognizedByCourt criminalCodeCounselDesignationOrder : Prop) : Prop :=
  (criminalOrPenalAccused ∧ fairTrialRightRecognizedByCourt) ∨ criminalCodeCounselDesignationOrder

/-- Section 83.1.1. Services for examination or cross-examination upon named court order. -/
def examinationCounselServiceRequired
    (unrepresentedParty article278Appointment youthProtection85Point4Point1ExaminationOrder : Prop) : Prop :=
  unrepresentedParty ∧ (article278Appointment ∨ youthProtection85Point4Point1ExaminationOrder)

/-- Section 83.2. Section 3.2 principles apply regardless of financial eligibility. -/
def specialServicesPrinciplesApply
    (servicesUnderDivision : Prop) : Prop :=
  servicesUnderDivision

/-- Section 83.3. Commission and centres coordinate coherent application. -/
def coherentAdministrationDutySatisfied
    (commissionMeasures collabWithRegionalCentres : Prop) : Prop :=
  commissionMeasures ∧ collabWithRegionalCentres

/-- Section 83.4. Director general notifies Commission without delay when informed. -/
def commissionNotificationRequired
    (directorKnowsFactsUnder61Point1Or83Point1 : Prop) : Prop :=
  directorKnowsFactsUnder61Point1Or83Point1

/-- Section 83.5. Place served by centre determines director general responsible. -/
def responsibleRegionalDirector
    (centreServesProceedingOrTrialPlace : Prop) : Prop :=
  centreServesProceedingOrTrialPlace

/-- Section 83.6. Chosen private counsel route subject to prescribed fee and Criminal Code exception. -/
def chosenPrivateCounselMustBeEntrusted
    (eligibleUnder61Point1Or83Point1 chosenNonCentreAdvocate acceptsRegulatedFee orderUnder486Point3 : Prop) : Prop :=
  eligibleUnder61Point1Or83Point1 ∧ chosenNonCentreAdvocate ∧ acceptsRegulatedFee ∧ ¬ orderUnder486Point3

/-- Section 83.7. Director calls on Commission when choice and regional employee routes unavailable. -/
def commissionProcurementRequired
    (coveredPerson noChosenOrWillingCounsel centreCounselUnavailable : Prop) : Prop :=
  coveredPerson ∧ noChosenOrWillingCounsel ∧ centreCounselUnavailable

/-- Section 83.8. Alternate where possible between specified private counsel and other listed categories for section 486.3 orders. -/
def alternationSatisfied
    (orderUnder486Point3 possible priorWasPrivate currentIsPrivate : Prop) : Prop :=
  (orderUnder486Point3 ∧ possible) → ((priorWasPrivate ∧ ¬ currentIsPrivate) ∨ (¬ priorWasPrivate ∧ currentIsPrivate))

/-- Section 83.9. Advocate personally performs essential work subject to regulation. -/
def essentialServicesPersonalPerformance
    (essentialWork personallyPerformed regulatoryException : Prop) : Prop :=
  essentialWork → (personallyPerformed ∨ regulatoryException)

end QuebecLaw.LegalAid.RefusalReviewAndSpecialServices
