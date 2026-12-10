/-! Partial models for F-5 archive positions 1–59. -/

namespace QuebecLaw.WorkforceQualifications.Provisions001To059

/-- Section 47. Separate doubling for corporate and subsequent offences. -/
def fineMultiplier (legalPerson subsequentOffence : Bool) : Nat :=
  (if legalPerson then 2 else 1) * (if subsequentOffence then 2 else 1)

/-- Section 1. Adult and apprentice definitions. -/
def adult (applies : Prop) (onLabourMarket : Prop) (age : Nat) : Prop :=
  applies ∧ (onLabourMarket ∧ age ≥ 16)

/-- Section 1. Adult and apprentice definitions. -/
def apprentice (applies : Prop) (isAdult regulatedMinistryEnrollment programEnrollment learningUnderApprovedProgram : Prop) : Prop :=
  applies ∧ (isAdult ∧ (regulatedMinistryEnrollment ∨ programEnrollment) ∧ learningUnderApprovedProgram)

/-- Section 29.1. Minister's power for unregulated trades and publication duty where certification is required. -/
def vocationalProgramAuthority (applies : Prop) (tradeOrVocation unregulatedUnderAct : Prop) : Prop :=
  applies ∧ (tradeOrVocation ∧ unregulatedUnderAct)

/-- Section 29.1. Minister's power for unregulated trades and publication duty where certification is required. -/
def programPublicationRequired (applies : Prop) (programEstablished qualificationCertificateRequiredByActOrRegulation : Prop) : Prop :=
  applies ∧ (programEstablished ∧ qualificationCertificateRequiredByActOrRegulation)

/-- Section 29.2. Minister may administer Red Seal exams for designated trades. -/
def redSealExamAuthority (applies : Prop) (designatedTrade : Prop) : Prop :=
  applies ∧ (designatedTrade)

/-- Section 30. Qualification regulation authority and intergovernmental agreement exception to specified Regulations Act rules. -/
def mandatoryCertificateRegulationAuthority (applies : Prop) (governmentRegulation consistentWithAct specifiedTradeOrVocation : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ consistentWithAct ∧ specifiedTradeOrVocation)

/-- Section 30. Qualification regulation authority and intergovernmental agreement exception to specified Regulations Act rules. -/
def exemptFromRegulationsActSections8And17 (applies : Prop) (regulationFacilitatesIntergovernmentalAgreement : Prop) : Prop :=
  applies ∧ (regulationFacilitatesIntergovernmentalAgreement)

/-- Section 31. Draft publication triggers and 30-day objection period. -/
def draftPublicationRequired (applies : Prop) (regulationUnder30aThroughD : Prop) : Prop :=
  applies ∧ (regulationUnder30aThroughD)

/-- Section 31. Draft publication triggers and 30-day objection period. -/
def objectionWithinNoticePeriod (applies : Prop) (daysAfterNotice : Nat) : Prop :=
  applies ∧ (daysAfterNotice ≤ 30)

/-- Section 32. Commencement on Gazette publication or valid later date. -/
def regulatoryCommencement (gazettePublication laterDateFixed : Nat) : Nat :=
  max gazettePublication laterDateFixed

/-- Section 41. Examining boards and specific-purpose advisory committees. -/
def ministerMayEstablishBoardOrCommittee (applies : Prop) (examiningBoard advisoryCommitteeForSpecificPurpose : Prop) : Prop :=
  applies ∧ (examiningBoard ∨ advisoryCommitteeForSpecificPurpose)

/-- Section 41.1. Contestation before Administrative Labour Tribunal. -/
def tribunalContestAvailable (applies : Prop) (aggrieved decisionUnderSection30Regulation regulationProvidesRemedy : Prop) : Prop :=
  applies ∧ (aggrieved ∧ decisionUnderSection30Regulation ∧ regulationProvidesRemedy)

/-- Section 42. Statutory prohibition where the relevant certificate is missing. -/
def employmentOrTradeProhibited (applies : Prop) (tradeUnder30b coveredEmployeeOrEmployerOrSelfEmployed absentRequiredCertificate : Prop) : Prop :=
  applies ∧ (tradeUnder30b ∧ coveredEmployeeOrEmployerOrSelfEmployed ∧ absentRequiredCertificate)

/-- Section 43. Specified bodies cooperate and report on joint request. -/
def cooperationAndReportRequired (applies : Prop) (listedBody jointMinisterialRequest : Prop) : Prop :=
  applies ∧ (listedBody ∧ jointMinisterialRequest)

/-- Section 44. Government authorization for ministerial agreements with public counterparts. -/
def ministerMayMakeTrainingAgreement (applies : Prop) (governmentAuthorization eligibleGovernmentOrDependentBody workforceTrainingAndQualificationPurpose : Prop) : Prop :=
  applies ∧ (governmentAuthorization ∧ eligibleGovernmentOrDependentBody ∧ workforceTrainingAndQualificationPurpose)

/-- Section 45.1. Written delegation within statutory and granted scope. -/
def delegationCoversPower (applies : Prop) (writtenMinisterialAuthorization powerConferredByAct withinDelegatedScope : Prop) : Prop :=
  applies ∧ (writtenMinisterialAuthorization ∧ powerConferredByAct ∧ withinDelegatedScope)

/-- Section 47. Daily or part-day fine range with separate doubling for legal persons and subsequent offences. -/
def dailyFineInRange (applies : Prop) (establishedOffence : Prop) (legalPerson subsequentOffence : Bool) (dollars : Nat) : Prop :=
  applies ∧ (establishedOffence ∧ 325 * fineMultiplier legalPerson subsequentOffence ≤ dollars ∧ dollars ≤ 700 * fineMultiplier legalPerson subsequentOffence)

/-- Section 50. Evidence exclusion protecting informant identity and fact of action on information. -/
def proofExcluded (applies : Prop) (identifiesInformant provesInquiryOrProsecutionFollowedInformation : Prop) : Prop :=
  applies ∧ (identifiesInformant ∨ provesInquiryOrProsecutionFollowedInformation)

/-- Section 51. Original tenor proven by certified copy or extract. -/
def certifiedCopyProvesTenor (applies : Prop) (prosecutionUnderAct originalHeldByMinister certifiedTrueCopyOrExtract : Prop) : Prop :=
  applies ∧ (prosecutionUnderAct ∧ originalHeldByMinister ∧ certifiedTrueCopyOrExtract)

/-- Section 51.1. One year from awareness, subject to five-year outer limit from commission. -/
def withinFalseDocumentLimitation (applies : Prop) (section47eOffence withinYearOfAwareness noMoreThanFiveYearsSinceOffence : Prop) : Prop :=
  applies ∧ (section47eOffence ∧ withinYearOfAwareness ∧ noMoreThanFiveYearsSinceOffence)

/-- Section 52. Civil recovery of statutory or regulatory duties in addition to penal process. -/
def civilRecoveryAvailable (applies : Prop) (dutiesPayableUnderActAndRegulations : Prop) : Prop :=
  applies ∧ (dutiesPayableUnderActAndRegulations)

/-- Section 53. Statutory minister responsible for the Act. -/
def responsibleMinister : String :=
  "Minister of Employment and Social Solidarity"

end QuebecLaw.WorkforceQualifications.Provisions001To059
