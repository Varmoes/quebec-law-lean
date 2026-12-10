namespace QuebecLaw.FinancialSector.FundEligibilityHistorical

inductive Version where
  | originalText
  | amended2006Baseline
  deriving DecidableEq

inductive Edition where
  | french
  | english

inductive FilingRecipient where
  | secretaryOfFundBoard
  | authority
  deriving DecidableEq

inductive ExtensionDecisionMaker where
  | fundBoard
  | authority
  deriving DecidableEq

inductive EvidenceRequester where
  | fundSecretary
  | fundDirector
  | authority
  | other
  deriving DecidableEq

/-- Section 9 and the 2005 amendment commencement date. Dates use Gregorian YYYYMMDD. -/
def originalCommencement : Nat := 19991001
def amendmentCommencement : Nat := 20060101
def replacementAmendmentCommencement : Nat := 20260604

/-- Text windows from the Gazette and AMF baseline. Transitional applicability is verified separately. -/
def enactmentWindow (date : Nat) : Version → Prop
  | .originalText => originalCommencement ≤ date ∧ date < amendmentCommencement
  | .amended2006Baseline => amendmentCommencement ≤ date ∧
      date < replacementAmendmentCommencement

def verifiedHistoricalVersionApplies (version : Version) (date : Nat)
    (applicabilityIndependentlyVerified : Prop) : Prop :=
  enactmentWindow date version ∧ applicabilityIndependentlyVerified

/-- Section 1. The amendment moves filing from the board secretary to the Authority. -/
def prescribedFilingRecipient : Version → FilingRecipient
  | .originalText => .secretaryOfFundBoard
  | .amended2006Baseline => .authority

def filedClaimFormCompliant (version : Version) (recipient : FilingRecipient)
    (written factsStated identifiesRelevantFirmOrRepresentative amountStated sworn : Prop) :
    Prop :=
  written ∧ factsStated ∧ identifiesRelevantFirmOrRepresentative ∧ amountStated ∧ sworn ∧
    recipient = prescribedFilingRecipient version

/-- Section 2. Determine the one-year deadline from knowledge of qualifying conduct. -/
def claimWithinOrdinaryTime (awareOfSection274Conduct filedWithinOneYearAfterAwareness : Prop) :
    Prop :=
  awareOfSection274Conduct ∧ filedWithinOneYearAfterAwareness

/-- Section 3. The 2005 amendment changes the actor without changing the extension test. -/
def prescribedExtensionDecisionMaker : Version → ExtensionDecisionMaker
  | .originalText => .fundBoard
  | .amended2006Baseline => .authority

def extensionGroundEstablished (claimantShowsUnableToFileInTime reasonsBeyondControl : Prop) :
    Prop :=
  claimantShowsUnableToFileInTime ∧ reasonsBeyondControl

inductive ExtensionWording where
  | directsExtension
  | permitsExtension
  deriving DecidableEq

/-- Both historical texts retain the differences in the official language editions. -/
def extensionWording : Edition → ExtensionWording
  | .french => .directsExtension
  | .english => .permitsExtension

/-- Section 4. A qualifying committee decision itself constitutes a section 1 claim. -/
def disciplinaryDecisionConstitutesClaim (section352CommitteeDecision recommendsCompensation
    timelySection336Complaint : Prop) : Prop :=
  section352CommitteeDecision ∧ recommendsCompensation ∧ timelySection336Complaint

inductive ClaimantClass where
  | insurer
  | depositInstitution
  | trustCompany
  | otherFinancialInstitution
  | regulatedSecuritiesDealerOrAdviser
  | mutualFund
  | firmIndependentRepresentativeOrPartnership
  | representative
  | other
  deriving DecidableEq

/-- Section 5. Listed classes may still claim as actual or counterfactual clients. -/
def claimantClassBar (claimant : ClaimantClass) (clientOrWouldBeClientButForMisconduct : Prop) :
    Prop :=
  claimant ≠ .other ∧ ¬ clientOrWouldBeClientButForMisconduct

/-- Section 6. A qualifying request triggers provision of documents and relevant evidence. -/
def evidenceRequesterAuthorized (version : Version) (requester : EvidenceRequester) : Prop :=
  match version with
  | .originalText => requester = .fundSecretary ∨ requester = .fundDirector
  | .amended2006Baseline => requester = .authority

def evidenceProductionDutyMet (authorizedRequest coveredPerson
    providesClaimDetailsDocumentsAndRelevantEvidence : Prop) : Prop :=
  (authorizedRequest ∧ coveredPerson) → providesClaimDetailsDocumentsAndRelevantEvidence

/-- Section 7. Earlier determination of eligibility bars a repeat claim. -/
def repeatClaimBar (fundPreviouslyDeterminedEligibility : Prop) : Prop :=
  fundPreviouslyDeterminedEligibility

/-- Section 8. Statutory maximum per claim, in Canadian cents. -/
def compensationWithinHistoricalCap (compensationCents : Nat) : Prop :=
  compensationCents ≤ 20000000

end QuebecLaw.FinancialSector.FundEligibilityHistorical
