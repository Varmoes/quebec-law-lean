namespace QuebecLaw.SchoolElections.Provisions451To525

/-- Verification of the applicable text, institution, matter and period. -/
structure Applicability where
  verified : Prop

/-- E-2.3, s. 221.3. The fine range is evaluated per sitting. -/
def unauthorizedSittingFine (scope : Applicability) (guiltyUnder21919 : Prop)
    (fineForSitting : Nat) : Prop :=
  scope.verified ∧ guiltyUnder21919 ∧ 50 ≤ fineForSitting ∧ fineForSitting ≤ 500

/-- E-2.3, s. 221.4. -/
def offense21920Fine (scope : Applicability) (guiltyUnder21920 : Prop)
    (fine : Nat) : Prop :=
  scope.verified ∧ guiltyUnder21920 ∧ 100 ≤ fine ∧ fine ≤ 500

/-- E-2.3, s. 222. Actual incitement and the statutory knowledge test. -/
def incitementLiabilityGate (scope : Applicability)
    (incitementByActOrOmission knewProbableAid shouldHaveKnownProbableAid : Prop) : Prop :=
  scope.verified ∧ incitementByActOrOmission ∧
    (knewProbableAid ∨ shouldHaveKnownProbableAid)

/-- E-2.3, s. 223. Evaluated for the particular offence attributed to the inducer. -/
def inducementLiabilityGate (scope : Applicability)
    (inducedByEncouragementAdviceOrOrder offenseResulted
      knewProbableCommission shouldHaveKnownProbableCommission : Prop) : Prop :=
  scope.verified ∧ inducedByEncouragementAdviceOrOrder ∧ offenseResulted ∧
    (knewProbableCommission ∨ shouldHaveKnownProbableCommission)

/-- E-2.3, s. 223.1. The judge's exceptional discretion requires both conditions. -/
def judicialExceptionGate (scope : Applicability)
    (offenseUnder2192FirstParagraph1 excessFollowingPermission excessFollowingCourtDecision
      nonpaymentFromGoodFaithError : Prop) : Prop :=
  scope.verified ∧ offenseUnder2192FirstParagraph1 ∧
    (excessFollowingPermission ∨ excessFollowingCourtDecision) ∧ nonpaymentFromGoodFaithError

/-- E-2.3, s. 223.1. Listed offences are classified subject to an actual qualifying ruling. -/
def corruptElectoralPractice (scope : Applicability)
    (enumeratedOffense qualifyingJudicialRulingExcludes : Prop) : Prop :=
  scope.verified ∧ enumeratedOffense ∧ ¬ qualifyingJudicialRulingExcludes

/-- E-2.3, s. 223.2. Anniversary dates are independently established calendar facts. -/
def electoralRightsLoss (scope : Applicability)
    (convictedOfCorruptPractice judgmentFinal onOrAfterFinality beforeFifthAnniversary : Prop) :
    Prop :=
  scope.verified ∧ convictedOfCorruptPractice ∧ judgmentFinal ∧
    onOrAfterFinality ∧ beforeFifthAnniversary

/-- E-2.3, s. 223.3. The exception concerns D-9.1.1, s. 18. -/
def chiefElectoralOfficerMayProsecute (scope : Applicability)
    (offenseUnderChapter : Prop) : Prop :=
  scope.verified ∧ offenseUnderChapter

/-- E-2.3, s. 223.4. The list for this exception is peculiar to this section. -/
def penalPrescriptionYears (extendedListOffense : Bool) : Nat :=
  if extendedListOffense then 10 else 5

/-- E-2.3, s. 223.4. Expiry on the computed anniversary is supplied by the caller. -/
def penalProceedingPrescribed (scope : Applicability) (offenseUnderChapter : Prop)
    (extendedListOffense : Bool) (elapsedAnniversaryYears : Nat) : Prop :=
  scope.verified ∧ offenseUnderChapter ∧
    penalPrescriptionYears extendedListOffense ≤ elapsedAnniversaryYears

/-- E-2.3, s. 223.5. The common chapter-level reporting core, with the mode agreed. -/
def publicProcurementReporting (scope : Applicability)
    (scheduleIListed chapterProceeding chapterFindingOfGuilt
      proceedingInformationSent findingInformationSent agreementModeUsed : Prop) : Prop :=
  scope.verified ∧
    ((scheduleIListed ∧ chapterProceeding) → proceedingInformationSent ∧ agreementModeUsed) ∧
    ((scheduleIListed ∧ chapterFindingOfGuilt) → findingInformationSent ∧ agreementModeUsed)

