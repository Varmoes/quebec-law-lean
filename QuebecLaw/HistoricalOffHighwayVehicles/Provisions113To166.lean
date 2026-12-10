namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions113To166

/-- The archived version must govern the alleged event. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

def historicalFineInRange (context : ArchivedContext) (offenceEstablished : Prop)
    (minimum maximum dollars : Nat) : Prop :=
  context.applicableVersionVerified ∧ offenceEstablished ∧ minimum ≤ dollars ∧ dollars ≤ maximum

/-- Section 54 distinguishes two offence groups. -/
def equipmentModificationFine (context : ArchivedContext) (offenceEstablished
    higherMinimumGroup : Prop) (dollars : Nat) : Prop :=
  (higherMinimumGroup ∧ historicalFineInRange context offenceEstablished 550 1100 dollars) ∨
    (¬ higherMinimumGroup ∧ historicalFineInRange context offenceEstablished 275 1100 dollars)

inductive DriverCategory
  | offHighway | road | other

/-- Section 55.3. The three classes have distinct fine ranges. -/
def section14_7Fine (context : ArchivedContext) (offenceEstablished : Prop)
    (category : DriverCategory) (dollars : Nat) : Prop :=
  match category with
  | .offHighway => historicalFineInRange context offenceEstablished 125 250 dollars
  | .road => historicalFineInRange context offenceEstablished 250 500 dollars
  | .other => historicalFineInRange context offenceEstablished 75 150 dollars

/-- Section 55.5. Determine the person's age in completed years. -/
def sections21_6Or21_7Fine (context : ArchivedContext) (offenceEstablished : Prop)
    (age dollars : Nat) : Prop :=
  (18 ≤ age ∧ historicalFineInRange context offenceEstablished 150 300 dollars) ∨
    (16 ≤ age ∧ age < 18 ∧ historicalFineInRange context offenceEstablished 100 100 dollars)

/-- Section 59.1. The rate applies to each statutory 5 km/h unit.
    The application to an incomplete unit is left to the caller. -/
def speedingRate (excessKmPerHour : Nat) : Option Nat :=
  if excessKmPerHour = 0 then none
  else if excessKmPerHour ≤ 20 then some 15
  else if excessKmPerHour ≤ 30 then some 20
  else if excessKmPerHour ≤ 45 then some 25
  else if excessKmPerHour ≤ 60 then some 30
  else some 35

def historicalSpeedingFine (context : ArchivedContext) (excessKmPerHour qualifyingUnits dollars : Nat) :
    Prop :=
  context.applicableVersionVerified ∧
    ∃ rate, speedingRate excessKmPerHour = some rate ∧ dollars = 30 + rate * qualifyingUnits

/-- Section 67. The source offence is within ss. 50–66. -/
def repeatFineMatches (context : ArchivedContext)
    (offenceWithinStatutoryRange repeatOffence : Prop) (base total : Nat) : Prop :=
  context.applicableVersionVerified ∧ offenceWithinStatutoryRange ∧ repeatOffence ∧ total = 2 * base

/-- Section 50. Owner liability for noncompliance with ss. 2, 2.0.1, 7 or 21.10. -/
def ownerVehicleNoncomplianceFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 51. Owner liability for towing a sleigh or trailer not conforming to ss. 3, 4 or 7. -/
def ownerTowedEquipmentNoncomplianceFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 52. Operator offence under s. 20 para. 2, ss. 22, 28 or 28.1 or equipment under s. 29 para. 1. -/
def operatorOperationOrEquipmentFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 75 150 dollars

/-- Section 53. Offence under regulatory provisions designated by s. 46 para. 1 subpara. 15. -/
def regulatoryContraventionFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 55. Operator contravention under the sections and regulatory provisions enumerated by s. 55. -/
def operatorListedContraventionFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 55.1. Private-land use without the required consent, including owner permission or toleration. -/
def unauthorizedPrivateLandFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 450 900 dollars

/-- Section 55.2. Contravention of s. 14.4 or 14.5 para. 1. -/
def section14_4Or14_5Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 325 650 dollars

/-- Section 55.4. Nonconforming single-seat snowmobile carrying a passenger. -/
def singleSeatSnowmobileOwnerFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 56. Violation of s. 23 para. 1 or ss. 24, 26, 33 or 34. -/
def listedSection56ContraventionFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 150 300 dollars

/-- Section 56.1. Offer or rental under 30 days above the prescribed engine power. -/
def shortRentalPowerNoncomplianceFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 250 500 dollars

