namespace QuebecLaw.ResidentialLease

/-- The lessor's counterfactual allocation decision absent the lessee's misrepresentation. -/
inductive AllocationWithoutMisrepresentation where
  | sameConditions
  | differentConditions
  | wouldNotAllocate
  deriving Repr, DecidableEq

/--
Article 1988 provides grounds for the lessor to seek resiliation or a change
to lease conditions within two months after learning of the misrepresentation.
Timeliness and the causal connection to allocation are classified inputs.
-/
def article1988MayApply (allocatedFollowingMisrepresentation timelyApplication : Bool)
    (withoutMisrepresentation : AllocationWithoutMisrepresentation) : Bool :=
  allocatedFollowingMisrepresentation && timelyApplication &&
    match withoutMisrepresentation with
    | .sameConditions => false
    | .differentConditions | .wouldNotAllocate => true

theorem article1988_sameConditionsBarsApplication (allocated timely : Bool) :
    article1988MayApply allocated timely .sameConditions = false := by
  simp [article1988MayApply]

/-- Under art. 1989, a lessee in the wrong category may request re-entry on the list. -/
def article1989MayRequestReentry (occupiesDifferentCategory : Bool) : Bool :=
  occupiesDifferentCategory

inductive ReentryDecision where
  | refused
  | enteredForWrongCategory
  | enteredForEntitledCategory
  deriving Repr, DecidableEq

inductive ReentryContestAnchor where
  | noticeOfRefusalReceived
  | allocationOfDwelling
  deriving Repr, DecidableEq

/-- The anchor of the one-month contest period following an adverse re-entry decision. -/
def ReentryDecision.article1989ContestAnchor (decision : ReentryDecision) :
    Option ReentryContestAnchor :=
  match decision with
  | .refused => some .noticeOfRefusalReceived
  | .enteredForWrongCategory => some .allocationOfDwelling
  | .enteredForEntitledCategory => none

/-- The three-month notice and suitability of the proposed dwelling are classified inputs. -/
def article1990MayRelocate (occupiesDifferentCategory proposedDwellingAppropriate
    gaveThreeMonthsNotice : Bool) : Bool :=
  occupiesDifferentCategory && proposedDwellingAppropriate && gaveThreeMonthsNotice

theorem article1990_mayRelocate_iff (different appropriate notice : Bool) :
    article1990MayRelocate different appropriate notice = true ↔
      different = true ∧ appropriate = true ∧ notice = true := by
  simp [article1990MayRelocate, and_assoc]

/-- The review period in art. 1990 runs from receipt of the relocation notice. -/
def article1990MaySeekReviewWithinMonth (relocationNoticeReceived
    applicationWithinMonthOfReceipt : Bool) : Bool :=
  relocationNoticeReceived && applicationWithinMonthOfReceipt

end QuebecLaw.ResidentialLease
