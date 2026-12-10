import Std.Internal.Rat

namespace QuebecLaw.ResidentialGuarantee.Provisions119To147

open Std.Internal (Rat)

/-- Verify the statutory edition, commencement and case-specific applicability. -/
structure Context where
  sectionApplies : String → Prop

inductive DisputeKind
  | claim
  | membership

def disputeDeadline : DisputeKind → Nat
  | .claim => 30
  | .membership => 15

inductive CourtQuestion
  | conservatoryMeasureAgainstThirdParty
  | mandateAgainstAbsentCompelledWitness
  | unwillingWitness
  | awardHomologation


/-- Section 96. Beneficiary rights preserved after contractor membership ceases. -/
def guaranteeRightsUnaffectedByMembershipCessation (c : Context) (guaranteeBeneficiary
    contractorMembershipCeases : Prop) : Prop :=
  c.sectionApplies "96" ∧ guaranteeBeneficiary ∧ contractorMembershipCeases

/-- Section 97. Guarantee survives missing contractor accreditation or building registration in a covered contract. -/
def guaranteeRightsUnaffectedByAccreditationOrRegistrationDefect (c : Context)
    (section2SaleOrConstructionContract contractorInApprovedPlan lacksAppropriateAccreditation
    buildingUnregistered : Prop) : Prop :=
  c.sectionApplies "97" ∧ section2SaleOrConstructionContract ∧ contractorInApprovedPlan ∧
    (lacksAppropriateAccreditation ∨ buildingUnregistered)

/-- Section 98. Agreed mediation within 30 days after registered receipt of claim decision despite arbitration exclusivity. -/
def mediationApplicationAvailable (c : Context) (beneficiaryAndContractorAgree
    managersClaimDecisionReceivedByRegisteredMail : Prop) (daysFromReceipt : Nat) : Prop :=
  c.sectionApplies "98" ∧ beneficiaryAndContractorAgree ∧
    managersClaimDecisionReceivedByRegisteredMail ∧ daysFromReceipt ≤ 30

/-- Section 99. Minister of Labour appoints jointly chosen listed mediator and sends copy to manager. -/
def mediationAppointmentRequired (c : Context) (applicationReceived
    listedMediatorChosenByBothParties : Prop) : Prop :=
  c.sectionApplies "99" ∧ applicationReceived ∧ listedMediatorChosenByBothParties

/-- Section 100. Written partial or full settlement and required signatures. -/
def mediationSettlementFormalitiesMet (c : Context) (settlesAllOrPart written
    signedByMediatorBeneficiaryAndContractor : Prop) : Prop :=
  c.sectionApplies "100" ∧ settlesAllOrPart ∧ written ∧ signedByMediatorBeneficiaryAndContractor

/-- Section 101. Participating manager’s signature required for agreement to bind manager. -/
def mediationManagerSignatureRequirementMet (c : Context) (managerParticipated signedByManager :
    Prop) : Prop :=
  c.sectionApplies "101" ∧ (managerParticipated → signedByManager)

/-- Section 103. Inadmissibility unless required consents obtained, with separate mediator disclosure bar. -/
def mediationEvidenceExcluded (c : Context) (materialSaidOrWrittenDuringSession
    beneficiaryAndContractorAgree managerParticipated managerAgrees : Prop) : Prop :=
  c.sectionApplies "103" ∧ materialSaidOrWrittenDuringSession ∧ ¬ (beneficiaryAndContractorAgree ∧
    (managerParticipated → managerAgrees))

/-- Section 104. Replacement follows original appointment procedure. -/
def mediatorReplacementRequired (c : Context) (mediatorUnableToAct : Prop) : Prop :=
  c.sectionApplies "104" ∧ mediatorUnableToAct

/-- Section 105. Settlement cannot derogate from Regulation. -/
def mediationSettlementRespectsRegulation (c : Context) (settlement conformsToRegulation : Prop) :
    Prop :=
  c.sectionApplies "105" ∧ settlement ∧ conformsToRegulation

/-- Section 106. Exclusive arbitral jurisdiction, standing and default non-stay for cancelled membership. -/
def arbitrationWithinExclusiveSubjectMatter (c : Context)
    (disputeOverManagersClaimMembershipRefusalOrCancellation : Prop) : Prop :=
  c.sectionApplies "106" ∧ disputeOverManagersClaimMembershipRefusalOrCancellation

