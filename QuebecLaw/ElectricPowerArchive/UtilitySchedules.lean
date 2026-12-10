namespace QuebecLaw.ElectricPowerArchive

/-- Repeal clauses under the named consolidations. The two E-1.1 clauses
    concern different versions of the former enactment. -/
inductive UtilityRepealClause
  | utilityCompanies | masterElectricians
  | buildingEnergy1981 | buildingEnergy1983
  | applianceEfficiency | electricalInstallations | electricityComplaints

/-- The source provision and operative date are established independently.
    For M-3, membership in the preserved paragraph 32(g) is a separate finding. -/
def utilityRepealCovers (clause : UtilityRepealClause) (sectionNumber : Nat)
    (withinMasterElectriciansSection32g : Prop) : Prop :=
  match clause with
  | .utilityCompanies | .electricalInstallations => True
  | .masterElectricians => sectionNumber = 32 → ¬ withinMasterElectriciansSection32g
  | .buildingEnergy1981 => sectionNumber ≠ 27
  | .buildingEnergy1983 =>
    (1 ≤ sectionNumber ∧ sectionNumber ≤ 4) ∨
    (6 ≤ sectionNumber ∧ sectionNumber ≤ 15) ∨
    (18 ≤ sectionNumber ∧ sectionNumber ≤ 24) ∨ sectionNumber = 26
  | .applianceEfficiency => sectionNumber ≠ 20
  | .electricityComplaints => sectionNumber ≠ 34

def utilityConsolidationRepeals
    (verifiedScheduleApplies provisionInNamedEdition consolidationOrUpdateInForce : Prop)
    (clause : UtilityRepealClause) (sectionNumber : Nat)
    (withinMasterElectriciansSection32g : Prop) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ consolidationOrUpdateInForce ∧
    utilityRepealCovers clause sectionNumber withinMasterElectriciansSection32g

end QuebecLaw.ElectricPowerArchive