/-- Section 56.2. Violation of s. 23.1. -/
def section23_1Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 1000 3000 dollars

/-- Section 57. Owner violation of s. 19. -/
def section19OwnerFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 375 750 dollars

/-- Section 58. Offence for obstruction of peace or trail security officers by the means enumerated in s. 58. -/
def inspectorObstructionFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 375 750 dollars

/-- Section 58.1. Violation of s. 23 para. 2, s. 29 para. 2 or s. 38 para. 1 subpara. 3. -/
def operatorListedDutyFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 375 750 dollars

/-- Section 58.2. Minor violation of s. 18 para. 1 or 2 or s. 18.1. -/
def minorListedContraventionFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 100 100 dollars

/-- Section 58.3. Driver violation of s. 33.1. -/
def section33_1Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 100 200 dollars

/-- Section 59. Operator violation of s. 18 para. 3, s. 21.1 para. 2 or s. 35 para. 1 or 2. -/
def operatorListedRequirementFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 375 750 dollars

/-- Section 60. Violation of s. 36. -/
def section36Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 375 750 dollars

/-- Section 61. Owner or operator offence for statutory maintenance vehicle lighting deficiencies. -/
def trailMaintenanceVehicleFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 500 1000 dollars

/-- Section 62. Club violation of s. 15 para. 2 or s. 16. -/
def clubSection15Or16Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 500 1000 dollars

/-- Section 63. Club violation of s. 17. -/
def clubSection17Fine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 1000 2000 dollars

/-- Section 66. Liability for permission or toleration of a minor’s breach of s. 18 or 18.1. -/
def minorSupervisionOrCustodyFine (context : ArchivedContext)
    (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  historicalFineInRange context offenceEstablished 550 1100 dollars

/-- Section 49.3. Remittance and statutory crediting of collected contributions. -/
def saaqMustRemitCollectedContributions (context : ArchivedContext)
    (contributionsCollectedFromOffHighwayOwners : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (contributionsCollectedFromOffHighwayOwners)

/-- Section 64. Participation liability regardless of prosecution or conviction of the club. -/
def clubParticipantLiable (context : ArchivedContext)
    (clubOffenceUnderSection62Or63 qualifyingClubRepresentative orderedAuthorizedConsentedOrParticipated : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (clubOffenceUnderSection62Or63 ∧ qualifyingClubRepresentative ∧ orderedAuthorizedConsentedOrParticipated)

/-- Section 65. Participation liability regardless of prosecution or conviction of the legal person. -/
def legalPersonParticipantLiable (context : ArchivedContext)
    (legalPersonOffence qualifyingRepresentative orderedAuthorizedConsentedOrParticipated : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (legalPersonOffence ∧ qualifyingRepresentative ∧ orderedAuthorizedConsentedOrParticipated)

/-- Section 68. Local municipality may prosecute offences committed in its territory. -/
def municipalityMayProsecute (context : ArchivedContext)
    (offenceUnderActOrRegulation committedInMunicipality : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (offenceUnderActOrRegulation ∧ committedInMunicipality)

/-- Section 86. Minister of Transport administers the Act. -/
def ministerResponsible (context : ArchivedContext)
    (actorIsMinisterOfTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actorIsMinisterOfTransport)

/-- Section 87. Continues compatible provisions of the two specified predecessor regulations. -/
def formerRegulationProvisionDeemedUnderAct (context : ArchivedContext)
    (inListedFormerSnowmobileOrATVRegulation consistentWithAct : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (inListedFormerSnowmobileOrATVRegulation ∧ consistentWithAct)

/-- Section 87.1. Historical civil-action bar, trail qualification after November 29, 2006 and fault or contravention exceptions. -/
def nuisanceActionBarApplies (context : ArchivedContext)
    (factsInStatutoryWindow dateBefore29Nov2006OrOnDesignatedInterregionalTrail authorizedVehicleOperationInAuthorizedPlace qualifyingNuisanceOrDamage intentionalOrGrossFaultOrStatutoryContravention : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (factsInStatutoryWindow ∧ dateBefore29Nov2006OrOnDesignatedInterregionalTrail ∧ authorizedVehicleOperationInAuthorizedPlace ∧ qualifyingNuisanceOrDamage ∧ ¬ intentionalOrGrossFaultOrStatutoryContravention)

/-- Section 87.2. Report to Government due by December 8, 2015. -/
def historicalReportDueByDeadline (context : ArchivedContext)
    (reportConcernsSection87_1AndChapterV_1 : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (reportConcernsSection87_1AndChapterV_1 ∧ date ≤ 20151208)

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions113To166