/-- Section 107. Filing deadline following qualifying receipt, with appointment from prepared list. -/
def arbitrationApplicationTimely (c : Context) (authorizedArbitrationBody
    qualifyingDecisionOrFailureAdviceReceivedByRegisteredMail : Prop) (daysFromReceipt : Nat) :
    Prop :=
  c.sectionApplies "107" ∧ authorizedArbitrationBody ∧
    qualifyingDecisionOrFailureAdviceReceivedByRegisteredMail ∧ daysFromReceipt ≤ 30

/-- Section 108. Immediate notice to other interested parties and manager. -/
def arbitrationNoticeRequired (c : Context) (arbitrationBodyReceivedApplication : Prop) : Prop :=
  c.sectionApplies "108" ∧ arbitrationBodyReceivedApplication

/-- Section 109. Manager sends contested decision file on receipt. -/
def decisionFileTransmissionRequired (c : Context) (managerReceivedArbitrationNotice : Prop) :
    Prop :=
  c.sectionApplies "109" ∧ managerReceivedArbitrationNotice

/-- Section 110. Explanatory document to interested parties immediately upon appointment. -/
def arbitrationExplanatoryDocumentRequired (c : Context) (arbitratorAppointed : Prop) : Prop :=
  c.sectionApplies "110" ∧ arbitratorAppointed

/-- Section 111. Request for needed steps to preserve building before or during arbitration. -/
def propertyPreservationRequestAvailable (c : Context) (interestedPartyOrManager
    beforeOrDuringArbitration necessaryToPreserveBuilding : Prop) : Prop :=
  c.sectionApplies "111" ∧ interestedPartyOrManager ∧ beforeOrDuringArbitration ∧
    necessaryToPreserveBuilding

/-- Section 112. Natural persons with qualifying experience or training. -/
def arbitratorMayBeAccredited (c : Context) (naturalPerson guaranteePlanExperience
    relatedProfessionalTraining : Prop) : Prop :=
  c.sectionApplies "112" ∧ naturalPerson ∧ (guaranteePlanExperience ∨ relatedProfessionalTraining)

/-- Section 113. Request to arbitration body for mandate revocation on listed grounds. -/
def arbitratorMandateRevocationRequestAvailable (c : Context) (interestedPartyOrManager
    unableToFulfilMandate missedPrescribedDeadline : Prop) : Prop :=
  c.sectionApplies "113" ∧ interestedPartyOrManager ∧ (unableToFulfilMandate ∨
    missedPrescribedDeadline)

/-- Section 114. Decision on recusal or revocation is final and not appealable. -/
def arbitratorRecusalOrRevocationDecisionFinal (c : Context) (decisionOnRecusalOrRevocation :
    Prop) : Prop :=
  c.sectionApplies "114" ∧ decisionOnRecusalOrRevocation

/-- Section 115. Replacement on enumerated grounds. New arbitrator decides resumption or continuation subject to deadlines. -/
def arbitratorReplacementRequired (c : Context) (recusalRevocationDeathOrIncapacity : Prop) : Prop
    :=
  c.sectionApplies "115" ∧ recusalRevocationDeathOrIncapacity

/-- Section 116. Decision under law and fairness where warranted. -/
def arbitratorDecisionStandardMet (c : Context) (appliesRulesOfLaw circumstancesWarrantFairness
    appealsToFairness : Prop) : Prop :=
  c.sectionApplies "116" ∧ appliesRulesOfLaw ∧ (circumstancesWarrantFairness → appealsToFairness)

/-- Section 117. Hearing starts within 30 days for claims or 15 days for membership. -/
def hearingBeganOnTime (c : Context) (kind : DisputeKind) (daysAfterApplicationReceipt : Nat) :
    Prop :=
  c.sectionApplies "117" ∧ daysAfterApplicationReceipt ≤ disputeDeadline kind

/-- Section 117.1. Contractor application deemed abandoned when requested advance is not paid within 30 days. -/
def contractorDeemedToAbandonArbitration (c : Context) (contractorApplicant advanceRequested
    paidWithin30DaysOfRequest : Prop) : Prop :=
  c.sectionApplies "117.1" ∧ contractorApplicant ∧ advanceRequested ∧ ¬ paidWithin30DaysOfRequest

/-- Section 118. Five-day written hearing notice plus applicable inspection or visit notice. -/
def arbitrationHearingNoticeMet (c : Context) (writtenDateTimeAndPlaceNoticeToRequiredRecipients
    inspectionOrVisitPlanned noticeOfInspectionOrVisitDate : Prop) (daysBeforeHearing : Nat) :
    Prop :=
  c.sectionApplies "118" ∧ writtenDateTimeAndPlaceNoticeToRequiredRecipients ∧
    (inspectionOrVisitPlanned → noticeOfInspectionOrVisitDate) ∧ 5 ≤ daysBeforeHearing

