import QuebecLaw.PrivateInternationalLaw.GeneralAndPersonalJurisdiction

namespace QuebecLaw.PrivateInternationalLaw

example : article3134DefaultQuebecJurisdiction true true = true := rfl
example : article3134DefaultQuebecJurisdiction false true = false := rfl
example : article3135AuthorityMayDeclineJurisdiction true true true true = true := rfl
example : article3135AuthorityMayDeclineJurisdiction true false true true = false := rfl
example : article3136AuthorityMayHearDespiteNoOrdinaryJurisdiction true true false true = true :=
  rfl
example : article3136AuthorityMayHearDespiteNoOrdinaryJurisdiction true false true true = false :=
  rfl

example : Article3137StayFacts.authorityMayStay ⟨true, true, true, .alreadyPending true⟩ =
    true := rfl
example : Article3137StayFacts.authorityMayStay ⟨true, true, true, .alreadyPending false⟩ =
    false := rfl
example : Article3137StayFacts.authorityMayStay ⟨true, true, true, .alreadyDecided true⟩ =
    true := rfl
example : Article3137StayFacts.authorityMayStay ⟨true, true, false, .alreadyDecided true⟩ =
    false := rfl

example : Article3138Measure.provisional.withinStatutoryScope = true := by decide
example : Article3138Measure.other.withinStatutoryScope = false := by decide
example : Article3139Demand.crossDemand.quebecJurisdictionFromPrincipal true = true :=
  by decide
example : Article3139Demand.incidental.quebecJurisdictionFromPrincipal false = false :=
  by decide
example : article3140AuthorityMayTakeProtectionMeasure true false true true = true := rfl
example : article3140AuthorityMayTakeProtectionMeasure true true false true = false := rfl

example : article3141QuebecJurisdiction true true = true := rfl
example : article3141QuebecJurisdiction false true = false := rfl
example : article3142CustodyJurisdiction false = false := rfl
example : Article3143SupportMatter.supportAction.quebecJurisdiction true = true := rfl
example : Article3143SupportMatter.quebecJurisdiction (.foreignSupportJudgmentReview false)
    true = false := rfl
example : Article3144UnionMatter.civilUnionDissolution.quebecJurisdiction false true =
    true := by decide
example : Article3144UnionMatter.marriageNullity.quebecJurisdiction false false =
    false := by decide
example : Article3144UnionMatter.other.quebecJurisdiction true true = false := by decide
example : Article3145UnionEffects.parentalUnion.quebecJurisdiction true = true := rfl
example : Article3145UnionEffects.civilUnion.quebecJurisdiction false = false := rfl
example : article3146SeparationJurisdiction true = true := rfl
example : Article3147Matter.quebecJurisdiction (.adoption true) false = true := rfl
example : Article3147Matter.quebecJurisdiction (.filiation false) true = true := rfl
example : Article3147Matter.quebecJurisdiction (.filiation false) false = false := rfl

end QuebecLaw.PrivateInternationalLaw
