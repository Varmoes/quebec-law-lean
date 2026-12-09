namespace QuebecLaw.Obligations

def article2398InsuranceContractFormed (insurerAcceptedClientApplication : Bool) : Bool :=
  insurerAcceptedClientApplication

structure Article2399PolicyParticulars where
  namesOfParties : Bool
  payeesNamedOrUndeterminedPayeesIdentifiable : Bool
  subjectAndAmountOfInsurance : Bool
  natureOfRisks : Bool
  coverageStartAndTerm : Bool
  premiumAmount : Bool
  premiumRate : Bool
  premiumDueDates : Bool
  deriving Repr

/-- The policy is the evidence of the contract. Both wording variants are exposed
for its required particulars, pending reconciliation of the premium wording. -/
def Article2399PolicyParticulars.satisfiesWording
    (facts : Article2399PolicyParticulars) (requireAmountAndRate : Bool) : Bool :=
  facts.namesOfParties && facts.payeesNamedOrUndeterminedPayeesIdentifiable &&
    facts.subjectAndAmountOfInsurance && facts.natureOfRisks && facts.coverageStartAndTerm &&
    facts.premiumDueDates &&
    (if requireAmountAndRate then facts.premiumAmount && facts.premiumRate
      else facts.premiumAmount || facts.premiumRate)

/-- Assumes non-marine insurance. -/
def article2400DeliveryRequirementsMet
    (policyDelivered writtenApplicationExists writtenApplicationCopyDelivered : Bool) : Bool :=
  policyDelivered && (!writtenApplicationExists || writtenApplicationCopyDelivered)

/-- Relates to the inconsistent particulars in a non-marine policy. -/
def article2400ApplicationPrevails
    (applicationAndPolicyInconsistent clientReceivedSeparateWrittenParticulars : Bool) : Bool :=
  applicationAndPolicyInconsistent && !clientReceivedSeparateWrittenParticulars

structure Article2401GroupDocuments where
  policyIssuedToClient : Bool
  certificatesDeliveredToClient : Bool
  clientDistributedCertificates : Bool
  deriving Repr

def Article2401GroupDocuments.distributionRequirementsMet
    (facts : Article2401GroupDocuments) : Bool :=
  facts.policyIssuedToClient && facts.certificatesDeliveredToClient &&
    facts.clientDistributedCertificates

def article2401MayExamineAndCopyPolicy (participantOrBeneficiary : Bool) : Bool :=
  participantOrBeneficiary

/-- The participant or beneficiary may select either inconsistent document
according to their interest. -/
def article2401MayChooseDocument
    (participantOrBeneficiary policyAndCertificateInconsistent : Bool) : Bool :=
  participantOrBeneficiary && policyAndCertificateInconsistent

inductive Article2402Clause where
  | generalReleaseOfInsurerForViolationOfLaw (violationIndictable : Bool)
  | assignmentOfClaimOnLoss (exceedsSubrogationRights : Bool)
  | other
  deriving Repr, DecidableEq

/-- Assumes non-marine insurance. -/
def Article2402Clause.deemedUnwritten : Article2402Clause → Bool
  | .generalReleaseOfInsurerForViolationOfLaw indictable => !indictable
  | .assignmentOfClaimOnLoss exceeds => exceeds
  | .other => false

/-- A special marine rule may supply an exception to the writing requirement. -/
def article2403InsurerBarredForLackOfWriting
    (statedInContractInWriting specialMarineRulePermitsInvocation : Bool) : Bool :=
  !statedInContractInWriting && !specialMarineRulePermitsInvocation

/-- Test for invoking an exclusion or coverage reduction in insurance of persons. -/
def article2404HeadingRequirementMet (clearlyIndicated appropriateHeading : Bool) : Bool :=
  clearlyIndicated && appropriateHeading

/-- Assumes an agreed change to a non-marine contract of insurance. -/
def article2405ChangeEvidencedByRider (riderAttachedToPolicy : Bool) : Bool :=
  riderAttachedToPolicy

/-- An increase in premiums alone is outside the special consent requirement. -/
def article2405SpecialConsentRequired
    (reducedInsurerLiability increasedInsuredObligationsOtherThanPremium : Bool) : Bool :=
  reducedInsurerLiability || increasedInsuredObligationsOtherThanPremium

/-- Assumes the changes are of the type requiring special consent and the insurer
has provided clear notice in a separate document. -/
def article2405RenewalAcceptancePresumed
    (atRenewal separateClearNoticeReceived : Bool) (elapsedDaysSinceReceipt : Nat) : Bool :=
  atRenewal && separateClearNoticeReceived && decide (30 ≤ elapsedDaysSinceReceipt)

def article2405AdverseChangeWrittenConsentMet
    (reducedInsurerLiability increasedInsuredObligationsOtherThanPremium
      policyholderConsentedInWriting : Bool) : Bool :=
  !article2405SpecialConsentRequired reducedInsurerLiability
    increasedInsuredObligationsOtherThanPremium || policyholderConsentedInWriting

/-- Concerns representations made by a group insurance participant. -/
def article2406CopyPrerequisiteMet (insurerFurnishedParticipantCopy : Bool) : Bool :=
  insurerFurnishedParticipantCopy

inductive Article2407MutualAssociationInstrument where
  | constitutingInstrument
  | bylaw (specificallyIndicatedInCertificate : Bool)
  | other
  deriving Repr, DecidableEq

def Article2407MutualAssociationInstrument.mayBeInvokedAgainstMember :
    Article2407MutualAssociationInstrument → Bool
  | .constitutingInstrument => true
  | .bylaw specificallyIndicated => specificallyIndicated
  | .other => false

def article2407EntitledToCurrentArticles (isMember : Bool) : Bool :=
  isMember

end QuebecLaw.Obligations