/-- Section 119. Ordinary court jurisdiction for listed conservatory, witness and homologation questions. -/
def questionReferredToOrdinaryCourt (c : Context) (_question : CourtQuestion) : Prop :=
  c.sectionApplies "119"

/-- Section 120. Award binds interested parties and manager, final with no appeal. -/
def arbitrationAwardBindingAndFinal (c : Context) (awardMade : Prop) : Prop :=
  c.sectionApplies "120" ∧ awardMade

/-- Section 121. Homologation prerequisite to compulsory execution. -/
def arbitrationAwardSubjectToForcedExecution (c : Context) (homologatedUnderCodeArts645To647 :
    Prop) : Prop :=
  c.sectionApplies "121" ∧ homologatedUnderCodeArts645To647

/-- Section 122. Reasoned award sent within 30 or 15 days by dispute type or agreed extension. -/
def arbitrationAwardSentOnTime (c : Context) (kind : DisputeKind)
    (writtenReasonedAwardSentToInterestedPartiesAndManager withinAgreedAdditionalPeriod : Prop)
    (daysAfterHearingEnd : Nat) : Prop :=
  c.sectionApplies "122" ∧ writtenReasonedAwardSentToInterestedPartiesAndManager ∧
    (daysAfterHearingEnd ≤ disputeDeadline kind ∨ withinAgreedAdditionalPeriod)

/-- Sections 100 and 101. Include the additional signature if the manager participated. -/
def mediationSettlementBindsManager (c : Context)
    (settlesAllOrPart written signedByMediatorBeneficiaryAndContractor
     managerParticipated signedByManager : Prop) : Prop :=
  mediationSettlementFormalitiesMet c settlesAllOrPart written signedByMediatorBeneficiaryAndContractor ∧
    (managerParticipated → c.sectionApplies "101" ∧ signedByManager)

/-- Section 102. When the manager participates, the manager pays one third.
    Equal sharing between the other parties is the default absent their agreement. -/
def mediationCostsAllocated (c : Context) (managerParticipates agreedDifferentSharing : Prop)
    (total beneficiary contractor manager : Rat) : Prop :=
  c.sectionApplies "102" ∧ 0 ≤ beneficiary ∧ 0 ≤ contractor ∧ 0 ≤ manager ∧
    beneficiary + contractor + manager = total ∧
    (managerParticipates → 3 * manager = total) ∧
    (¬ managerParticipates → manager = 0) ∧
    (¬ agreedDifferentSharing → beneficiary = contractor)

/-- Section 103. The separate prohibition on disclosure or production by the mediator. -/
def mediatorDisclosureBarApplies (c : Context)
    (disclosesMediationConfidences producesCoveredMaterialInJudicialOrQuasiJudicialForum : Prop) : Prop :=
  c.sectionApplies "103" ∧ (disclosesMediationConfidences ∨ producesCoveredMaterialInJudicialOrQuasiJudicialForum)

inductive Applicant
  | beneficiary
  | contractor

/-- Section 106. The contractor alone has standing for the membership branch. -/
def arbitrationApplicantEligible (c : Context) (kind : DisputeKind) (applicant : Applicant) :
    Prop :=
  c.sectionApplies "106" ∧ match kind with
    | .claim => True
    | .membership => applicant = .contractor

def membershipCancellationStillEnforceable (c : Context)
    (cancellationContested arbitratorOrdersStay : Prop) : Prop :=
  c.sectionApplies "106" ∧ cancellationContested ∧ ¬ arbitratorOrdersStay

/-- Section 123. Only the arbitration body is empowered to draw up the costs account. -/
def arbitrationCostsAccountAuthorized (c : Context) (preparedByArbitrationBody : Prop) : Prop :=
  c.sectionApplies "123" ∧ preparedByArbitrationBody

def arbitrationCostsAllocated (c : Context) (applicant : Applicant)
    (beneficiaryObtainedFavourableDecisionOnAnyElement arbitratorSplitCosts : Prop)
    (total beneficiary contractor manager : Rat) : Prop :=
  c.sectionApplies "123" ∧ 0 ≤ beneficiary ∧ 0 ≤ contractor ∧ 0 ≤ manager ∧
    beneficiary + contractor + manager = total ∧
    match applicant with
    | .contractor => beneficiary = 0 ∧ manager = contractor
    | .beneficiary =>
      (beneficiaryObtainedFavourableDecisionOnAnyElement → manager = total) ∧
      (¬ beneficiaryObtainedFavourableDecisionOnAnyElement → arbitratorSplitCosts)

end QuebecLaw.ResidentialGuarantee.Provisions119To147
