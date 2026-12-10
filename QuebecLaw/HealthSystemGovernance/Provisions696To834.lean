namespace QuebecLaw.HealthSystemGovernance.Provisions696To834

/-- The applicable edition and transition rules must be independently verified. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- G-1.021, s. 667.23. Models the authorization-holder trigger for application of incorporated sections with necessary modifications. -/
def incorporatedSupervisedConsumptionRules (law : Applicability)
    (holdsCoveredAuthorization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (holdsCoveredAuthorization)

/-- G-1.021, s. 667.24. Models the ministerial authorization gate for offering supervised consumption services outside a Santé Québec facility. -/
def outsideFacilityAuthorizationGate (law : Applicability)
    (outsideSanteQuebecFacility holdsMinisterAuthorization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideSanteQuebecFacility → holdsMinisterAuthorization)

/-- G-1.021, s. 668. Models the default ban and exception gate. -/
def externalStaffingRestriction (law : Applicability)
    (usesAgencyOrIndependentLabour exceptionApplies : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (usesAgencyOrIndependentLabour → exceptionApplies)

/-- G-1.021, s. 669. Models the exceptional circumstances gate on ministerial relief. -/
def exceptionalStaffingRelief (law : Applicability)
    (exceptionalCircumstances : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (exceptionalCircumstances)

/-- G-1.021, s. 670. Models exception gate for covered remote services. -/
def privateFacilityRemoteInsuredServiceGate (law : Applicability)
    (remotelyProvidesInsuredServiceFromPrivateFacility regulatedCaseAndConditions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (remotelyProvidesInsuredServiceFromPrivateFacility → regulatedCaseAndConditions)

/-- G-1.021, s. 671. Models one statutory subject of complaint to Santé Québec. -/
def complaintSubjectScope (law : Applicability)
    (healthOrSocialServiceWithinPublicInstitutionJurisdiction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (healthOrSocialServiceWithinPublicInstitutionJurisdiction)

/-- G-1.021, s. 672. Models the two formats for complaints received by the commissioner. -/
def commissionerReceivesComplaint (law : Applicability)
    (filedVerbally filedInWriting : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (filedVerbally ∨ filedInWriting)

/-- G-1.021, s. 673. Models the exception gate to handling a complaint under §698. -/
def ownInitiativeHandlingOfComplaint (law : Applicability)
    (complaintFallsWithinStatutoryException : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ complaintFallsWithinStatutoryException)

/-- G-1.021, s. 674. Models alternative grounds for summary dismissal as assessed by commissioner. -/
def commissionerSummaryDismissal (law : Applicability)
    (frivolous vexatious badFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (frivolous ∨ vexatious ∨ badFaith)

/-- G-1.021, s. 675. Models absence of dismissal as the trigger for notice to a covered institution, holder or provider. -/
def complaintNoticeToProvider (law : Applicability)
    (summarilyDismissed : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ summarilyDismissed)

/-- G-1.021, s. 676. Models the mandatory discipline-referral trigger. -/
def internalProfessionalComplaintReferral (law : Applicability)
    (personnelOrWorkerInInstitution concernsCoveredProfessionalActTowardsUser : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personnelOrWorkerInInstitution ∧ concernsCoveredProfessionalActTowardsUser)

/-- G-1.021, s. 677. Models the medical examiner referral gate. -/
def medicalExaminerReferral (law : Applicability)
    (excludedBy676 concernsCoveredProfessionalOrActs : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ excludedBy676 ∧ concernsCoveredProfessionalOrActs)

/-- G-1.021, s. 678. Models ordinary examination jurisdiction when neither special referral applies. -/
def commissionerExamination (law : Applicability)
    (referredForDiscipline referredToMedicalExaminer : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ referredForDiscipline ∧ ¬ referredToMedicalExaminer)

/-- G-1.021, s. 679. Models necessity as assessed by commissioner for information demand. -/
def complaintEvidenceRequest (law : Applicability)
    (deemedNecessaryForExamination : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedNecessaryForExamination)

/-- G-1.021, s. 680. Models sending conclusions to the complainant after examination. -/
def commissionerConclusionsCommunication (law : Applicability)
    (examinationCompleted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (examinationCompleted)

/-- G-1.021, s. 681. Models access to Ombudsman procedure for absence of timely conclusion. -/
def commissionerDelayOmbudsmanRoute (law : Applicability)
    (noConclusionSentWithin45Days complaintAccepted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (complaintAccepted ∧ noConclusionSentWithin45Days)

/-- G-1.021, s. 682. Models the content of communication after complaint examination. -/
def commissionerReportToProvider (law : Applicability)
    (conclusionsSent reasonsSent recommendationsIfAnySent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (conclusionsSent ∧ reasonsSent ∧ recommendationsIfAnySent)

/-- G-1.021, s. 683. Models the trigger for informing the commissioner of measures taken. -/
def recommendationFollowupInformation (law : Applicability)
    (measuresTakenOnSection682Recommendation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresTakenOnSection682Recommendation)

/-- G-1.021, s. 684. Models the potential-discipline trigger arising during an examination. -/
def disciplinaryPracticeDuringReview (law : Applicability)
    (learnedOfPotentialDisciplinaryConductDuringExamination : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (learnedOfPotentialDisciplinaryConductDuringExamination)

/-- G-1.021, s. 685. Models receipt of complaints referred under §677. -/
def medicalExaminerReceipt (law : Applicability)
    (complaintReferredUnder677 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (complaintReferredUnder677)

/-- G-1.021, s. 686. Models alternative grounds for summary dismissal as assessed by examiner. -/
def medicalExaminerSummaryDismissal (law : Applicability)
    (frivolous vexatious badFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (frivolous ∨ vexatious ∨ badFaith)

/-- G-1.021, s. 687. Models the medical examiner’s duty to examine absent summary dismissal. -/
def examinerMustExamine (law : Applicability)
    (summarilyDismissed : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ summarilyDismissed)

/-- G-1.021, s. 688. Models the basis for possible disciplinary referral. -/
def examinerDisciplineGroundGate (law : Applicability)
    (factsPotentiallyGroundDisciplinaryMeasure : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (factsPotentiallyGroundDisciplinaryMeasure)

/-- G-1.021, s. 689. Models when pre-conclusion participation applies. -/
def examinerObservationsGate (law : Applicability)
    (endedUnder688 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ endedUnder688)

/-- G-1.021, s. 690. Models the exception to examiner’s communication duty. -/
def medicalExaminerConclusionsGate (law : Applicability)
    (endedUnder688 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ endedUnder688)

/-- G-1.021, s. 691. Models delayed-conclusion review route with discipline exception. -/
def medicalExaminerDelayReview (law : Applicability)
    (noConclusionWithin45Days disciplineTerminationAndReferral : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noConclusionWithin45Days ∧ ¬ disciplineTerminationAndReferral)

/-- G-1.021, s. 692. Models ordinary 60-day period and possible extension. -/
def reviewApplicationTimeliness (law : Applicability)
    (daysAfterReference : Nat)
    (timeExtended : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterReference ≤ 60 ∨ timeExtended)

/-- G-1.021, s. 693. Models receipt trigger for acknowledging date of application. -/
def reviewAcknowledgment (law : Applicability)
    (chairReceivedApplicationUnder692 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (chairReceivedApplicationUnder692)

/-- G-1.021, s. 694. Models deadline for forwarding the covered conclusions after notification. -/
def examinerTransmissionDeadline (law : Applicability)
    (daysAfterNotification : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterNotification ≤ 5)

/-- G-1.021, s. 695. Models the admissibility gate for review by committee. -/
def reviewCommitteeJurisdiction (law : Applicability)
    (reviewApplicationAdmissible : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reviewApplicationAdmissible)

/-- G-1.021, s. 696. Models three participants’ opportunity to submit observations before conclusions. -/
def reviewOpportunityToRespond (law : Applicability)
    (allowsComplainant allowsProfessional allowsMedicalExaminer : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (allowsComplainant ∧ allowsProfessional ∧ allowsMedicalExaminer)

/-- G-1.021, s. 697. Models the deadline and content of review communication. -/
def reviewWrittenDecisionDeadline (law : Applicability)
    (daysAfterReceipt : Nat)
    (writtenConclusionsAndReasonsSent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterReceipt ≤ 60 ∧ writtenConclusionsAndReasonsSent)

/-- G-1.021, s. 698. Models the factual threshold for commissioner’s own-initiative intervention. -/
def ownInitiativeInterventionGround (law : Applicability)
    (factsGiveStatutoryBasis : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (factsGiveStatutoryBasis)

/-- G-1.021, s. 699. Models the reasonable grounds threshold for a covered referral situation. -/
def protectiveReferralGround (law : Applicability)
    (reasonableGroundsForCoveredSituation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableGroundsForCoveredSituation)

/-- G-1.021, s. 700. Models both public communication channels for covered conclusions and recommendations. -/
def publicDisseminationOfConclusions (law : Applicability)
    (websitePublication appropriateDissemination : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (websitePublication ∧ appropriateDissemination)

/-- G-1.021, s. 701. Models subject-matter and referral gates for an opinion. -/
def commissionerOpinion (law : Applicability)
    (matterWithinCommissionerJurisdiction submittedByCoveredRequester : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (matterWithinCommissionerJurisdiction ∧ submittedByCoveredRequester)

/-- G-1.021, s. 702. Models national appointment and at least one institution commissioner. -/
def commissionerAppointments (law : Applicability)
    (nationalAppointedByGovernment : Prop)
    (localCount : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nationalAppointedByGovernment ∧ 1 ≤ localCount)

/-- G-1.021, s. 703. Models Government assessment of national commissioner independence. -/
def nationalCommissionerIndependence (law : Applicability)
    (governmentFindsPersonIndependent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentFindsPersonIndependent)

/-- G-1.021, s. 704. Models the alternative disqualifications for the national commissioner. -/
def nationalCommissionerNonindependence (law : Applicability)
    (immediateFamilyInCoveredManagement suppliesCoveredEntityForValue : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (immediateFamilyInCoveredManagement ∨ suppliesCoveredEntityForValue)

/-- G-1.021, s. 705. Models gate for assigning an assistant to a commissioner. -/
def commissionerAssistantGate (law : Applicability)
    (appointedByBoard qualifiesUnderIndependenceRule : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedByBoard ∧ qualifiesUnderIndependenceRule)

/-- G-1.021, s. 706. Models the board’s continuing duty to preserve independence. -/
def boardPreservesCommissionerIndependence (law : Applicability)
    (measuresMaintainIndependenceContinuously : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresMaintainIndependenceContinuously)

/-- G-1.021, s. 707. Models national oversight over implementation of the complaints regime. -/
def nationalCommissionerImplementation (law : Applicability)
    (overseesApplicationOfComplaintsPart : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (overseesApplicationOfComplaintsPart)

/-- G-1.021, s. 708. Models the national commissioner’s procedure-setting duty. -/
def complaintProcedureEstablished (law : Applicability)
    (procedureEstablishedByNationalCommissioner : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (procedureEstablishedByNationalCommissioner)

/-- G-1.021, s. 709. Models consultation with affected commissioners and examiners. -/
def nationalCommissionerConsultation (law : Applicability)
    (consultedAffectedCommissionersAndExaminers : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (consultedAffectedCommissionersAndExaminers)

/-- G-1.021, s. 710. Models accountability in performance of statutory functions. -/
def commissionerAccountability (law : Applicability)
    (accountableToNationalCommissioner : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accountableToNationalCommissioner)

/-- G-1.021, s. 711. Models the completeness requirement for board allocation of commissioner jurisdiction. -/
def commissionerJurisdictionCoverage (law : Applicability)
    (everyRelevantComplaintAssignedToCommissionerJurisdiction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (everyRelevantComplaintAssignedToCommissionerJurisdiction)

/-- G-1.021, s. 712. Models the minimum number of medical examiners per Santé Québec institution. -/
def medicalExaminerMinimum (law : Applicability)
    (designatedCount : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (1 ≤ designatedCount)

/-- G-1.021, s. 713. Models the coverage requirement for defining examiners’ jurisdiction. -/
def medicalExaminerJurisdictionCoverage (law : Applicability)
    (allCoveredProfessionalComplaintsWithinExaminerJurisdiction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (allCoveredProfessionalComplaintsWithinExaminerJurisdiction)

/-- G-1.021, s. 714. Models accountability for statutory functions. -/
def medicalExaminerAccountability (law : Applicability)
    (accountableToNationalCommissioner : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accountableToNationalCommissioner)

/-- G-1.021, s. 715. Models board duty to preserve examiner independence at all times. -/
def boardPreservesExaminerIndependence (law : Applicability)
    (continuousIndependenceMeasures : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (continuousIndependenceMeasures)

/-- G-1.021, s. 716. Models panel size and chair qualification. -/
def reviewCommitteeComposition (law : Applicability)
    (members : Nat)
    (boardAppointed independentInstitutionBoardChair : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (members = 3 ∧ boardAppointed ∧ independentInstitutionBoardChair)

/-- G-1.021, s. 717. Models accountability for review committee functions. -/
def reviewCommitteeAccountability (law : Applicability)
    (accountableToNationalCommissioner : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accountableToNationalCommissioner)

/-- G-1.021, s. 718. Models the jurisdiction allocation duty where multiple committees exist. -/
def multipleReviewCommitteeAllocation (law : Applicability)
    (multipleCommittees everyCoveredReviewAssigned : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (multipleCommittees → everyCoveredReviewAssigned)

/-- G-1.021, s. 719. Models the alternative reporting triggers for local commissioner. -/
def commissionerReportFrequency (law : Applicability)
    (annualDue commissionerThinksNecessary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ commissionerThinksNecessary)

/-- G-1.021, s. 720. Models annual and additional reporting triggers for medical examiner. -/
def examinerReportFrequency (law : Applicability)
    (annualDue examinerThinksNecessary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ examinerThinksNecessary)

/-- G-1.021, s. 721. Models annual and additional reporting triggers for review committee. -/
def committeeReportFrequency (law : Applicability)
    (annualDue committeeThinksNecessary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ committeeThinksNecessary)

/-- G-1.021, s. 722. Models addressee gate for the national commissioner’s demand. -/
def nationalCommissionerDemand (law : Applicability)
    (requestTargetsStatutorilyCoveredBody : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requestTargetsStatutorilyCoveredBody)

/-- G-1.021, s. 723. Models annual national reporting to Minister. -/
def nationalCommissionerAnnualReport (law : Applicability)
    (annualReportSubmittedToMinister : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualReportSubmittedToMinister)

/-- G-1.021, s. 724. Models the 30-day deadline from receipt or resumption of sittings. -/
def assemblyTablingDeadline (law : Applicability)
    (daysFromApplicableReference : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysFromApplicableReference ≤ 30)

/-- G-1.021, s. 725. Models required report on a ministerial request concerning an eligible matter. -/
def nationalCommissionerRequestedReport (law : Applicability)
    (ministerRequested matterWithinStatutoryScope : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerRequested ∧ matterWithinStatutoryScope)

/-- G-1.021, s. 726. Models at least one assistance organization per region. -/
def communityAssistanceMinimum (law : Applicability)
    (organizationsEntrustedInRegion : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (1 ≤ organizationsEntrustedInRegion)

/-- G-1.021, s. 727. Models the assistance trigger for complaint and associated steps. -/
def commissionerAssistanceDuty (law : Applicability)
    (personRequiresAssistanceForComplaintOrRelatedStep : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personRequiresAssistanceForComplaintOrRelatedStep)

/-- G-1.021, s. 728. Models information barred from the user record because it reveals that a complaint was made. -/
def userRecordComplaintPrivacy (law : Applicability)
    (informationWouldRevealComplaint : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informationWouldRevealComplaint)

/-- G-1.021, s. 729. Models permissive verbal notice where no overriding provision applies. -/
def verbalNoticeGate (law : Applicability)
    (complaintFiledVerbally provisionRequiresOtherwise : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (complaintFiledVerbally ∧ ¬ provisionRequiresOtherwise)

/-- G-1.021, s. 730. Models informing every user of a private institution of their right to complain. -/
def privateInstitutionComplaintNotice (law : Applicability)
    (informedEveryUserOfRightToComplainToSanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informedEveryUserOfRightToComplainToSanteQuebec)

/-- G-1.021, s. 731. Models protection of actual or intended complainants from reprisals. -/
def complaintReprisalsBar (law : Applicability)
    (filesOrIntendsToFileCoveredComplaint reprisalsTakenOrAttempted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (filesOrIntendsToFileCoveredComplaint ∧ reprisalsTakenOrAttempted)

/-- G-1.021, s. 732. Models the civil action bar stemming from a good faith complaint. -/
def goodFaithComplaintCivilActionBar (law : Applicability)
    (actionForOrBecauseOfComplaint complaintInGoodFaithUnderPart : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (actionForOrBecauseOfComplaint ∧ complaintInGoodFaithUnderPart)

/-- G-1.021, s. 733. Models the contextual evidence protection trigger. -/
def complaintStatementsEvidenceRestriction (law : Applicability)
    (statementWithinCoveredComplaintOrIntervention : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (statementWithinCoveredComplaintOrIntervention)

/-- G-1.021, s. 734. Models statutory good-faith proceeding bar on classified actors. -/
def complaintOfficerLiabilityImmunity (law : Applicability)
    (coveredPersonOrBody actOrOmissionInFunctions goodFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPersonOrBody ∧ actOrOmissionInFunctions ∧ goodFaith)

/-- G-1.021, s. 735. Models the jurisdictional exception to the judicial review restriction. -/
def complaintReviewJurisdictionException (law : Applicability)
    (questionOfJurisdiction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (questionOfJurisdiction)

/-- G-1.021, s. 736. Models conditions for summary annulment by Court of Appeal judge. -/
def appealJudgeAnnulmentGate (law : Applicability)
    (applicationMade dispositionContraryTo734Or735 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationMade ∧ dispositionContraryTo734Or735)

/-- G-1.021, s. 737. Models timing of Schedule I oath duty. -/
def complaintOfficerPreServiceOath (law : Applicability)
    (coveredOfficeholder beginsFunctions oathAlreadyTaken : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredOfficeholder ∧ beginsFunctions → oathAlreadyTaken)

/-- G-1.021, s. 738. Models the conditions for protection from compulsion and the confidentiality-confirmation exception. -/
def complaintOfficialConfidentialityProtection (law : Applicability)
    (coveredRole requestedInformationConfidential obtainedInOfficialFunctions soughtOnlyToConfirmConfidentiality : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRole ∧ requestedInformationConfidential ∧ obtainedInOfficialFunctions ∧ ¬ soughtOnlyToConfirmConfidentiality)

/-- G-1.021, s. 739. Models the prohibition on treating record contents as an admission of misconduct for civil liability. -/
def complaintRecordCivilAdmissionBar (law : Applicability)
    (materialInComplaintOrInterventionRecord proposedInferenceOfMisconductForCivilLiability : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (materialInComplaintOrInterventionRecord ∧ proposedInferenceOfMisconductForCivilLiability)

/-- G-1.021, s. 740. Models preservation of a pre-existing duty to intervene. -/
def preservationOfAbnormalSituationDuties (law : Applicability)
    (existingDutyToEndAbnormalSituation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (existingDutyToEndAbnormalSituation)

/-- G-1.021, s. 741. Models the written authorization condition for an inspector. -/
def inspectorWrittenAuthorization (law : Applicability)
    (authorizedInWritingBySanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedInWritingBySanteQuebec)

/-- G-1.021, s. 742. Models selected conditions on inspector entry authority. -/
def inspectionEntryGate (law : Applicability)
    (atReasonableTime reasonToBelieveGovernedActivity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (atReasonableTime ∧ reasonToBelieveGovernedActivity)

/-- G-1.021, s. 743. Models permissible delivery method for an information demand. -/
def inspectorInformationDemand (law : Applicability)
    (deliveryProvesReceiptAtSpecificTime : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (deliveryProvesReceiptAtSpecificTime)

/-- G-1.021, s. 744. Models designation and subject-matter requirements. -/
def investigatorDesignationGate (law : Applicability)
    (designatedBySanteQuebec matterConcernsApplicationOfActOrRegulations : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedBySanteQuebec ∧ matterConcernsApplicationOfActOrRegulations)

/-- G-1.021, s. 745. Models alternative initiation routes for an authorized investigation. -/
def santeQuebecInvestigationInitiation (law : Applicability)
    (santeQuebecOwnInitiative ministerRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (santeQuebecOwnInitiative ∨ ministerRequested)

/-- G-1.021, s. 746. Models protection against proceedings for good-faith official acts or omissions. -/
def inspectorInvestigatorImmunity (law : Applicability)
    (inspectorOrInvestigator inExerciseOfFunctions goodFaith : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inspectorOrInvestigator ∧ inExerciseOfFunctions ∧ goodFaith)

/-- G-1.021, s. 747. Models the enforcement trigger following inspection or investigation. -/
def unauthorizedCentreInspectionResult (law : Applicability)
    (inspectionOrInvestigation revealsUnauthorizedSpecializedMedicalCentre : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inspectionOrInvestigation ∧ revealsUnauthorizedSpecializedMedicalCentre)

/-- G-1.021, s. 748. Models prerequisite and entity classes for statutory action. -/
def postInspectionEntityScope (law : Applicability)
    (inspectionOrInvestigationCompleted concernsAuthorizationHolderOrSpecifiedResource : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inspectionOrInvestigationCompleted ∧ concernsAuthorizationHolderOrSpecifiedResource)

/-- G-1.021, s. 749. Models composition of Santé Québec’s administrative unit for oversight. -/
def inspectionUnit (law : Applicability)
    (includesPersonnelAndRetainedPersonsActingInCoveredRoles : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (includesPersonnelAndRetainedPersonsActingInCoveredRoles)

/-- G-1.021, s. 750. Models national inspector appointment actor. -/
def nationalInspectorAppointment (law : Applicability)
    (appointedBySanteQuebecBoard : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedBySanteQuebecBoard)

/-- G-1.021, s. 751. Models incorporation of independence and appointment rules. -/
def nationalInspectorAppointmentCrossReference (law : Applicability)
    (applies703Through705WithNecessaryModifications : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (applies703Through705WithNecessaryModifications)

/-- G-1.021, s. 752. Models board duty to preserve inspector and covered personnel independence. -/
def nationalInspectorIndependence (law : Applicability)
    (measuresPreserveContinuingIndependence : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (measuresPreserveContinuingIndependence)

/-- G-1.021, s. 753. Models stated supply-and-demand object of market monitoring. -/
def ministerMarketMonitoring (law : Applicability)
    (monitorsSupplyAndDemandForHealthAndSocialServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (monitorsSupplyAndDemandForHealthAndSocialServices)

/-- G-1.021, s. 754. Models subject-matter limit on ministerial verification. -/
def ministerVerificationScope (law : Applicability)
    (concernsApplicationBySanteQuebecOfGoverningLaw : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (concernsApplicationBySanteQuebecOfGoverningLaw)

/-- G-1.021, s. 755. Models necessary material production, excluding information in user records. -/
def verificationProductionGate (law : Applicability)
    (requestFromMinisterOrDesignee consideredNecessary userRecordInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requestFromMinisterOrDesignee ∧ consideredNecessary ∧ ¬ userRecordInformation)

/-- G-1.021, s. 756. Models subject-matter gate for ministerial investigator designation. -/
def ministerInvestigatorDesignation (law : Applicability)
    (matterWithinAuthorizedSubjectScope : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (matterWithinAuthorizedSubjectScope)

/-- G-1.021, s. 757. Models timing of power to require corrective measures. -/
def correctiveMeasuresTiming (law : Applicability)
    (duringVerificationOrInvestigation afterVerificationOrInvestigation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (duringVerificationOrInvestigation ∨ afterVerificationOrInvestigation)

/-- G-1.021, s. 758. Models duration and substantive grounds for government substitution. -/
def temporaryGovernmentAppointeeGate (law : Applicability)
    (periodDays : Nat)
    (seriousFaultOrDefault seriouslyCompromisedAccessQualityOrSafety : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (periodDays ≤ 180 ∧ (seriousFaultOrDefault ∨ seriouslyCompromisedAccessQualityOrSafety))

/-- G-1.021, s. 759. Models the statutory ground for requesting intervention by Santé Québec. -/
def ministerRequestsIntervention (law : Applicability)
    (institutionSituationWithinEnumeratedGrounds : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (institutionSituationWithinEnumeratedGrounds)

/-- G-1.021, s. 760. Models legal duties for public health protection and coordination. -/
def ministerPublicHealthRole (law : Applicability)
    (protectsPublicHealth coordinatesNationallyAndInterregionally : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (protectsPublicHealth ∧ coordinatesNationallyAndInterregionally)

/-- G-1.021, s. 761. Models necessity and privacy constraints on information demand. -/
def ministerInformationDemandPrivacy (law : Applicability)
    (necessaryForStatutoryFunction identifiesUserOrClient : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (necessaryForStatutoryFunction ∧ ¬ identifiesUserOrClient)

/-- G-1.021, s. 762. Models the covered identification trigger for special information protections. -/
def identifiableWorkerInformation (law : Applicability)
    (informationIdentifiesCoveredWorkerOrStudent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informationIdentifiesCoveredWorkerOrStudent)

/-- G-1.021, s. 763. Models Government-set constraints on ministerial experimental project authority. -/
def experimentalProjectAuthority (law : Applicability)
    (withinGovernmentLimits satisfiesGovernmentConditions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinGovernmentLimits ∧ satisfiesGovernmentConditions)

/-- G-1.021, s. 764. Models the College consultation gate for the medication regulation. -/
def medicationRegulationConsultation (law : Applicability)
    (collegeConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (collegeConsulted)

/-- G-1.021, s. 765. Models a lodging class for which contribution is established by regulation. -/
def lodgedUserContributionRegulation (law : Applicability)
    (lodgedInCoveredFacility : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (lodgedInCoveredFacility)

/-- G-1.021, s. 766. Models conditions affecting variation in amount. -/
def contributionVariation (law : Applicability)
    (variationBasedOnRegulatedCircumstancesOrNeeds : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (variationBasedOnRegulatedCircumstancesOrNeeds)

/-- G-1.021, s. 767. Models request and regulatory gates for discretionary exemption. -/
def contributionExemption (law : Applicability)
    (requestedByLiablePerson conditionsUnderRegulationMet : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requestedByLiablePerson ∧ conditionsUnderRegulationMet)

/-- G-1.021, s. 768. Models filing period for challenge to contribution exemption decision. -/
def exemptionContestDeadline (law : Applicability)
    (daysSinceNotification : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceNotification ≤ 60)

/-- G-1.021, s. 769. Models temporal and purpose or effect conditions of lookback prohibition. -/
def contributionAvoidanceLookback (law : Applicability)
    (withinTwoYearsBeforeLodgingOrCare prohibitedDisposalWithStatutoryPurposeOrEffect : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinTwoYearsBeforeLodgingOrCare ∧ prohibitedDisposalWithStatutoryPurposeOrEffect)

/-- G-1.021, s. 770. Models the prerequisite for proceedings to recover value. -/
def recoveryForProhibitedDisposal (law : Applicability)
    (violationOf769 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (violationOf769)

/-- G-1.021, s. 771. Models the qualifying regulation for automatic indexing authority. -/
def contributionAutomaticIndexing (law : Applicability)
    (regulationUnder765To767 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regulationUnder765To767)

/-- G-1.021, s. 772. Models monthly single-payment periodicity. -/
def monthlyContributionPayments (law : Applicability)
    (onePaymentPerMonth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (onePaymentPerMonth)

/-- G-1.021, s. 773. Models the activity-class gate for financial guarantees. -/
def financialGuaranteeRegulationGate (law : Applicability)
    (activityOrClassDesignatedInRegulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (activityOrClassDesignatedInRegulation)

/-- G-1.021, s. 774. Models mandatory approval for ministerial regulation of covered private institutions. -/
def privateInstitutionRegulationApproval (law : Applicability)
    (conseilDuTresorApproved : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (conseilDuTresorApproved)

/-- G-1.021, s. 775. Models the route to specifying cases requiring ministerial approval. -/
def privateInstitutionMinisterialApprovalCases (law : Applicability)
    (approvalCaseIdentifiedIn774Regulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (approvalCaseIdentifiedIn774Regulation)

/-- G-1.021, s. 776. Models alternate grounds for authorizing exclusion of an immovable construction project. -/
def constructionExclusionGate (law : Applicability)
    (governmentConsidersExceptionalCircumstances governmentConsidersMajorRepercussions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentConsidersExceptionalCircumstances ∨ governmentConsidersMajorRepercussions)

/-- G-1.021, s. 777. Models the delegated adjustment’s instrument scope. -/
def differentPrivateInstitutionRegulationScope (law : Applicability)
    (regulationUnderSpecifiedSections : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regulationUnderSpecifiedSections)

/-- G-1.021, s. 778. Models users or their recognized representatives as covered users of monitoring mechanisms. -/
def monitoringMechanismRuleScope (law : Applicability)
    (user userRepresentativeUnder15 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∨ userRepresentativeUnder15)

/-- G-1.021, s. 779. Models the requirement for Government approval with or without amendment. -/
def santeQuebecRegulationApproval (law : Applicability)
    (governmentApproved : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentApproved)

/-- G-1.021, s. 780. Models preservation of the incorporated committee powers. -/
def preserveRevisoryCommitteePowers (law : Applicability)
    (powerEstablishedUnderHealthInsuranceAct41 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (powerEstablishedUnderHealthInsuranceAct41)

/-- G-1.021, s. 781. Models limit on statutory subrogation against a third person. -/
def governmentSubrogationCap (law : Applicability)
    (amountSubrogated costOfServices : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (amountSubrogated ≤ costOfServices)

/-- G-1.021, s. 782. Models the sole form of covered insurer discharge. -/
def liabilityInsurerDischarge (law : Applicability)
    (paidInsuranceAmountInMoney : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (paidInsuranceAmountInMoney)

/-- G-1.021, s. 783. Models the trigger for deeming a covered undertaking unwritten. -/
def undertakingDeemedUnwritten (law : Applicability)
    (undertakingToDischargeOrIndemnifyCoveredParty : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (undertakingToDischargeOrIndemnifyCoveredParty)

/-- G-1.021, s. 784. Models additional coverage provider treated as insurer under the two referenced sections. -/
def extendedInsurerDefinition (law : Applicability)
    (providesEquivalentCoveredRisk : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (providesEquivalentCoveredRisk)

/-- G-1.021, s. 785. Models specification requirement for the Minister’s request. -/
def ministerDisclosureRequest (law : Applicability)
    (requestSpecifiesInformationOrDocuments : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requestSpecifiesInformationOrDocuments)

/-- G-1.021, s. 786. Models covered non-participating specialized medical centre operator class. -/
def medicalCentreCostClaim (law : Applicability)
    (holderOfCoveredCentreAuthorization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (holderOfCoveredCentreAuthorization)

/-- G-1.021, s. 787. Models this Part’s extension to territories otherwise excluded under §6. -/
def insurancePartTerritorialExtension (law : Applicability)
    (inSpecifiedInuitOrNaskapiTerritory inCreeBoardTerritory : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inSpecifiedInuitOrNaskapiTerritory ∨ inCreeBoardTerritory)

/-- G-1.021, s. 788. Models legal form and official designation for the insurance manager. -/
def networkInsuranceManagerGate (law : Applicability)
    (nonprofitLegalPersonUnderQuebecAct designatedByMinister : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nonprofitLegalPersonUnderQuebecAct ∧ designatedByMinister)

/-- G-1.021, s. 789. Models two classes in the network insurance scheme. -/
def networkInsuranceCoveredInstitutionScope (law : Applicability)
    (santeQuebec coveredInstitution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (santeQuebec ∨ coveredInstitution)

/-- G-1.021, s. 790. Models insurance manager agreement counterpart. -/
def networkInsuranceAgreement (law : Applicability)
    (agreementWithSanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementWithSanteQuebec)

/-- G-1.021, s. 791. Models authority to set financing terms. -/
def insuranceManagerFinancingTerms (law : Applicability)
    (generalTermsSetBySanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (generalTermsSetBySanteQuebec)

/-- G-1.021, s. 792. Models constraints on ministerial guarantee of performance. -/
def insuranceManagerGuaranteeGate (law : Applicability)
    (governmentConditionsMet coveredManagerObligation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentConditionsMet ∧ coveredManagerObligation)

/-- G-1.021, s. 793. Models dollar amounts of the lower-tier penalty. -/
def lowerAdministrativePenaltyAmount (law : Applicability)
    (naturalPerson : Bool)
    (amount : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = (if naturalPerson then 500 else 1500))

/-- G-1.021, s. 794. Models dollar amounts of the higher-tier penalty. -/
def higherAdministrativePenaltyAmount (law : Applicability)
    (naturalPerson : Bool)
    (amount : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = (if naturalPerson then 1250 else 3750))

/-- G-1.021, s. 795. Models gates on specifying additional failures by regulation. -/
def regulatoryPenaltyFailure (law : Applicability)
    (objectivelyObservable failureSpecifiedByRegulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (objectivelyObservable ∧ failureSpecifiedByRegulation)

/-- G-1.021, s. 796. Models the trigger to treat each continuing day as a separate failure. -/
def continuingFailureDaily (law : Applicability)
    (continuedMoreThanOneDay : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (continuedMoreThanOneDay)

/-- G-1.021, s. 797. Models penalty-chapter scope of permissible compliance notice. -/
def noticeOfNoncomplianceGate (law : Applicability)
    (failureWithinChapterI : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (failureWithinChapterI)

/-- G-1.021, s. 798. Models the statutory two-year prescription trigger. -/
def administrativePenaltyPrescribed (law : Applicability)
    (withinTwoYearsOfFailure : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ withinTwoYearsOfFailure)

/-- G-1.021, s. 799. Models all elements of the prior statement-of-offence bar. -/
def sameFactsOffencePrecludesPenalty (law : Applicability)
    (offenceStatementAlreadyServed sameProvision sameDay sameFacts : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offenceStatementAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts)

/-- G-1.021, s. 800. Models imposition by notice of claim. -/
def administrativePenaltyNotification (law : Applicability)
    (noticeOfClaimNotifiedToResponsibleParty : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noticeOfClaimNotifiedToResponsibleParty)

/-- G-1.021, s. 801. Models the review deadline, writing and organizational separation. -/
def administrativePenaltyReview (law : Applicability)
    (daysFromNotice : Nat)
    (writtenApplication separateDivision : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysFromNotice ≤ 30 ∧ writtenApplication ∧ separateDivision)

/-- G-1.021, s. 802. Models procedural opportunities before review is decided. -/
def penaltyReviewParticipation (law : Applicability)
    (opportunityToSubmitObservations opportunityToProduceDocuments : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (opportunityToSubmitObservations ∧ opportunityToProduceDocuments)

/-- G-1.021, s. 803. Models decision form, reasons, notice and contestation information. -/
def penaltyReviewDecisionForm (law : Applicability)
    (written givesReasons notified statesRightToContest : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (written ∧ givesReasons ∧ notified ∧ statesRightToContest)

/-- G-1.021, s. 804. Models Tribunal contest deadline and qualifying decision and applicant. -/
def tribunalPenaltyContestGate (law : Applicability)
    (daysSinceNotification : Nat)
    (reviewConfirmsPenalty claimantResponsibleParty : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceNotification ≤ 60 ∧ reviewConfirmsPenalty ∧ claimantResponsibleParty)

end QuebecLaw.HealthSystemGovernance.Provisions696To834
