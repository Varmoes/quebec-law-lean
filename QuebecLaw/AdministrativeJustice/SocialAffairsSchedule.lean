namespace QuebecLaw.AdministrativeJustice.SocialAffairsSchedule

/-- Each constructor identifies one operative clause or paragraph of Schedule I. -/
inductive Route where
  | incomeFamilyAssistance
  | incomeParentalInsurance
  | incomeDisabilityIntegration
  | incomeFamilyBenefits
  | incomeIndividualFamilyAssistance
  | incomePaymentExemption
  | incomeAutomobileAgency
  | incomeFamilyAllowanceTax
  | protectiveConfinement
  | reviewBoardCriminal
  | assistedProcreation
  | funeralOperations
  | drugInsuranceManufacturerOrWholesaler
  | healthInsuranceAgencyDecision
  | frenchLanguage
  | roadSafety202
  | roadSafety209
  | roadSafety560
  | privateEducation
  | disabilityIntegration20
  | disabilityIntegration44
  | publicEducation
  | medicalLaboratoryPermit
  | occupationalHealthAndSafety
  | educationalChildcare
  | prehospitalEmergency
  | creeHealthNinthParagraph
  | creeHealthProfessionals
  | healthElectionOrAppointment
  | healthProfessionalProceeding
  | healthAuthorization
  | healthCertificate
  | healthPermitDecision
  | healthOtherProceedings
  | healthAdministrativePenalty
  | quebecPensionPlan
  | victimRescuerFinancialAssistance
  | historicalWorkmenAndAsbestos
  | automobileInsuranceCompensation
  | immunizationCompensation
  | hemaQuebecCompensation
  | immigrationMinisterDecision

/-- Keep the statutory identifier and subsection scope separate. An absent provision means
the schedule cites the Act as a whole. -/
structure StatutoryReference where
  instrument : String
  provision : Option String
  deriving DecidableEq, Repr

/-- Bilingual Schedule I clause and paragraph labels. -/
def clause : Route → String
  | .incomeFamilyAssistance => "1(1)"
  | .incomeParentalInsurance => "1(1.1)"
  | .incomeDisabilityIntegration => "1(2)"
  | .incomeFamilyBenefits => "1(2.1)"
  | .incomeIndividualFamilyAssistance => "1(3)"
  | .incomePaymentExemption => "1(5)"
  | .incomeAutomobileAgency => "1(6)"
  | .incomeFamilyAllowanceTax => "1(7)"
  | .protectiveConfinement => "2"
  | .reviewBoardCriminal => "2.1"
  | .assistedProcreation => "3(0.1)"
  | .funeralOperations => "3(0.2)"
  | .drugInsuranceManufacturerOrWholesaler => "3(1)"
  | .healthInsuranceAgencyDecision => "3(2)"
  | .frenchLanguage => "3(2.1)"
  | .roadSafety202 => "3(2.1.1)"
  | .roadSafety209 => "3(2.1.2)"
  | .roadSafety560 => "3(2.2)"
  | .privateEducation => "3(2.3)"
  | .disabilityIntegration20 => "3(3)"
  | .disabilityIntegration44 => "3(5)"
  | .publicEducation => "3(5.1)"
  | .medicalLaboratoryPermit => "3(6)"
  | .occupationalHealthAndSafety => "3(7)"
  | .educationalChildcare => "3(8)"
  | .prehospitalEmergency => "3(8.1)"
  | .creeHealthNinthParagraph => "3(9)"
  | .creeHealthProfessionals => "3(10)"
  | .healthElectionOrAppointment => "3(11)"
  | .healthProfessionalProceeding => "3(12)"
  | .healthAuthorization => "3(12.0.1)"
  | .healthCertificate => "3(12.1)"
  | .healthPermitDecision => "3(13)"
  | .healthOtherProceedings => "3(14)"
  | .healthAdministrativePenalty => "3(15)"
  | .quebecPensionPlan => "4(1)"
  | .victimRescuerFinancialAssistance => "5(1)"
  | .historicalWorkmenAndAsbestos => "5(3)"
  | .automobileInsuranceCompensation => "5(4)"
  | .immunizationCompensation => "5(5)"
  | .hemaQuebecCompensation => "5(5.1)"
  | .immigrationMinisterDecision => "6"

