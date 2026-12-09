namespace QuebecLaw.ResidentialLease

inductive DwellingLeaseNoticePurpose where
  | lessorSeekingAccess
  | other
  deriving Repr, DecidableEq

structure Article1898NoticeFacts where
  written : Bool
  sentToApplicableAddress : Bool
  sameLanguageAsLease : Bool
  conformsToRegulatoryRules : Bool
  giverProvedNoInjuryToCourt : Bool
  deriving Repr

/--
The art. 1898 formalities do not apply to the lessor's access notice.
For other notices the caller assesses the applicable address, including a
new address communicated after conclusion of the lease, and regulatory conformity.
-/
def Article1898NoticeFacts.passesFormalityRule (facts : Article1898NoticeFacts)
    (purpose : DwellingLeaseNoticePurpose) : Bool :=
  match purpose with
  | .lessorSeekingAccess => true
  | .other =>
    (facts.written && facts.sentToApplicableAddress && facts.sameLanguageAsLease &&
      facts.conformsToRegulatoryRules) || facts.giverProvedNoInjuryToCourt

inductive Article1899LessorAct where
  | refusesToEnterLease
  | refusesToMaintainRights
  | imposesMoreOnerousConditions
  deriving Repr, DecidableEq

inductive Article1899SoleReason where
  | pregnancyOrChildren
  | exerciseOfCoveredRight
  | otherReasonOrNotSoleReason
  deriving Repr, DecidableEq

/-- Checks the scope of the art. 1899 prohibition, not an award of damages. -/
def article1899Prohibits (act : Article1899LessorAct) (reason : Article1899SoleReason)
    (refusalWarrantedByDwellingSize : Bool) : Bool :=
  match reason with
  | .exerciseOfCoveredRight => true
  | .otherReasonOrNotSoleReason => false
  | .pregnancyOrChildren =>
    match act with
    | .imposesMoreOnerousConditions => true
    | .refusesToEnterLease | .refusesToMaintainRights => !refusalWarrantedByDwellingSize

inductive DwellingLeaseClauseUnderArticle1900 where
  | limitsOrExemptsLessorLiability
  | imposesLesseeLiabilityWithoutFault
  | changesRightsBecauseOfMoreOccupants (warrantedByDwellingSize : Bool)
  | limitsChoiceOfSupplierOrTerms
  | other
  deriving Repr, DecidableEq

def DwellingLeaseClauseUnderArticle1900.withoutEffect
    (clause : DwellingLeaseClauseUnderArticle1900) : Bool :=
  match clause with
  | .limitsOrExemptsLessorLiability | .imposesLesseeLiabilityWithoutFault
  | .limitsChoiceOfSupplierOrTerms => true
  | .changesRightsBecauseOfMoreOccupants warranted => !warranted
  | .other => false

structure Article1901ClauseFacts where
  penaltyInCents : Option Nat
  lessorActualInjuryInCents : Nat
  imposesUnreasonableLesseeObligation : Bool
  deriving Repr

/-- An abusive clause is null or its resulting obligation may be reduced. -/
def Article1901ClauseFacts.isAbusive (facts : Article1901ClauseFacts) : Bool :=
  (facts.penaltyInCents.any fun penalty => decide (facts.lessorActualInjuryInCents < penalty)) ||
    facts.imposesUnreasonableLesseeObligation

/-- A lessee affected by this harassment may seek punitive damages under art. 1902. -/
def article1902ProhibitsHarassment (harassmentEstablished restrictsPeaceableEnjoyment
    inducesDeparture : Bool) : Bool :=
  harassmentEstablished && (restrictsPeaceableEnjoyment || inducesDeparture)

end QuebecLaw.ResidentialLease
