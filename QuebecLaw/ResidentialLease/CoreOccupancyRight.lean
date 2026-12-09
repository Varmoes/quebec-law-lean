namespace QuebecLaw.ResidentialLease

/-- Whether the personal right in art. 1936 bars eviction of a covered lessee. -/
def article1936BarsEviction (caseProvidedByLaw : Bool) : Bool :=
  !caseProvidedByLaw

theorem article1936_barsEviction_iff (caseProvidedByLaw : Bool) :
    article1936BarsEviction caseProvidedByLaw = true ↔ caseProvidedByLaw = false := by
  simp [article1936BarsEviction]

inductive LessorTitleChange where
  | voluntaryAlienation
  | forcedAlienation
  | extinctionOfLessorsTitle
  deriving Repr, DecidableEq

structure Article1937LeaseEffect where
  permitsResiliationByChangeAlone : Bool
  leaseContinues : Bool
  ordinaryRenewalRulesApply : Bool
  newLessorHasLeaseRightsAndObligations : Bool
  deriving Repr, DecidableEq

/-- The effects on a dwelling lease of each qualifying change under art. 1937. -/
def article1937LeaseEffect (_change : LessorTitleChange) : Article1937LeaseEffect :=
  { permitsResiliationByChangeAlone := false
    leaseContinues := true
    ordinaryRenewalRulesApply := true
    newLessorHasLeaseRightsAndObligations := true }

theorem article1937_titleChangeDoesNotEndLease (change : LessorTitleChange) :
    (article1937LeaseEffect change).permitsResiliationByChangeAlone = false ∧
      (article1937LeaseEffect change).leaseContinues = true :=
  ⟨rfl, rfl⟩

end QuebecLaw.ResidentialLease