/-- Statutory references in the schedule. For the Criminal Code, the reference is a series
rather than a closed enumeration. -/
def references : Route → List StatutoryReference
  | .incomeFamilyAssistance => [⟨"A-17", some "20"⟩]
  | .incomeParentalInsurance => [⟨"A-29.011", some "40"⟩]
  | .incomeDisabilityIntegration => [⟨"E-20.1", some "48"⟩]
  | .incomeFamilyBenefits => [⟨"P-19.1", some "28"⟩]
  | .incomeIndividualFamilyAssistance => [
      ⟨"A-13.1.1", some "112"⟩,
      ⟨"A-13.1.1", some "118"⟩,
      ⟨"O-2.1", some "18"⟩]
  | .incomePaymentExemption => [
      ⟨"G-1.021", some "768"⟩,
      ⟨"S-4.2", some "517"⟩,
      ⟨"S-5", some "162"⟩]
  | .incomeAutomobileAgency => [⟨"S-11.011", some "16.4"⟩]
  | .incomeFamilyAllowanceTax => [⟨"I-3", some "1029.8.61.41"⟩]
  | .protectiveConfinement => [⟨"P-38.001", some "21"⟩]
  | .reviewBoardCriminal => [⟨"Criminal Code (R.S.C. 1985, c. C-46)", some "672.38 et seq."⟩]
  | .assistedProcreation => [⟨"A-5.01", some "35"⟩]
  | .funeralOperations => [⟨"A-5.02", some "30"⟩]
  | .drugInsuranceManufacturerOrWholesaler => [⟨"A-29.01", some "68"⟩]
  | .healthInsuranceAgencyDecision => [
      ⟨"A-29", some "18.4"⟩,
      ⟨"A-29", some "38.2"⟩,
      ⟨"A-29", some "38.3"⟩,
      ⟨"A-29", some "50"⟩]
  | .frenchLanguage => [⟨"C-11", some "83.4"⟩]
  | .roadSafety202 => [⟨"C-24.2", some "202.6.11"⟩]
  | .roadSafety209 => [⟨"C-24.2", some "209.14"⟩]
  | .roadSafety560 => [⟨"C-24.2", some "560(1)"⟩]
  | .privateEducation => [⟨"E-9.1", some "22.2"⟩, ⟨"E-9.1", some "121.1"⟩]
  | .disabilityIntegration20 => [⟨"E-20.1", some "20"⟩]
  | .disabilityIntegration44 => [⟨"E-20.1", some "44"⟩]
  | .publicEducation => [⟨"I-13.3", some "34.7"⟩]
  | .medicalLaboratoryPermit => [⟨"L-0.2", some "41"⟩]
  | .occupationalHealthAndSafety => [⟨"S-2.1", some "120"⟩]
  | .educationalChildcare => [
      ⟨"S-4.1.1", some "104"⟩,
      ⟨"S-4.1.1", some "105.1"⟩,
      ⟨"S-4.1.1", some "105.2"⟩]
  | .prehospitalEmergency => [⟨"S-6.2", some "57"⟩, ⟨"S-6.2", some "73"⟩]
  | .creeHealthNinthParagraph => [⟨"S-5", some "7(para. 9)"⟩]
  | .creeHealthProfessionals => [⟨"S-5", some "132"⟩]
  | .healthElectionOrAppointment => [
      ⟨"S-4.2", some "148"⟩,
      ⟨"S-4.2", some "530.16"⟩,
      ⟨"S-4.2", some "530.67"⟩,
      ⟨"S-4.2", some "530.97"⟩,
      ⟨"S-5", some "48"⟩,
      ⟨"S-5", some "59"⟩]
  | .healthProfessionalProceeding => [
      ⟨"G-1.021", some "199"⟩,
      ⟨"G-1.021", some "274"⟩,
      ⟨"G-1.021", some "275"⟩,
      ⟨"G-1.021", some "292"⟩,
      ⟨"S-4.2", some "205"⟩,
      ⟨"S-4.2", some "252"⟩,
      ⟨"S-4.2", some "253"⟩,
      ⟨"S-4.2", some "259.8"⟩]
  | .healthAuthorization => [
      ⟨"G-1.021", some "566"⟩,
      ⟨"G-1.021", some "601"⟩,
      ⟨"G-1.021", some "634"⟩,
      ⟨"G-1.021", some "667.20"⟩]
  | .healthCertificate => [⟨"S-4.2", some "346.0.16"⟩]
  | .healthPermitDecision => [⟨"S-4.2", some "450"⟩, ⟨"S-5", some "148"⟩]
  | .healthOtherProceedings => [
      ⟨"G-1.021", some "661"⟩,
      ⟨"S-4.2", some "453"⟩,
      ⟨"S-5", some "182.1"⟩]
  | .healthAdministrativePenalty => [⟨"G-1.021", some "804"⟩]
  | .quebecPensionPlan => [⟨"R-9", some "188"⟩]
  | .victimRescuerFinancialAssistance => [⟨"C-20", none⟩, ⟨"P-9.2.1", none⟩]
  | .historicalWorkmenAndAsbestos => [⟨"A-3", some "65"⟩, ⟨"I-7", some "12"⟩]
  | .automobileInsuranceCompensation => [⟨"A-25", some "83.49"⟩]
  | .immunizationCompensation => [⟨"S-2.2", some "76"⟩]
  | .hemaQuebecCompensation => [⟨"H-1.1", some "54.7"⟩]
  | .immigrationMinisterDecision => [⟨"I-0.2.1", some "72"⟩]

/-- The supporting Act and version determine standing, the underlying decision, deadlines
and any historical transition. The finding also supplies the category-specific conditions from
the schedule, such as benefit entitlement or the kind of administrative decision. -/
def withinScheduleJurisdiction (route : Route) (reference : StatutoryReference)
    (routeRequirementsMet : Prop) : Prop :=
  reference ∈ references route ∧ routeRequirementsMet

/-- The S-5 branch also covers a decision on an expense allowance. -/
def paymentExemptionIssueCovered (instrumentIsS5 concernsExemption concernsExpenseAllowance : Prop) :
    Prop :=
  concernsExemption ∨ (instrumentIsS5 ∧ concernsExpenseAllowance)

/-- Group 3 paragraph 12 expressly includes professional midwives. -/
def healthProfessionalApplicant (physician dentist pharmacist midwife : Prop) : Prop :=
  physician ∨ dentist ∨ pharmacist ∨ midwife

/-- Group 5 paragraph 3 relies on the historical continuation in A-3.001, section 579. -/
def historicalCompensationBridgeApplies (section579Applies : Prop) : Prop :=
  section579Applies

end QuebecLaw.AdministrativeJustice.SocialAffairsSchedule
