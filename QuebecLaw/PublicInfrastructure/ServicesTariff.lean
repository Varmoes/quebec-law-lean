namespace QuebecLaw.PublicInfrastructure.ServicesTariff

/-- The French identification notice records continued application of section 17
    pending amendment, replacement or repeal. That continuation requires verification. -/
def section17Applies (formerEditionApplies continuedApplicationVerified : Prop) : Prop :=
  formerEditionApplies ∨ continuedApplicationVerified

inductive Injury
  | bodily | material
  deriving DecidableEq

/-- Section 17, first paragraph. This models the general client rule and the
    stated exception for injury to the Société from its own services. The separate
    allocation of material damage to an immovable is modeled below. -/
def generalClientResponsibility (sectionApplies occurredInOrAtImmovable
    sufferedBySociete resultsFromSocieteServices : Prop) : Prop :=
  sectionApplies ∧ occurredInOrAtImmovable ∧
    ¬ (sufferedBySociete ∧ resultsFromSocieteServices)

/-- Section 17, second paragraph, assigns the Société sole responsibility for
    material damage to an immovable resulting from its services. -/
def societeSoleResponsibility (sectionApplies damageToImmovable
    resultsFromSocieteServices : Prop) (injury : Injury) : Prop :=
  sectionApplies ∧ damageToImmovable ∧ resultsFromSocieteServices ∧ injury = .material

def immediateWrittenNoticeRequired (sectionApplies occurredInOrAtImmovable : Prop) : Prop :=
  sectionApplies ∧ occurredInOrAtImmovable

end QuebecLaw.PublicInfrastructure.ServicesTariff
