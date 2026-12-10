namespace QuebecLaw.ResidentialGuarantee.Provisions148To176

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 124. Arbitrator determines applicable reasonable expert fees for a successful claimant outside membership disputes. -/
def successfulClaimantExpertFeeDeterminationRequired (c : Context) (membershipDispute claimantWonWhollyOrInPart relevantOpinion : Prop) : Prop :=
  c.applicableEditionVerified ∧ (¬ membershipDispute ∧ claimantWonWhollyOrInPart ∧ relevantOpinion)

/-- Section 125. Each interested party and manager bears own arbitration expenses. -/
def arbitrationExpenseBorneByIncurringParty (c : Context) (interestedPartyOrManager incurredOwnArbitrationExpense : Prop) : Prop :=
  c.applicableEditionVerified ∧ (interestedPartyOrManager ∧ incurredOwnArbitrationExpense)

/-- Section 126. Two-year file retention from filing, or until final court decision when challenged. -/
def arbitrationFileMustBeRetained (c : Context) (awardChallenged finalCourtDecisionRendered stillWithinTwoYearsOfFiling : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((awardChallenged ∧ ¬ finalCourtDecisionRendered) ∨ (¬ awardChallenged ∧ stillWithinTwoYearsOfFiling))

/-- Section 127. Eligible body must be devoted to dispute arbitration. -/
def bodyEligibleForArbitrationAuthorization (c : Context) (devotedToArbitratingDisputes : Prop) : Prop :=
  c.applicableEditionVerified ∧ (devotedToArbitratingDisputes)

/-- Section 128. Six additional qualifications for authorization by the Board. -/
def arbitrationBodyAuthorizationConditionsMet (c : Context) (buildingActRequirements updatedExpertiseList permanentTraining ethicsAndAccountProcedure regionalAccess acceleratedProcedure explanatoryDocument : Prop) : Prop :=
  c.applicableEditionVerified ∧ (buildingActRequirements ∧ updatedExpertiseList ∧ permanentTraining ∧ ethicsAndAccountProcedure ∧ regionalAccess ∧ acceleratedProcedure ∧ explanatoryDocument)

/-- Section 129. Transmission of manager's decision file and supporting party documents to arbitrator. -/
def arbitratorFileTransmissionComplies (c : Context) (managerDecisionFile sentPartySupportingDocuments transmittedToArbitrator : Prop) : Prop :=
  c.applicableEditionVerified ∧ (managerDecisionFile ∧ sentPartySupportingDocuments ∧ transmittedToArbitrator)

/-- Section 130. Support arbitrators' activities while preserving autonomy and independence. -/
def administrativeSupportComplies (c : Context) (supportProvided respectsAutonomy respectsIndependence : Prop) : Prop :=
  c.applicableEditionVerified ∧ (supportProvided ∧ respectsAutonomy ∧ respectsIndependence)

/-- Section 131. Publish the full award online within thirty days.
The elapsed time is measured from the independently verified start date. -/
def arbitrationAwardPublicationTimely (c : Context) (integralTextOnArbitrationBodyWebsite : Prop) (daysFromApplicableStart : Nat) : Prop :=
  c.applicableEditionVerified ∧ (integralTextOnArbitrationBodyWebsite ∧ daysFromApplicableStart ≤ 30)

/-- Section 132. Required guarantee text and six contract content categories. -/
def guaranteeContractContentComplies (c : Context) (prescribedGuaranteeText partyDetails contractDetails buildingDescription managerDetails contractorNumbersAndLicenceStatement compulsoryNature : Prop) : Prop :=
  c.applicableEditionVerified ∧ (prescribedGuaranteeText ∧ partyDetails ∧ contractDetails ∧ buildingDescription ∧ managerDetails ∧ contractorNumbersAndLicenceStatement ∧ compulsoryNature)

/-- Section 133. Contract must disclose approval, decision number and date. -/
def boardApprovalDisclosureComplies (c : Context) (indicatesApprovedContent decisionNumber decisionDate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (indicatesApprovedContent ∧ decisionNumber ∧ decisionDate)

/-- Section 134. Clear, legible typed or printed contract at least in duplicate. -/
def guaranteeContractFormatComplies (c : Context) (clear legible typedOrPrinted : Prop) (copies : Nat) : Prop :=
  c.applicableEditionVerified ∧ (clear ∧ legible ∧ typedOrPrinted ∧ 2 ≤ copies)

/-- Section 135. Contractor signs last pages after all stipulations. -/
def contractorSignaturePlacementComplies (c : Context) (contractorSignedOnLastPage afterAllStipulations allCopies : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contractorSignedOnLastPage ∧ afterAllStipulations ∧ allCopies)

/-- Section 136. Contractor's signature binds manager. -/
def contractorSignatureBindsManager (c : Context) (contractorSignedGuaranteeContract : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contractorSignedGuaranteeContract)

/-- Section 137. Contractor supplies signed copies to beneficiary and manager. -/
def distributedSignedCopies (c : Context) (dulySigned copyToBeneficiary copySentToManager : Prop) : Prop :=
  c.applicableEditionVerified ∧ (dulySigned ∧ copyToBeneficiary ∧ copySentToManager)

/-- Section 138. Possession of signed guarantee copy is prerequisite to performance of beneficiary's contractual obligations. -/
def beneficiaryPerformanceMayBeRequired (c : Context) (holdsDulySignedGuaranteeCopy : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holdsDulySignedGuaranteeCopy)

/-- Section 139. Voids irreconcilable guarantee clause. -/
def incompatibleGuaranteeClauseVoid (c : Context) (irreconcilableWithRegulation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (irreconcilableWithRegulation)

/-- Section 140. No waiver of beneficiary's regulatory rights by special agreement. -/
def specialAgreementWaiverProhibited (c : Context) (rightGrantedByRegulation waiverBySpecialAgreement : Prop) : Prop :=
  c.applicableEditionVerified ∧ (rightGrantedByRegulation ∧ waiverBySpecialAgreement)

/-- Section 140.1. Archived per-certificate payment and earmarked subsidy in cents, due on last day of quarter. -/
def quarterlyCertificateFeesComply (c : Context) (paidLastDayOfQuarter : Prop) (certificateCount totalCents subsidyCents : Nat) : Prop :=
  c.applicableEditionVerified ∧ (paidLastDayOfQuarter ∧ totalCents = 6168 * certificateCount ∧ subsidyCents = 2467 * certificateCount)

/-- Section 140.2. Board may order reimbursement of compliance intervention costs. -/
def interventionCostReimbursementMayBeOrdered (c : Context) (costRelatedToBoardIntervention interventionToStopNoncompliance : Prop) : Prop :=
  c.applicableEditionVerified ∧ (costRelatedToBoardIntervention ∧ interventionToStopNoncompliance)

/-- Section 140.3. Discretionary cap and notice and justification gates for the listed breaches and arbitral award non-execution. -/
def section140_3PenaltyWithinAuthority (c : Context) (statutoryNoncomplianceTriggerSatisfied priorNotice noJustificationEstablished : Prop) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (statutoryNoncomplianceTriggerSatisfied ∧ priorNotice ∧ noJustificationEstablished ∧ dollars ≤ 25000)

/-- Section 140.4. Cap and prerequisites for breaches of sections 64, 64.1, 70, 74.3 or 77.1. -/
def section140_4PenaltyWithinAuthority (c : Context) (violatedOneOfEnumeratedSections priorNotice noJustificationEstablished : Prop) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (violatedOneOfEnumeratedSections ∧ priorNotice ∧ noJustificationEstablished ∧ dollars ≤ 25000)

/-- Section 140.5. Cap and prerequisites for intervention following failure to follow Board management policy. -/
def section140_5PenaltyWithinAuthority (c : Context) (interventionRequiredFromManagementPolicyBreach priorNotice noJustificationEstablished : Prop) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (interventionRequiredFromManagementPolicyBreach ∧ priorNotice ∧ noJustificationEstablished ∧ dollars ≤ 25000)

/-- Section 140.6. Penalty twice arbitrator amount after specified breach and prior notice with no justification. -/
def section140_6PenaltyMatchesAward (c : Context) (violatedSection22Or38 priorNotice noJustificationEstablished : Prop) (arbitratorAmount penaltyAmount : Nat) : Prop :=
  c.applicableEditionVerified ∧ (violatedSection22Or38 ∧ priorNotice ∧ noJustificationEstablished ∧ penaltyAmount = 2 * arbitratorAmount)

/-- Section 140.7. Board considers frequency and seriousness of manager's failure. -/
def penaltyAssessmentFactorsConsidered (c : Context) (consideredFrequency consideredSeriousness : Prop) : Prop :=
  c.applicableEditionVerified ∧ (consideredFrequency ∧ consideredSeriousness)

/-- Section 140.8. Payment destination for financial penalties. -/
def penaltyPaidIntoGuaranteeFund (c : Context) (paidIntoGuaranteeFund : Prop) : Prop :=
  c.applicableEditionVerified ∧ (paidIntoGuaranteeFund)

end QuebecLaw.ResidentialGuarantee.Provisions148To176
