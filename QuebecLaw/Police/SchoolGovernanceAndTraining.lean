namespace QuebecLaw.Police

def policeSchoolBoardMeetingMaximumIntervalMonths : Nat := 3

def policeSchoolBoardMayProceed (membersPresent : Nat) (chairPresent
    quorumLostBecauseMembersTemporarilyLeftForConflict : Bool) : Bool :=
  (8 ≤ membersPresent && chairPresent) || quorumLostBecauseMembersTemporarilyLeftForConflict

def policeSchoolAssistantExecutiveDirectorTermComplies (years : Nat) : Bool := years ≤ 5

def policeSchoolExecutiveContinuesAfterTerm (replacedOrReappointed : Bool) : Bool :=
  !replacedOrReappointed

def policeSchoolStaffBylawPayTermsComply (compliesWithApplicableCollectiveAgreement
    compliesWithGovernmentConditions : Bool) : Bool :=
  compliesWithApplicableCollectiveAgreement && compliesWithGovernmentConditions

def policeSchoolStaffMustPromptlyRenounceOrDispose (conflictingInterest devolvedBySuccessionOrGift :
    Bool) : Bool :=
  conflictingInterest && devolvedBySuccessionOrGift

def policeSchoolAuthorizedSigner (boardChair executiveDirector staffAuthorizedByPublishedResolution :
    Bool) : Bool :=
  boardChair || executiveDirector || staffAuthorizedByPublishedResolution

def policeSchoolFacsimileValid (permittedByApplicablePublishedResolution authorizedCountersignature :
    Bool) : Bool :=
  permittedByApplicablePublishedResolution && authorizedCountersignature

def policeSchoolDocumentAuthentic (emanatesFromSchool signedOrCertifiedByAuthorizedPerson :
    Bool) : Bool :=
  emanatesFromSchool && signedOrCertifiedByAuthorizedPerson

inductive PoliceSchoolInternalBylawTopic where
  | committee | supplementalChairAndExecutiveDirectorPowers | assistantDirectorAndStaffPowers
  deriving DecidableEq

def policeSchoolEnumeratedInternalBylawTopics : List PoliceSchoolInternalBylawTopic :=
  [.committee, .supplementalChairAndExecutiveDirectorPowers, .assistantDirectorAndStaffPowers]

def policeSchoolTrainingAndResearchCommissionEstablished : Bool := true

def policeTrainingCommissionBoardAdviceRequired (policeTrainingMatter : Bool) : Bool :=
  policeTrainingMatter

def policeTrainingCommissionMustInformBoardOfResearchDevelopments
    (researchInPoliceTraining : Bool) : Bool :=
  researchInPoliceTraining

def policeTrainingCommissionMinisterAdviceRequired (submittedByMinister : Bool) : Bool :=
  submittedByMinister

inductive PoliceTrainingCommissionReport where
  | periodicAdvancedProfessionalTraining | inServiceTrainingInventory
  deriving DecidableEq

def policeTrainingCommissionRequiredReports : List PoliceTrainingCommissionReport :=
  [.periodicAdvancedProfessionalTraining, .inServiceTrainingInventory]

def policeTrainingCommissionCompositionComplies
    (hasExecutiveDirectorOrRepresentative hasHeadOfTraining : Bool)
    (instructors lawEnforcementMembers qualificationBasedMembers : Nat) : Bool :=
  hasExecutiveDirectorOrRepresentative && hasHeadOfTraining &&
    instructors = 2 && lawEnforcementMembers = 6 && qualificationBasedMembers = 5

def policeTrainingCommissionNonPermanentTermYears : Nat := 3

def policeTrainingCommissionMaximumReappointments : Nat := 1

def policeTrainingCommissionLeadershipTermYears : Nat := 3

def policeTrainingCommissionMemberRemunerationAvailable (governmentConditionsMet : Bool) :
    Bool := governmentConditionsMet

def policeTrainingCommissionExpenseReimbursementAvailable
    (incurredExercisingFunctions governmentConditionsMet : Bool) : Bool :=
  incurredExercisingFunctions && governmentConditionsMet

def policeSchoolProvidesTrainingCommissionSecretariat : Bool := true

def policeSchoolMustAdoptTrainingCommissionInternalBylaw : Bool := true

def policeSchoolGovernmentTransactionAuthorizationRequired (immovableTransaction
    financialCommitmentExceedsTermOrAmount loanExceedsOutstandingBorrowingLimit : Bool) :
    Bool :=
  immovableTransaction || financialCommitmentExceedsTermOrAmount ||
    loanExceedsOutstandingBorrowingLimit

def policeSchoolGuaranteeOrAdvancePaidFromConsolidatedRevenueFund (governmentPaymentUnderSection39 :
    Bool) : Bool :=
  governmentPaymentUnderSection39

def policeSchoolTransferDutiesActInapplicable (schoolAcquisition stateDomainImmovable : Bool) :
    Bool :=
  schoolAcquisition && stateDomainImmovable

end QuebecLaw.Police
