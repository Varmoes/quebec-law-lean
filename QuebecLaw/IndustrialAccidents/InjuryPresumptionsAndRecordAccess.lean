namespace QuebecLaw.IndustrialAccidents

def section28EmploymentInjuryPresumed (injuryOccurredAtWorkplace workerAtWork : Bool) : Bool :=
  injuryOccurredAtWorkplace && workerAtWork

inductive Section28_0_1Perpetrator where
  | employer
  | executiveOfficerOfEmployerThatIsLegalPerson
  | workerWhoseServicesEmployerUses
  | other
  deriving Repr, DecidableEq

def section28_0_1WorkConnectionPresumed (injuryOrDiseaseResultsFromSexualViolenceSufferedByWorker :
    Bool) (perpetrator : Section28_0_1Perpetrator) : Bool :=
  injuryOrDiseaseResultsFromSexualViolenceSufferedByWorker && perpetrator != .other

def section28_0_2EmploymentInjuryPresumed (workerSufferedSexualViolenceAtWorkplace
    workerDiseaseAroseWithinThreeMonthsAfterward : Bool) : Bool :=
  workerSufferedSexualViolenceAtWorkplace && workerDiseaseAroseWithinThreeMonthsAfterward

def section28_1NoiseRelatedClaimMayBeFiled (noiseInducedHearingImpairmentDiagnosis
    regulatoryEligibilityCriteriaMet : Bool) : Bool :=
  noiseInducedHearingImpairmentDiagnosis && regulatoryEligibilityCriteriaMet

def section29OccupationalDiseasePresumed (workerHasDiseaseDeterminedByRegulation
    diseaseSpecificRegulatoryConditionsMetAtDiagnosis : Bool) : Bool :=
  workerHasDiseaseDeterminedByRegulation && diseaseSpecificRegulatoryConditionsMetAtDiagnosis

def section30OccupationalDiseaseEstablished (noPresumptionUnder29 diseaseArisesFromOrDuringWork
    industrialAccidentOrAccidentCausedInjuryOrDiseaseSource
    commissionSatisfiedDiseaseCharacteristicOfWorkOrDirectlyRelatedToPeculiarRisks : Bool) : Bool :=
  noPresumptionUnder29 && diseaseArisesFromOrDuringWork &&
    !industrialAccidentOrAccidentCausedInjuryOrDiseaseSource &&
    commissionSatisfiedDiseaseCharacteristicOfWorkOrDirectlyRelatedToPeculiarRisks

inductive Section31Source where
  | receiptOrLackOfCareForEmploymentInjury
  | prescribedActivityForTreatmentOrRehabilitation
  | other
  deriving Repr, DecidableEq

inductive Section31OtherCompensation where
  | automobileInsurance
  | goodCitizenship
  | criminalOffenceVictimAssistance
  | noneUnderEnumeratedActs
  deriving Repr, DecidableEq

def section31DeemedEmploymentInjury (injuryOrDiseaseArisesFromOrDuringSource : Bool)
    (source : Section31Source) (otherCompensation : Section31OtherCompensation) : Bool :=
  injuryOrDiseaseArisesFromOrDuringSource && source != .other &&
    otherCompensation == .noneUnderEnumeratedActs

inductive Section31_1Benefit where
  | chapterIIIDivisionIOrIV
  | chapterIV
  | chapterV
  | chapterV_1
  | other
  deriving Repr, DecidableEq

structure Section31_1Dates (Date : Type) where
  injuryManifestation : Date
  workIncapacity : Option Date
  deriving Repr, DecidableEq

def section31_1BenefitDates [LT Date] [DecidableRel ((· < ·) : Date → Date → Prop)]
    (benefit : Section31_1Benefit) (claimFiledMoreThanThreeYearsAfterDiagnosisReceived : Bool)
    (claimFilingDate : Date) (actualDates : Section31_1Dates Date) : Section31_1Dates Date :=
  if benefit != .other && claimFiledMoreThanThreeYearsAfterDiagnosisReceived then
    ⟨claimFilingDate, actualDates.workIncapacity.map fun date =>
      if date < claimFilingDate then claimFilingDate else date⟩
  else actualDates

inductive Section32EmployerAction where
  | dismissSuspendOrTransfer
  | discriminateOrReprisal
  | otherSanction
  | refuseReinstatementContraryToCommissionDecision
  | other
  deriving Repr, DecidableEq

def section32EmployerActionProhibited (action : Section32EmployerAction)
    (becauseOfEmploymentInjuryOrExerciseOfActRights : Bool) : Bool :=
  action != .other && becauseOfEmploymentInjuryOrExerciseOfActRights

