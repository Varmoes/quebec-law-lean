namespace QuebecLaw.ForestStandards2017.Provisions141To167

structure OriginalScope where
  verifiedOriginalEdition : Prop
  activityDateYYYYMMDD : Nat

/-- Sections 165 and 167 establish the lower date boundary. Later applicability
    depends on independent confirmation of the original version. -/
def OriginalScope.applies (scope : OriginalScope) : Prop :=
  scope.verifiedOriginalEdition ∧ 20180401 ≤ scope.activityDateYYYYMMDD

/-- Section 141. Technical criteria and the perimeter exception are supplied as facts. -/
def blockCuttingPerimeterPreservationDue (scope : OriginalScope)
    (blockCuttingPerimeter : Prop) (adjacencyException : Bool) : Prop :=
  scope.applies ∧ blockCuttingPerimeter ∧ adjacencyException = false

/-- Section 142. Both elapsed time and legal regeneration criteria ordinarily apply. -/
def residualForestOrdinaryHarvestGate (scope : OriginalScope)
    (qualifyingRegeneration : Prop) (yearsAfterBlockCutting : Nat) : Prop :=
  scope.applies ∧ 10 ≤ yearsAfterBlockCutting ∧ qualifyingRegeneration

/-- Section 143. The statute measures the share of total-cutting area in a harvest year. -/
def blockCuttingAreaShareSatisfied (scope : OriginalScope)
    (totalCuttingArea plannedAndCarriedOutAsBlockCutting : Nat) : Prop :=
  scope.applies ∧ plannedAndCarriedOutAsBlockCutting ≤ totalCuttingArea ∧
    60 * totalCuttingArea ≤ 100 * plannedAndCarriedOutAsBlockCutting

/-- Section 144. Applicable territorial and Schedule 1 classifications are inputs. -/
def spruceMossPlanningRuleApplies (scope : OriginalScope)
    (developmentOrTerritorialReferenceUnit withinScheduleOneDomain : Prop) : Prop :=
  scope.applies ∧ developmentOrTerritorialReferenceUnit ∧ withinScheduleOneDomain

/-- Section 145. Qualifying retained area and distribution are independently established. -/
def aggregatedCutBlockRetentionComplies (scope : OriginalScope)
    (prescribedRetentionShareSatisfied wellDistributed : Prop) : Prop :=
  scope.applies ∧ prescribedRetentionShareSatisfied ∧ wellDistributed

/-- Section 146. Occupancy and distribution requirements apply together. -/
def developmentUnitTimberStandDistributionComplies (scope : OriginalScope)
    (prescribedOccupancyShareSatisfied wellDistributed : Prop) : Prop :=
  scope.applies ∧ prescribedOccupancyShareSatisfied ∧ wellDistributed

/-- Section 147. Applicable engineering limits are determined outside the model. -/
def treeCuttingCompliance (scope : OriginalScope) (applicableCuttingLimitSatisfied : Prop) : Prop :=
  scope.applies ∧ applicableCuttingLimitSatisfied

/-- Section 148. Harvesting duty for trees covered by the governing authorization. -/
def authorizedWorkTreeHarvestDuty (scope : OriginalScope)
    (coveredWork treeMeetsGoverningDocumentCriteria : Prop) : Prop :=
  scope.applies ∧ coveredWork ∧ treeMeetsGoverningDocumentCriteria

/-- Section 149. Required marking must be done by an appropriately recognized person. -/
def recognizedSkillsRequiredForPrescribedMarking (scope : OriginalScope)
    (markingRequiredByPrescription : Prop) : Prop :=
  scope.applies ∧ markingRequiredByPrescription

/-- Section 150. During partial cutting only stems covered by the treatment or prescription qualify. -/
def partialCuttingStemScope (scope : OriginalScope)
    (partialCutting coveredByTreatmentOrPrescription : Prop) : Prop :=
  scope.applies ∧ partialCutting ∧ coveredByTreatmentOrPrescription

/-- Section 151. The statutory material classification and authorization are legal inputs. -/
def authorizedUsableWoodHarvestDuty (scope : OriginalScope)
    (qualifyingUsableWood coveredSpeciesUnderAuthorizingInstrument : Prop) : Prop :=
  scope.applies ∧ qualifyingUsableWood ∧ coveredSpeciesUnderAuthorizingInstrument

/-- Section 152. The ordinary deadline is strictly before September 1 of the next year. -/
def ordinaryWoodRecoveryDeadlineMet (scope : OriginalScope)
    (ordinaryRecoveryRuleApplies : Prop) (recoveryDate septemberFirstFollowingHarvestYear : Nat) : Prop :=
  scope.applies ∧ ordinaryRecoveryRuleApplies ∧ recoveryDate < septemberFirstFollowingHarvestYear

/-- Section 153. Prohibition subject to the qualifying prescription exception. -/
def unprotectedCuttingProhibited (scope : OriginalScope)
    (cuttingWithoutRequiredProtection : Prop) (qualifyingPrescriptionException : Bool) : Prop :=
  scope.applies ∧ cuttingWithoutRequiredProtection ∧ qualifyingPrescriptionException = false

