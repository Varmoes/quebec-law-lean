import Std

namespace QuebecLaw.PharmacyAct.Provisions001To043

/-- P-10, s. 1. Models the statutory definition of pharmacist or Order member, subject to context. -/
def pharmacistDefinition (verifiedApplicableVersion : Prop)
    (contraryContext enteredOnOrderRoll : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ contraryContext ∧ enteredOnOrderRoll)

/-- P-10, s. 2. Models the class of persons constituting the Ordre des pharmaciens du Québec. -/
def pharmacistsFormProfessionalOrder (verifiedApplicableVersion : Prop)
    (qualifiedToPractisePharmacyInQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedToPractisePharmacyInQuebec)

/-- P-10, s. 3. Models residual governance by the Professional Code. -/
def professionalCodeGoverns (verifiedApplicableVersion : Prop)
    (orderOrMember thisActDisplacesProfessionalCode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (orderOrMember ∧ ¬ thisActDisplacesProfessionalCode)

/-- P-10, s. 4. Models the administering body and source of its constitution. -/
def orderBoardGovernance (verifiedApplicableVersion : Prop)
    (boardAdministersOrder constitutedUnderProfessionalCode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardAdministersOrder ∧ constitutedUnderProfessionalCode)

/-- P-10, s. 8. Models keeping the student register and setting entry formalities. -/
def pharmacyStudentRegisterDuty (verifiedApplicableVersion : Prop)
    (registerKept entryFormalitiesDetermined : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registerKept ∧ entryFormalitiesDetermined)

/-- P-10, s. 8.1. Models the gate for communicating inquiry information to the appropriate institution council. -/
def inspectionInformationToInstitutionCouncil (verifiedApplicableVersion : Prop)
    (obtainedByInspectionCommitteeOrSyndic pharmacistAttachedToRecipientInstitution boardBelievesUsefulToCouncil : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obtainedByInspectionCommitteeOrSyndic ∧ pharmacistAttachedToRecipientInstitution ∧ boardBelievesUsefulToCouncil)

/-- P-10, s. 10. Models the subject of the mandatory delegated-activity regulation. -/
def delegatedActivityRegulation (verifiedApplicableVersion : Prop)
    (reservedUnder17SecondOrThirdParagraph prescribedNonPharmacistClass prescribedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reservedUnder17SecondOrThirdParagraph ∧ prescribedNonPharmacistClass ∧ prescribedConditions)

/-- P-10, s. 12. Models board power over standards and transmission of specified pharmacist contracts. -/
def pharmacyContractRegulatoryAuthority (verifiedApplicableVersion : Prop)
    (contractInOrForPractice coveredContractStandardsOrTransmissionRequirements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractInOrForPractice ∧ coveredContractStandardsOrTransmissionRequirements)

/-- P-10, s. 14. Models issuance by the secretary as the evidence of student registration. -/
def studentRegistrationCertificate (verifiedApplicableVersion : Prop)
    (issuedByOrderSecretary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuedByOrderSecretary)

/-- P-10, s. 15. Models the alternative educational requirements and common regulatory gate. -/
def studentCertificateEducationGateway (verifiedApplicableVersion : Prop)
    (qualifyingBachelor qualifyingCollegeDiploma regulatoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((qualifyingBachelor ∨ qualifyingCollegeDiploma) ∧ regulatoryConditionsMet)

/-- P-10, s. 16. Models the board’s authority to revoke in accordance with the prescribed regulation. -/
def studentCertificateRevocationGate (verifiedApplicableVersion : Prop)
    (boardActs conformsToRegulationUnder10_b : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardActs ∧ conformsToRegulationUnder10_b)

/-- P-10, s. 17. Models classification of issuing a pharmaceutical opinion as a reserved activity under the second paragraph. -/
def pharmaceuticalOpinionReserved (verifiedApplicableVersion : Prop)
    (issuingPharmaceuticalOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuingPharmaceuticalOpinion)

/-- P-10, s. 18. Models the savings clause for activities independently authorized by law. -/
def statutoryAuthorityException (verifiedApplicableVersion : Prop)
    (activityConcernsMedicationPurchasePreparationSaleOrSupply separatelyEmpoweredByLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activityConcernsMedicationPurchasePreparationSaleOrSupply ∧ separatelyEmpoweredByLaw)

/-- P-10, s. 19. Models the ordinary permit application gate and recognized equivalence exception to the certificate requirement. -/
def ordinaryPermitEligibility (verifiedApplicableVersion : Prop)
    (applied registrationCertificate qualifyingRecognizedEquivalence professionalCodeRequirementsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applied ∧ (registrationCertificate ∨ qualifyingRecognizedEquivalence) ∧ professionalCodeRequirementsMet)

/-- P-10, s. 20. Models the governance disqualification even for a physician on the roll. -/
def physicianPermitGovernanceBar (verifiedApplicableVersion : Prop)
    (physicianPermitUnder37_a seeksBoardVoteOrOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (physicianPermitUnder37_a ∧ seeksBoardVoteOrOffice)

/-- P-10, s. 21. Models departure from integral terms subject to statutory powers and duties. -/
def prescriptionComplianceDuty (verifiedApplicableVersion : Prop)
    (departedFromIntegralTerms departureAuthorizedOrRequiredByLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (departedFromIntegralTerms ∧ ¬ departureAuthorizedOrRequiredByLaw)

/-- P-10, s. 23. Models the trigger for composition disclosure and provision of a requested sample to the board. -/
def boardMedicationDisclosureDuty (verifiedApplicableVersion : Prop)
    (boardRequested pharmacistSuppliedMedication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardRequested ∧ pharmacistSuppliedMedication)

/-- P-10, s. 24. Models the conflict-of-interest prohibition subject to a regulatory exception. -/
def financialInterestPrescriptionBar (verifiedApplicableVersion : Prop)
    (prescribesOrSubstitutes manufacturerInterestDirectOrIndirect regulatoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribesOrSubstitutes ∧ manufacturerInterestDirectOrIndirect ∧ ¬ regulatoryException)

/-- P-10, s. 25. Models the permissible name routes for pharmacy practice. -/
def practiceNamePermitted (verifiedApplicableVersion : Prop)
    (ownName nameOfOneOrMorePartners : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownName ∨ nameOfOneOrMorePartners)

/-- P-10, s. 26. Models the certificate gateway to using the specialist title. -/
def specialistTitlePermitted (verifiedApplicableVersion : Prop)
    (specialistCertificateUnderProfessionalCode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specialistCertificateUnderProfessionalCode)

/-- P-10, s. 27. Models the four ordinary ownership routes. -/
def ordinaryPharmacyOwnershipClass (verifiedApplicableVersion : Prop)
    (individualPharmacist pharmacistPartnership jointStockCompany allShareholdersPharmacists allDirectorsPharmacists nonprofitLegalPerson allFoundersPharmacists allMembersPharmacists : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualPharmacist ∨ pharmacistPartnership ∨ (jointStockCompany ∧ allShareholdersPharmacists ∧ allDirectorsPharmacists) ∨ (nonprofitLegalPerson ∧ allFoundersPharmacists ∧ allDirectorsPharmacists ∧ allMembersPharmacists))

/-- P-10, s. 28. Models the temporary succession administration exception. -/
def successionAdministrationGate (verifiedApplicableVersion : Prop)
    (ownerDied successionHeirLiquidatorOrTrustee withinThreeYears personalPharmacistSupervision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownerDied ∧ successionHeirLiquidatorOrTrustee ∧ withinThreeYears ∧ personalPharmacistSupervision)

/-- P-10, s. 29. Models the temporary administration exception under protective representation. -/
def tutorshipOrMandateAdministrationGate (verifiedApplicableVersion : Prop)
    (ownerUnderTutorshipOrProtectionMandate struckOffAsResult tutorOrMandatary withinThreeYears personalPharmacistSupervision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownerUnderTutorshipOrProtectionMandate ∧ struckOffAsResult ∧ tutorOrMandatary ∧ withinThreeYears ∧ personalPharmacistSupervision)

/-- P-10, s. 30. Models the liquidation-based administration exception. -/
def insolvencyAdministrationGate (verifiedApplicableVersion : Prop)
    (bankruptcyAssignmentOrQualifyingEnforcement administratorCovered liquidationStillOpen personalPharmacistSupervision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bankruptcyAssignmentOrQualifyingEnforcement ∧ administratorCovered ∧ liquidationStillOpen ∧ personalPharmacistSupervision)

/-- P-10, s. 31. Models the requirement that every offered service is either continuously supervised and controlled by a pharmacist or complies with the regulation. -/
def publicAccessSupervisionGate (verifiedApplicableVersion : Prop)
    (services : List (Prop × Prop)) : Prop :=
  verifiedApplicableVersion ∧ (∀ service ∈ services, service.1 ∨ service.2)

/-- P-10, s. 32. Models the 30-to-90-day notice window for opening, permanent closure or relocation. -/
def openingClosingRelocationNoticeWindow (verifiedApplicableVersion : Prop)
    (daysBeforeEvent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (30 ≤ daysBeforeEvent ∧ daysBeforeEvent ≤ 90)

/-- P-10, s. 33. Models the trigger for the board’s duty to ensure regulated disposition. -/
def permanentClosureDisposalDuty (verifiedApplicableVersion : Prop)
    (pharmacyPermanentlyClosed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pharmacyPermanentlyClosed)

/-- P-10, s. 34. Models the protection against compelled disclosure of professional revelations. -/
def professionalDisclosurePrivilege (verifiedApplicableVersion : Prop)
    (revealedToPharmacistInProfessionalCapacity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (revealedToPharmacistInProfessionalCapacity)

/-- P-10, s. 35. Models the prohibition on unqualified activity subject to established legal exceptions. -/
def reservedActivityProhibition (verifiedApplicableVersion : Prop)
    (activityReservedUnder17 notPharmacist lawfulStatutoryOrRegulatoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activityReservedUnder17 ∧ notPharmacist ∧ ¬ lawfulStatutoryOrRegulatoryException)

/-- P-10, s. 36. Models when Professional Code section 188 provides penalties. -/
def professionalCodePenaltyIncorporation (verifiedApplicableVersion : Prop)
    (contraventionOf35 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contraventionOf35)

/-- P-10, s. 37. Models regulatory authority for a physician permit with a five-year term ceiling. -/
def physicianPermitRegulationScope (verifiedApplicableVersion : Prop)
    (orderConsulted lowDensityOrAbsenceOfPharmacist physician : Prop) (permitYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (orderConsulted ∧ lowDensityOrAbsenceOfPharmacist ∧ physician ∧ permitYears ≤ 5)

/-- P-10, s. 37.1. Models the consultations before the Office regulates medication sale categories. -/
def medicationSaleRegulationConsultations (verifiedApplicableVersion : Prop)
    (inesssConsulted physiciansOrderConsulted veterinaryOrderConsulted pharmacyOrderConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inesssConsulted ∧ physiciansOrderConsulted ∧ veterinaryOrderConsulted ∧ pharmacyOrderConsulted)

/-- P-10, s. 39. Models the historical roll entry and permit trigger. -/
def legacyPharmacistOrPhysicianRollEntry (verifiedApplicableVersion : Prop)
    (pharmacistOrPhysician onCollegeRegisterFebruary1_1974 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pharmacistOrPhysician ∧ onCollegeRegisterFebruary1_1974)

/-- P-10, s. 40. Models the historical entry and permit entitlement for assistants. -/
def legacyAssistantPharmacistPermit (verifiedApplicableVersion : Prop)
    (onCollegeRegisterAsAssistantFebruary1_1974 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (onCollegeRegisterAsAssistantFebruary1_1974)

end QuebecLaw.PharmacyAct.Provisions001To043