inductive Section32Remedy where
  | grievanceUnderApplicableCollectiveAgreement (available : Bool)
  | complaintToCommissionUnder253 (proceduralConditionsMet : Bool)
  deriving Repr, DecidableEq

def section32RemedyAvailable (workerBelievesTargetedByCoveredAction : Bool)
    (remedy : Section32Remedy) : Bool :=
  workerBelievesTargetedByCoveredAction &&
    match remedy with
    | .grievanceUnderApplicableCollectiveAgreement available
    | .complaintToCommissionUnder253 available => available

def section33EmployerContributionProhibited (demandedOrReceivedFromWorker
    forEmployersObligationUnderAct : Bool) : Bool :=
  demandedOrReceivedFromWorker && forEmployersObligationUnderAct

def section33CommissionMayOrderRepayment (prohibitedContributionReceived : Bool) : Bool :=
  prohibitedContributionReceived

def section33RepaymentOrderExecutoryAsFinalUnappealableJudgment (commissionRepaymentOrder
    filedWithCompetentCourtOfficeByCommissionOrWorker : Bool) : Bool :=
  commissionRepaymentOrder && filedWithCompetentCourtOfficeByCommissionOrWorker

def section33AssociationMemberContributionAvailable (associationUnder19FirstParagraph
    registersMembersWithCommission contributionForRegistration : Bool) : Bool :=
  associationUnder19FirstParagraph && registersMembersWithCommission && contributionForRegistration

inductive Section34Transaction where
  | nonJudicialAlienationOrTransferOfEstablishmentOrPart
  | judicialSale (newEmployerCarriesOnSameActivitiesInEstablishment : Bool)
  | other
  deriving Repr, DecidableEq

def section34NewEmployerAssumesWorkerObligations : Section34Transaction → Bool
  | .nonJudicialAlienationOrTransferOfEstablishmentOrPart => true
  | .judicialSale same => same
  | .other => false

def section34NewEmployerAssumesAssessment (transaction : Section34Transaction) : Bool :=
  transaction == .nonJudicialAlienationOrTransferOfEstablishmentOrPart

def section34AssessmentIncludesComputableAmount (wagesThroughTransferAndApplicableRateUnder305
    _noticeOfAssessmentIssued : Bool) : Bool :=
  wagesThroughTransferAndApplicableRateUnder305

inductive Section35DefaultingParty where
  | worker
  | employer
  deriving Repr, DecidableEq

def section35OtherPartysObligationsContinue (_defaultingParty : Section35DefaultingParty) : Bool :=
  true

inductive Section36RecordSubject where
  | beneficiary
  | deceasedWorkerAsApplicable
  | other
  deriving Repr, DecidableEq

def section36FreeFullRecordAccess (beneficiaryOrExpresslyAuthorizedPerson : Bool)
    (subject : Section36RecordSubject) : Bool :=
  beneficiaryOrExpresslyAuthorizedPerson && subject != .other

def section37FreeAssessmentRecordAccess (employerOrExpresslyAuthorizedPerson
    recordOnEmployersClassificationAssessmentAndCosts : Bool) : Bool :=
  employerOrExpresslyAuthorizedPerson && recordOnEmployersClassificationAssessmentAndCosts

inductive Section38EmployerAccessBasis where
  | injuryDuringEmployment
  | costAttributedUnder326FirstParagraphOr328FirstOrSecondParagraph
  | personallyLiableForAllOrPartOfBenefits
  | transactionUnder314_3AndInjuryCostUsedForPostTransactionAssessment
  | other
  deriving Repr, DecidableEq

inductive Section38AccessRequester where
  | employer
  | expresslyAuthorizedPerson
  | employerDesignatedHealthProfessional (alsoExpresslyAuthorizedForNonMedicalRecord : Bool)
  | other
  deriving Repr, DecidableEq

def section38FreeInjuryRecordAccess (basis : Section38EmployerAccessBasis)
    (requester : Section38AccessRequester) (medicalRecord : Bool) : Bool :=
  basis != .other &&
    match requester with
    | .employer | .expresslyAuthorizedPerson => !medicalRecord
    | .employerDesignatedHealthProfessional alsoAuthorized => medicalRecord || alsoAuthorized
    | .other => false

def section38CommissionMustNotifyWorker (accessRightExercised : Bool) : Bool :=
  accessRightExercised

def section38_1UseOrCommunicationPermitted (informationObtainedUnder38
    purposeIsExerciseOfEmployersRightsUnderAct : Bool) : Bool :=
  !informationObtainedUnder38 || purposeIsExerciseOfEmployersRightsUnderAct

end QuebecLaw.IndustrialAccidents
