namespace QuebecLaw.MedicalAct.TrainingSupervision

/-- Independently establish the applicable edition and the regulated placement. -/
structure Applicability where
  verifiedVersion : Prop
  coveredProfessionalPlacement : Prop

def Applicability.verified (law : Applicability) : Prop :=
  law.verifiedVersion ∧ law.coveredProfessionalPlacement

/-- Section 1. Placement undertaken under the referenced permit regulation. -/
def supervisionScope (law : Applicability) (placementUnderPermitsRegulation : Prop) : Prop :=
  law.verified ∧ placementUnderPermitsRegulation

/-- Section 2. Applicable standards are sourced in three incorporated regulations. -/
inductive IncorporatedStandard where
  | professionalEthics
  | prescriptionStandards
  | recordsPremisesAndCessation
  deriving DecidableEq

def incorporatedStandardApplies (law : Applicability) (_standard : IncorporatedStandard) : Prop :=
  law.verified

/-- Section 3. Any person may request an inquiry or report a breach of an applicable standard. -/
def inquiryRequestOrReportGate (law : Applicability) (allegesApplicableStandardBreach : Prop) : Prop :=
  law.verified ∧ allegesApplicableStandardBreach

/-- Section 4. The College secretary receives and analyzes the filing. -/
def secretaryReviewDuty (law : Applicability) (receivedRequestOrReport : Prop) : Prop :=
  law.verified ∧ receivedRequestOrReport

/-- Section 4. The secretary may seek information from any of the three listed sources. -/
def secretaryInformationSource (law : Applicability)
    (trainee universityWhereEnrolled placementSite : Prop) : Prop :=
  law.verified ∧ (trainee ∨ universityWhereEnrolled ∨ placementSite)

/-- Section 5. Closure is required after review when action is unnecessary or existing measures suffice. -/
def secretaryClosesAndNotifies (law : Applicability)
    (analysisComplete noMeasureNecessary satisfiedWithProtectiveUniversityOrSiteMeasures : Prop) : Prop :=
  law.verified ∧ analysisComplete ∧ (noMeasureNecessary ∨ satisfiedWithProtectiveUniversityOrSiteMeasures)

/-- Section 5. Insufficient protective measures require notice and transfer of the full file. -/
def secretaryRefersFileToSyndic (law : Applicability)
    (analysisComplete measuresInsufficientForPublicProtection : Prop) : Prop :=
  law.verified ∧ analysisComplete ∧ measuresInsufficientForPublicProtection

/-- Section 6. Receipt of the file triggers the syndic's investigation. -/
def syndicInvestigationDuty (law : Applicability) (receivedFile : Prop) : Prop :=
  law.verified ∧ receivedFile

/-- Section 6. Production powers extend to material relevant to the inquiry. -/
def syndicProductionAuthority (law : Applicability)
    (conductingInvestigation informationOrDocumentRelatesToInvestigation : Prop) : Prop :=
  law.verified ∧ conductingInvestigation ∧ informationOrDocumentRelatesToInvestigation

/-- Section 7. Written notice of complaint decision, with written reasons required if declining. -/
def syndicWrittenDecision (law : Applicability)
    (writtenNoticeToAllRecipients filesComplaint givesWrittenReasons : Prop) : Prop :=
  law.verified ∧ writtenNoticeToAllRecipients ∧ (¬ filesComplaint → givesWrittenReasons)

/-- Section 7. A complaint may seek interim limitation or suspension for public protection. -/
def complaintInterimRestrictionGate (law : Applicability)
    (complaintFiled allegedBreach threatensPublicProtectionIfPlacementContinues : Prop) : Prop :=
  law.verified ∧ complaintFiled ∧ allegedBreach ∧ threatensPublicProtectionIfPlacementContinues

/-- Section 8. Statutory categories of executive committee sanctions. -/
inductive Sanction where
  | reprimand
  | limitOrSuspendProfessionalActivities
  | restrictPendingFitnessReport
  | administrativeFollowUp
  | professionalSupervisionPlan
  | suspendOrWithdrawTrainingCard
  deriving DecidableEq

/-- Section 8. An opportunity to submit observations precedes any statutory sanction. -/
def sanctionHearingGate (law : Applicability)
    (_sanction : Sanction) (traineeGivenOpportunityForObservations : Prop) : Prop :=
  law.verified ∧ traineeGivenOpportunityForObservations

/-- Section 9. Executive committee decision enforceable on service under the Code. -/
def decisionEnforceabilityDate (law : Applicability) (serviceDay enforceabilityDay : Nat)
    (servedInAccordanceWithCivilProcedure : Prop) : Prop :=
  law.verified ∧ servedInAccordanceWithCivilProcedure ∧ enforceabilityDay = serviceDay

/-- Section 10. Existing sanction, material new facts and at least ten days' service before presentation. -/
def applicationForReliefFromSanction (law : Applicability) (serviceDay presentationDay : Nat)
    (sanctionInForce newFactsCouldJustifyDifferentDecision validServiceOnSyndic priorApplicationRejected : Prop) : Prop :=
  law.verified ∧ sanctionInForce ∧ newFactsCouldJustifyDifferentDecision ∧
    validServiceOnSyndic ∧ ¬ priorApplicationRejected ∧ serviceDay + 10 ≤ presentationDay

end QuebecLaw.MedicalAct.TrainingSupervision
