namespace QuebecLaw.ThreatenedSpecies.Provisions037To071

/-- E-12.01, s. 39. Government may prescribe cases and manner of habitat indication. -/
def governmentMayPrescribeHabitatNoticeRules (regulationSetsCasesOrMannerOfHabitatIndication : Prop) : Prop :=
  regulationSetsCasesOrMannerOfHabitatIndication

/-- E-12.01, s. 39.1. Penalty amount for failure or lateness in required transmission. -/
def documentDefaultAdministrativePenaltyMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 250 else 1000)

/-- E-12.01, s. 39.2. Penalty amount for breach of authorization condition. -/
def authorizationConditionAdministrativePenaltyMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 500 else 2500)

/-- E-12.01, s. 39.3. Penalty amount for missing authorization or erroneous information or incomplete document. -/
def authorizationOrInaccurateInformationPenaltyMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 1000 else 5000)

/-- E-12.01, s. 39.4. Penalty amount for prohibited activity or ministerial order breach. -/
def prohibitedActivityOrOrderBreachPenaltyMatches (naturalPerson : Bool) (dollars : Nat) : Prop :=
  dollars = (if naturalPerson then 2000 else 10000)

/-- E-12.01, s. 39.5. M-11.6 Chapter III governs qualifying administrative penalties. -/
def environmentalAdministrativePenaltyChapterApplies (penaltyForFailureUnderActOrRegulations : Prop) : Prop :=
  penaltyForFailureUnderActOrRegulations

/-- E-12.01, s. 40. Fine bounds for refusal, neglect or lateness in required transmission. -/
def documentOffenceFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 1000 ≤ dollars ∧ dollars ≤ 100000 else 3000 ≤ dollars ∧ dollars ≤ 600000

/-- E-12.01, s. 41. Fine bounds for authorization-condition breach. -/
def authorizationBreachFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 2500 ≤ dollars ∧ dollars ≤ 250000 else 7500 ≤ dollars ∧ dollars ≤ 1500000

/-- E-12.01, s. 42. Fine bounds for missing authorization or false or misleading information. -/
def authorizationOrFalseInformationFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 5000 ≤ dollars ∧ dollars ≤ 500000 else 15000 ≤ dollars ∧ dollars ≤ 3000000

/-- E-12.01, s. 43. Fine bounds for prohibited activity, order breach or hindering enforcement. -/
def prohibitedActivityOrEnforcementFineWithinBounds (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 10000 ≤ dollars ∧ dollars ≤ 1000000 else 30000 ≤ dollars ∧ dollars ≤ 6000000

/-- E-12.01, s. 44. M-11.6 Chapter V applies to division and regulated penal provisions. -/
def environmentalPenalChapterApplies (coveredDivisionOffence penalProvisionByRegulation : Prop) : Prop :=
  coveredDivisionOffence ∨ penalProvisionByRegulation

/-- E-12.01, s. 45. Private owner notification can be actual or through prior registered notice. -/
def ownerPriorNotificationGateSatisfied (actualPriorNotification acquiredOwnershipAfterNoticeRegistered : Prop) : Prop :=
  actualPriorNotification ∨ acquiredOwnershipAfterNoticeRegistered

/-- E-12.01, s. 46. Notice prerequisite for covered offences where habitat indication is prescribed. -/
def indicatedHabitatNoticeGateSatisfied (indicatedInRegulatoryManner priorNotification : Prop) : Prop :=
  indicatedInRegulatoryManner ∨ priorNotification

/-- E-12.01, s. 49. Municipal prosecution for covered sections 40–43 offences involving agreed activities. -/
def municipalProsecutionAvailable (municipalityPartyToSection26Agreement activityCoveredByAgreement : Prop) (offenceSection : Nat) : Prop :=
  municipalityPartyToSection26Agreement ∧ activityCoveredByAgreement ∧ 40 ≤ offenceSection ∧ offenceSection ≤ 43

/-- E-12.01, s. 49.1. M-11.6 Chapter VI applies to ministerial claims. -/
def environmentalClaimsChapterApplies (ministerClaimsAmountOwedUnderActOrRegulations : Prop) : Prop :=
  ministerClaimsAmountOwedUnderActOrRegulations

/-- E-12.01, s. 57. Wildlife administration allocation with 2024 order assigning the corresponding functions. -/
def wildlifeMinisterialAssignmentApplies (protectionOrManagementOfWildlifeSpeciesOrHabitats : Prop) : Prop :=
  protectionOrManagementOfWildlifeSpeciesOrHabitats

/-- E-12.01, s. 58. Maps each commencement trigger to its designated C-61.1 provision. -/
def dependentCommencementReferenceMatches (sourceSection wildlifeActSection : String) : Prop :=
  (sourceSection = "52" ∧ wildlifeActSection = "128.3") ∨ (sourceSection = "53" ∧ wildlifeActSection = "128.4") ∨ (sourceSection = "56" ∧ wildlifeActSection = "171.2")

end QuebecLaw.ThreatenedSpecies.Provisions037To071
