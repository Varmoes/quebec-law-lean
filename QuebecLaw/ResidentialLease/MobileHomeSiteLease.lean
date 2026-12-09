namespace QuebecLaw.ResidentialLease

/-- Delivery and maintenance in conformity with statutory land-use standards form part of the lease. -/
def article1996SiteObligationsMet (deliveredInConformity maintainedInConformity : Bool) : Bool :=
  deliveredInConformity && maintainedInConformity

theorem article1996_obligations_iff (delivered maintained : Bool) :
    article1996SiteObligationsMet delivered maintained = true ↔
      delivered = true ∧ maintained = true := by
  simp [article1996SiteObligationsMet]

/-- Article 1997 bars a lessor from requiring that the lessor perform the move. -/
def article1997MoveRequirementBarred (requiresLessorToMoveHome : Bool) : Bool :=
  requiresLessorToMoveHome

structure MobileHomeLessorRestrictions where
  restrictsChoiceOfReplacementHome : Bool
  restrictsAlienationOrLease : Bool
  requiresActingAsMandatary : Bool
  requiresSelectingMandatary : Bool
  deriving Repr

/-- The mandate fields concern the lessee's alienation or lease of the mobile home. -/
def MobileHomeLessorRestrictions.violatesArticle1998 (facts : MobileHomeLessorRestrictions) : Bool :=
  facts.restrictsChoiceOfReplacementHome || facts.restrictsAlienationOrLease ||
    facts.requiresActingAsMandatary || facts.requiresSelectingMandatary

/-- Alienation triggers immediate notice to the lessor of the land. -/
def article1998AlienationNoticeObligationMet (homeAlienated immediatelyNotifiedLessor : Bool) :
    Bool :=
  !homeAlienated || immediatelyNotifiedLessor

/--
Article 1999 bars a demand for money made by reason of alienation or lease
unless the lessor acts as the lessee's mandatary for that transaction.
-/
def article1999MoneyDemandBarred (demandedBecauseOfAlienationOrLease
    lessorActsAsLesseeMandataryForTransaction : Bool) : Bool :=
  demandedBecauseOfAlienationOrLease && !lessorActsAsLesseeMandataryForTransaction

theorem article1999_demandBarred_iff (demanded mandatary : Bool) :
    article1999MoneyDemandBarred demanded mandatary = true ↔
      demanded = true ∧ mandatary = false := by
  simp [article1999MoneyDemandBarred]

/--
For an acquired mobile home on leased land, determine the effect of
notifying the lessor of an intention to leave within one month of acquisition.
-/
def article2000AcquirerBecomesSiteLessee (timelyNoticeOfIntentionToLeave : Bool) : Bool :=
  !timelyNoticeOfIntentionToLeave

end QuebecLaw.ResidentialLease
