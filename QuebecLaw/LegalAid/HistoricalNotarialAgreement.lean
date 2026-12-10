namespace QuebecLaw.LegalAid.HistoricalNotarialAgreement

/-- Regulation section 1. Ratification of the agreement replacing the 1977 agreement. -/
def ratificationApplies (verifiedHistoricalVersion agreementOfOctober11_2003 : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (agreementOfOctober11_2003)

/-- Agreement clause 1. Purpose of agreement. -/
def agreementPurposeCovers (verifiedHistoricalVersion practiceConditions disputeProcedure professionalFees : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (practiceConditions ∨ disputeProcedure ∨ professionalFees)

/-- Agreement clause 2. Scope of agreement. -/
def agreementGovernsMandate (verifiedHistoricalVersion notaryAgreedToLegalAidService recipientUnderAct employedByLegalAidCentre : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (notaryAgreedToLegalAidService ∧ recipientUnderAct ∧ ¬ employedByLegalAidCentre)

/-- Agreement clause 3. Consulting private notary before applying. -/
def privateConsultationMayPrecedeApplication (verifiedHistoricalVersion financiallyEligible privatePracticeNotary beforeSection62Application : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (financiallyEligible ∧ privatePracticeNotary ∧ beforeSection62Application)

/-- Agreement clause 4. Verbal conditional-certificate application by notary. -/
def notaryApplicationComplies (verifiedHistoricalVersion conditionalCertificateMayBeIssued submittedOnBehalf verbalApplication : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (conditionalCertificateMayBeIssued ∧ submittedOnBehalf ∧ verbalApplication)

/-- Agreement clause 5. Equitable distribution of unassigned mandates. -/
def mandateDistributionComplies (verifiedHistoricalVersion requestsRegisteredNotary noNotaryChosen equitableUnderActCriteria : Prop) : Prop :=
  verifiedHistoricalVersion ∧ ((requestsRegisteredNotary ∧ noNotaryChosen) → equitableUnderActCriteria)

/-- Agreement clause 6. Replacement notice to notary of record. -/
def replacementNoticeComplies (verifiedHistoricalVersion section81Replacement writtenNoticeToNotaryOfRecord recipientRequestNotified replacementNameGiven : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (section81Replacement → writtenNoticeToNotaryOfRecord ∧ recipientRequestNotified ∧ replacementNameGiven)

/-- Agreement clause 7. Continuing mandate after eligibility. -/
def continuingMandateDutiesComply (verifiedHistoricalVersion existingClientBecomesEligibleForService retainedSubjectToAct issuingBodyInformedNotary soughtConsentOnApplicableTerms : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (existingClientBecomesEligibleForService → retainedSubjectToAct ∧ issuingBodyInformedNotary ∧ soughtConsentOnApplicableTerms)

/-- Agreement clause 8. Plan respects professional freedom. -/
def legalAidPlanRespectsFreedom (verifiedHistoricalVersion professionalAutonomyRecognized personalPrivilegedRelationshipPreserved : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (professionalAutonomyRecognized ∧ personalPrivilegedRelationshipPreserved)

/-- Agreement clause 9. Professional autonomy and terms of mandate. -/
def notaryMandateDutiesComply (verifiedHistoricalVersion maintainsAutonomy determinesServices seekingRecipientBestInterests compliesWithMandate : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (maintainsAutonomy ∧ determinesServices ∧ seekingRecipientBestInterests ∧ compliesWithMandate)

/-- Agreement clause 10. No intervention in performance. -/
def legalAidOversightComplies (verifiedHistoricalVersion interferesWithPerformance : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (¬ interferesWithPerformance)

/-- Agreement clause 11. Notary’s right to refuse mandate. -/
def mandateRefusalAllowed (verifiedHistoricalVersion isLegalAidMandate : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (isLegalAidMandate)

/-- Agreement clause 12. Termination and written notice. -/
def mandateTerminationComplies (verifiedHistoricalVersion recognizedPracticeStandards writtenNoticeToBody writtenNoticeToRecipient : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (recognizedPracticeStandards ∧ writtenNoticeToBody ∧ writtenNoticeToRecipient)

/-- Agreement clause 13. Accounting, service reports and secrecy. -/
def mandateReportingComplies (verifiedHistoricalVersion accountGivenToRecipient reportToAssigningBody professionalSecrecyRespected : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (accountGivenToRecipient ∧ reportToAssigningBody ∧ professionalSecrecyRespected)

/-- Agreement clause 14. Tariff and supervised trainee services. -/
def tariffRemunerationApplies (verifiedHistoricalVersion qualifyingLegalService renderedByNotary authorizedSupervisedTraineeService : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (qualifyingLegalService ∧ (renderedByNotary ∨ authorizedSupervisedTraineeService))

/-- Agreement clause 15. Peremptory filing limit and payment deadline. -/
def statementTimingComplies (verifiedHistoricalVersion filedWithinThreeYearsAfterMandateEnd sentToProperPayor paid : Prop) (daysFromReceipt : Nat) : Prop :=
  verifiedHistoricalVersion ∧ (filedWithinThreeYearsAfterMandateEnd ∧ sentToProperPayor ∧ paid ∧ daysFromReceipt ≤ 30)

/-- Agreement clause 16. Thirty-day interest trigger. -/
def overdueInterestApplies (verifiedHistoricalVersion dueAndUnpaid conformingStatement properRecipientReceived : Prop) (elapsedDays : Nat) : Prop :=
  verifiedHistoricalVersion ∧ (dueAndUnpaid ∧ conformingStatement ∧ properRecipientReceived ∧ 30 ≤ elapsedDays)

/-- Agreement clause 17. Completeness of fees statement. -/
def statementComplete (verifiedHistoricalVersion servicesIdentified underApplicableScheduleOrMandate : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (servicesIdentified ∧ underApplicableScheduleOrMandate)


/-- Agreement clause 16. Applicable annual rate in basis points from the verified reset rate. -/
def annualInterestRateComplies (verifiedHistoricalVersion : Prop)
    (discountRateBasisPoints chargedRateBasisPoints : Int) : Prop :=
  verifiedHistoricalVersion ∧ chargedRateBasisPoints = discountRateBasisPoints + 150

end QuebecLaw.LegalAid.HistoricalNotarialAgreement