/-- Section 154. Restoration obligations attach to covered public utility permit work. -/
def publicUtilityPermitRestorationDuty (scope : OriginalScope)
    (forestDevelopmentUnderPublicUtilityPermit : Prop) : Prop :=
  scope.applies ∧ forestDevelopmentUnderPublicUtilityPermit

/-- Section 155. Follow-up must comply with the applicable prescriptions. -/
def regenerationFollowUpCompliance (scope : OriginalScope)
    (followUpConformsToPrescriptions : Prop) : Prop :=
  scope.applies ∧ followUpConformsToPrescriptions

/-- Section 156 refers to A-18.1, s. 245, para. 1 for the applicable fine. -/
def section156Offence (scope : OriginalScope)
    (authorizedHarvesterOrEntrustedOperator listedContravention : Prop) : Prop :=
  scope.applies ∧ authorizedHarvesterOrEntrustedOperator ∧ listedContravention

/-- Section 157 refers to A-18.1, s. 245, para. 2 for the applicable fine. -/
def section157Offence (scope : OriginalScope)
    (authorizedStateDomainHarvester contravenedSection152 : Prop) : Prop :=
  scope.applies ∧ authorizedStateDomainHarvester ∧ contravenedSection152

/-- Section 158 refers to A-18.1, s. 245, para. 3 for the applicable fine. -/
def section158Offence (scope : OriginalScope)
    (authorizedHarvesterOrEntrustedOperator listedContravention : Prop) : Prop :=
  scope.applies ∧ authorizedHarvesterOrEntrustedOperator ∧ listedContravention

/-- Section 159 refers to A-18.1, s. 245, para. 4 for the applicable fine. -/
def section159Offence (scope : OriginalScope)
    (listedContravention applicableActorStatus : Prop) : Prop :=
  scope.applies ∧ listedContravention ∧ applicableActorStatus

/-- Section 160 refers to A-18.1, s. 244, para. 3 for the applicable fine. -/
def section160Offence (scope : OriginalScope) (contravenedThirdParagraphOf117 : Prop) : Prop :=
  scope.applies ∧ contravenedThirdParagraphOf117

/-- Section 161. The qualified exception to section 119 lasts while the lease is unexpired. -/
def preexistingSandpitSection119Exception (scope : OriginalScope)
    (section118Sandpit qualifyingLeaseUnexpired siteSatisfiesExceptionLocation : Prop)
    (openingDateYYYYMMDD : Nat) : Prop :=
  scope.applies ∧ section118Sandpit ∧ qualifyingLeaseUnexpired ∧
    siteSatisfiesExceptionLocation ∧ openingDateYYYYMMDD < 20180401

/-- Section 162. The qualified exception to section 121 lasts while the lease is unexpired. -/
def preexistingSandpitSection121Exception (scope : OriginalScope)
    (section118Sandpit qualifyingLeaseUnexpired siteSatisfiesExceptionLocation : Prop)
    (openingDateYYYYMMDD : Nat) : Prop :=
  scope.applies ∧ section118Sandpit ∧ qualifyingLeaseUnexpired ∧
    siteSatisfiesExceptionLocation ∧ openingDateYYYYMMDD < 20180401

/-- Section 163. Lease coverage is tested on commencement and at the later event. -/
def preexistingSandpitSection122Exception (scope : OriginalScope)
    (section118Sandpit qualifyingLeaseOnAprilFirst2018 leaseUnexpired : Prop)
    (openingDateYYYYMMDD : Nat) : Prop :=
  scope.applies ∧ section118Sandpit ∧ qualifyingLeaseOnAprilFirst2018 ∧
    leaseUnexpired ∧ openingDateYYYYMMDD < 20180401

/-- Section 164. The deeming applies to references in regulations. -/
def formerRegulationReferenceRedirected (scope : OriginalScope)
    (regulationRefersToR7OrItsProvision : Prop) (contextIndicatesOtherwise : Bool) : Prop :=
  scope.applies ∧ regulationRefersToR7OrItsProvision ∧ contextIndicatesOtherwise = false

/-- Section 165. Applies to qualifying forest development activities after 31 March 2018. -/
def originalRegulationGovernsActivity (scope : OriginalScope) (forestDevelopmentActivity : Prop) : Prop :=
  scope.applies ∧ forestDevelopmentActivity

/-- Section 166. Identifies the replaced instrument. -/
def originalRegulationReplaces (chapter : String) (regulationNumber : Nat) : Prop :=
  chapter = "A-18.1" ∧ regulationNumber = 7

/-- Section 167. This date is established by the original bilingual Gazette. -/
def originalRegulationCommencement (dateYYYYMMDD : Nat) : Prop :=
  dateYYYYMMDD = 20180401

end QuebecLaw.ForestStandards2017.Provisions141To167
