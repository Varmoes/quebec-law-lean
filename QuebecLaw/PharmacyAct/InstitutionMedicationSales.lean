namespace QuebecLaw.PharmacyAct.InstitutionMedicationSales

/-- Verify the controlling regulation and statutory context for the date and institution. -/
structure Context where
  regulationApplies : Prop

/-- Section 1. The institution's exceptional route for persons who are neither
admitted nor registered depends on attached staff and the two local exclusions. -/
def saleOrSupplyEligibility (context : Context)
    (attachedPharmacist attachedPhysician admittedOrRegistered
      nearbyIndependentPharmacistOrPhysician nearbyInstitutionAlreadySupplies : Prop) : Prop :=
  context.regulationApplies ∧
    (attachedPharmacist ∨ attachedPhysician) ∧ ¬ admittedOrRegistered ∧
    ¬ nearbyIndependentPharmacistOrPhysician ∧ ¬ nearbyInstitutionAlreadySupplies

/-- Section 2. A covered institution's decision to use this route requires a
resolution of its board of directors. -/
def institutionalDecisionComplies (context : Context)
    (institutionUnderSection1 optsIntoRegulation boardResolution : Prop) : Prop :=
  (context.regulationApplies ∧ institutionUnderSection1 ∧ optsIntoRegulation) →
    boardResolution

/-- Section 3. The notice goes to the Order and supplies the name and place of
residence of the attached pharmacist or physician. -/
def decisionNoticeComplies (context : Context)
    (institutionDecided noticeToOrder registeredMail includesName
      includesResidenceDetails : Prop) : Prop :=
  (context.regulationApplies ∧ institutionDecided) →
    noticeToOrder ∧ registeredMail ∧ includesName ∧ includesResidenceDetails

/-- Section 4. Once informed of a nearby pharmacist's intention to practise
independently, the Order must notify the institution promptly. -/
def orderNoticeComplies (context : Context)
    (orderInformedOfNearbyIndependentPracticeIntention
      institutionNotifiedPromptly registeredMail indicatesStartDate : Prop) : Prop :=
  (context.regulationApplies ∧ orderInformedOfNearbyIndependentPracticeIntention) →
    institutionNotifiedPromptly ∧ registeredMail ∧ indicatesStartDate

/-- Section 4. The cessation duty attaches to the start of the pharmacist's
qualifying practice. -/
def institutionMustStopSaleOrSupply (context : Context)
    (coveredInstitution nearbyIndependentPharmacistBeganPractice : Prop) : Prop :=
  context.regulationApplies ∧ coveredInstitution ∧ nearbyIndependentPharmacistBeganPractice

/-- Section 5. The distance used for either section is based on roads open to
traffic. The input distance is verified externally and expressed in metres. -/
def withinRegulatoryRadius (context : Context)
    (measuredOnRoadsOpenToTraffic : Prop) (distanceMetres : Nat) : Prop :=
  context.regulationApplies ∧ measuredOnRoadsOpenToTraffic ∧ distanceMetres ≤ 33000

end QuebecLaw.PharmacyAct.InstitutionMedicationSales