/-- E-2.3, s. 277. Historical deemed election or appointment. -/
def deemedSchoolCommissionerOrTrustee (historicalScope : Applicability)
    (inOfficeJuly1_1989 : Prop) : Prop :=
  historicalScope.verified ∧ inOfficeJuly1_1989

/-- E-2.3, s. 278. The destination is the corresponding provision of E-2.3. -/
def legacyReferenceRedirects (scope : Applicability)
    (referenceToI14 : Prop) (sectionNumber : Nat) : Prop :=
  scope.verified ∧ referenceToI14 ∧
    (sectionNumber = 48 ∨ sectionNumber = 49 ∨ (78 ≤ sectionNumber ∧ sectionNumber ≤ 168))

/-- E-2.3, s. 281. Minister named in the archived text. -/
def archivedEducationMinisterResponsible (scope : Applicability)
    (ministerOfEducationRecreationAndSports : Prop) : Prop :=
  scope.verified ∧ ministerOfEducationRecreationAndSports

/-- E-2.3, s. 282. The below-$100 condition is strict. -/
def requiredPersonalInformationIsPublic (scope : Applicability)
    (requiredOnPrescribedDocument onElectorList onRevisionApplication
      onCandidateReceipt excludedFromRequiredFinancialReport : Prop)
    (contributionCents : Nat) : Prop :=
  scope.verified ∧ requiredOnPrescribedDocument ∧ ¬ onElectorList ∧
    ¬ onRevisionApplication ∧
    ¬ (onCandidateReceipt ∧ contributionCents < 10000 ∧ excludedFromRequiredFinancialReport)

/-- E-2.3, s. 282. Selected restrictions on filing, correction and ballot access. -/
def electoralInformationSafeguards (scope : Applicability)
    (publicBodyFilesElectorListInformation correctionRequested correctionUnderAct
      ballotsAccessed accessUnderAct : Prop) : Prop :=
  scope.verified ∧ ¬ publicBodyFilesElectorListInformation ∧
    (correctionRequested → correctionUnderAct) ∧ (ballotsAccessed → accessUnderAct)

/-- E-2.3, s. 282.1. The centre's special use path does not grant disclosure. -/
def electoralListUseAndDisclosure (scope : Applicability)
    (isUse isCommunicationOrAllowsCommunication statutoryPurpose legallyEntitledRecipient
      englishCentreUsingWithinPowers adequateConfidentiality : Prop) : Prop :=
  scope.verified ∧
    (isUse → statutoryPurpose ∨ (englishCentreUsingWithinPowers ∧ adequateConfidentiality)) ∧
    (isCommunicationOrAllowsCommunication → statutoryPurpose ∧ legallyEntitledRecipient)

/-- E-2.3, s. 282.2. Agreement validity conditions modeled here for pilot use. -/
def testVotingMethodAgreement (scope : Applicability)
    (englishCentre agreementWithChiefElectoralOfficer describesMethods
      identifiesAffectedProvisions extendsToLaterPoll specifiesDuration : Prop) : Prop :=
  scope.verified ∧ englishCentre ∧ agreementWithChiefElectoralOfficer ∧
    describesMethods ∧ identifiesAffectedProvisions ∧ (extendsToLaterPoll → specifiesDuration)

/-- E-2.3, s. 282.3. The duty follows the poll with the test. -/
def pilotAssessmentReport (scope : Applicability)
    (pollWithTestConcluded reportSentToMinister reportSentToChiefElectoralOfficer : Prop) : Prop :=
  scope.verified ∧
    (pollWithTestConcluded → reportSentToMinister ∧ reportSentToChiefElectoralOfficer)

/-- E-2.3, s. 282.4. Report and tabling deadlines are assessed separately. -/
def electoralAnnualReport (scope : Applicability)
    (toAssemblyPresident precedingFiscalYear onOrBeforeSeptember30 : Prop) : Prop :=
  scope.verified ∧ toAssemblyPresident ∧ precedingFiscalYear ∧ onOrBeforeSeptember30

/-- E-2.3, s. 282.4. If out of session, the count starts at resumption. -/
def electoralAnnualReportTabling (scope : Applicability)
    (firstRelevantEventReached : Prop) (daysFromFirstRelevantEvent : Nat) : Prop :=
  scope.verified ∧ firstRelevantEventReached ∧ daysFromFirstRelevantEvent ≤ 30

end QuebecLaw.SchoolElections.Provisions451To525
