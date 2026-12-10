import Std
import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.HealthSystemGovernance.Provisions557To695

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 551. After final report Santé Québec may end provisional administration on a date it determines. -/
def provisionalAdministrationTerminationPower (a : Applicability) (receivedFinalReportUnder550 : Prop) : Prop :=
  a.verified ∧ (receivedFinalReportUnder550)

/-- Section 552. Ordinary foster-family route with up to nine entrusted children, principal residence and agreement. -/
def ordinaryFosterFamilyCapacity (a : Applicability) (persons children : Nat) (principalResidence entrustedBySanteQuebec agreementInForce purposeAndCircumstancesMet : Prop) : Prop :=
  a.verified ∧ ((persons = 1 ∨ persons = 2) ∧ children ≤ 9 ∧ principalResidence ∧ entrustedBySanteQuebec ∧ agreementInForce ∧ purposeAndCircumstancesMet)

/-- Section 553. Family-type resource services deemed noncommercial and non-profit-making. -/
def familyResourceNonCommercialDeeming (a : Applicability) (servicesProvidedByFamilyTypeResource : Prop) : Prop :=
  a.verified ∧ (servicesProvidedByFamilyTypeResource)

/-- Section 554. Apply sections 540 and 543 with necessary modifications. -/
def familyResourceImportedRules (a : Applicability) (familyTypeResource ruleUnder540Or543 : Prop) : Prop :=
  a.verified ∧ (familyTypeResource ∧ ruleUnder540Or543)

/-- Section 555. Operation requires Santé Québec authorization when offering statutory or regulated treatment categories. -/
def specializedMedicalCentreAuthorizationRequired (a : Applicability) (enterpriseOffersListedOrRegulatedSpecializedTreatment : Prop) : Prop :=
  a.verified ∧ (enterpriseOffersListedOrRegulatedSpecializedTreatment)

/-- Section 556. Santé Québec must consult the medical professional order before making regulation. -/
def specializedCentreRegulationConsultationDue (a : Applicability) (preparingRegulationUnder555 : Prop) : Prop :=
  a.verified ∧ (preparingRegulationUnder555)

/-- Section 557. Private seniors’ residence authorization triggered by congregate leasing and two charged service categories. -/
def seniorsResidenceAuthorizationRequired (a : Applicability) (distinctCoveredServiceCategories : Nat) (congregateFacility leasesRoomsOrDwellings clienteleMainlyAge65OrOver includedInRentOrSeparatelyCharged : Prop) : Prop :=
  a.verified ∧ (congregateFacility ∧ leasesRoomsOrDwellings ∧ clienteleMainlyAge65OrOver ∧ includedInRentOrSeparatelyCharged ∧ 2 ≤ distinctCoveredServiceCategories)

/-- Section 558. Regulatory classification of resource offering lodging. -/
def lodgingResourceRegulatoryScope (a : Applicability) (lodgingEnterprise vulnerableClientele specifiedByRegulation : Prop) : Prop :=
  a.verified ∧ (lodgingEnterprise ∧ vulnerableClientele ∧ specifiedByRegulation)

/-- Section 559. Private institution authorization required for comparable group with designated professional service component. -/
def privateInstitutionAuthorizationRequired (a : Applicability) (enterpriseOffersComparablePublicInstitutionServiceGroup requiredProfessionalProvidesSomeOrAll : Prop) : Prop :=
  a.verified ∧ (enterpriseOffersComparablePublicInstitutionServiceGroup ∧ requiredProfessionalProvidesSomeOrAll)

/-- Section 560. Community organization needs authorization for statutory surgical abortion category on site. -/
def communityOrganizationAuthorizationRequired (a : Applicability) (communityOrganization offersRegulatedSurgicalServiceOnPremises : Prop) : Prop :=
  a.verified ∧ (communityOrganization ∧ offersRegulatedSurgicalServiceOnPremises)

/-- Section 561. Intended regulated activity triggers prescribed authorization application. -/
def providerApplicationFilingDuty (a : Applicability) (intentToCarryOnActivitiesRequiringAuthorization : Prop) : Prop :=
  a.verified ∧ (intentToCarryOnActivitiesRequiringAuthorization)

/-- Section 562. Decision must consider ministerial orientations, regional service need, workforce continuity and compliance capacity. -/
def authorizationDiscretionAssessmentFactors (a : Applicability) (coveredAuthorizationDecision considersMinisterialOrientations assessesRegionalNeed assessesStaffingContinuity evaluatesComplianceCapacity : Prop) : Prop :=
  a.verified ∧ (coveredAuthorizationDecision ∧ considersMinisterialOrientations ∧ assessesRegionalNeed ∧ assessesStaffingContinuity ∧ evaluatesComplianceCapacity)

/-- Section 563. Mandatory refusal gate based on insolvency of required person. -/
def authorizationMandatoryRefusalInsolvency (a : Applicability) (authorizationApplicant relevantApplicantOrGeneralPartnerInsolvent : Prop) : Prop :=
  a.verified ∧ (authorizationApplicant ∧ relevantApplicantOrGeneralPartnerInsolvent)

/-- Section 564. Power to attach conditions necessary to manage service supply. -/
def supplyManagementConditionPower (a : Applicability) (grantModificationOrRenewal considersConditionNecessaryForSupplyMeetingPopulationNeeds : Prop) : Prop :=
  a.verified ∧ (grantModificationOrRenewal ∧ considersConditionNecessaryForSupplyMeetingPopulationNeeds)

/-- Section 565. No fees may be required from community organization applying for condition review. -/
def communityOrganizationReviewFeeExemption (a : Applicability) (communityOrganization requestsReviewOfSection564Condition : Prop) : Prop :=
  a.verified ∧ (communityOrganization ∧ requestsReviewOfSection564Condition)

/-- Section 566. Contest condition review decision within 60 days of notification. -/
def conditionReviewTribunalDeadline (a : Applicability) (notificationDay contestDay : Nat) (authorizationHolder coveredDecision : Prop) : Prop :=
  a.verified ∧ (authorizationHolder ∧ coveredDecision ∧ notificationDay ≤ contestDay ∧ contestDay ≤ notificationDay + 60)

/-- Section 567. Issue attestation at grant, renewal or modification for appropriate places of operation. -/
def authorizationDocumentDuty (a : Applicability) (authorizationGranted renewalGranted authorizationModified : Prop) : Prop :=
  a.verified ∧ (authorizationGranted ∨ renewalGranted ∨ authorizationModified)

/-- Section 568. Holder must post authorization attestation publicly at each authorized site. -/
def authorizationAttestationPublicPostingDuty (a : Applicability) (authorizationHolder authorizedPlaceOfOperation : Prop) : Prop :=
  a.verified ∧ (authorizationHolder ∧ authorizedPlaceOfOperation)

/-- Section 569. Return authorization document to Santé Québec without delay. -/
def expiredAuthorizationAttestationReturnDuty (a : Applicability) (noLongerAuthorizationHolder retainsAttestationDocument : Prop) : Prop :=
  a.verified ∧ (noLongerAuthorizationHolder ∧ retainsAttestationDocument)

/-- Section 570. Prohibited or noncompliant transfer has no effect; statutory control change can be supplied as transfer fact. -/
def authorizationTransferIneffective (a : Applicability) (attemptedRightsTransfer transferProhibited failedTransferConditions : Prop) : Prop :=
  a.verified ∧ (attemptedRightsTransfer ∧ (transferProhibited ∨ failedTransferConditions))

/-- Section 571. Approved transfer requires attestation document to transferee. -/
def authorizationTransfereeDocumentDuty (a : Applicability) (transferAllowedBySanteQuebec : Prop) : Prop :=
  a.verified ∧ (transferAllowedBySanteQuebec)

/-- Section 572. Holder must ensure covered activities respect authorization and legal conditions. -/
def authorizationActivityCompliance (a : Applicability) (coveredActivities carriedOnInAccordanceWithAuthorization compliesWithApplicableConditions : Prop) : Prop :=
  a.verified ∧ (coveredActivities ∧ carriedOnInAccordanceWithAuthorization ∧ compliesWithApplicableConditions)

/-- Section 573. Entity must maintain existence until final revocation or final nonrenewal. -/
def nonNaturalPersonContinuedExistenceDuty (a : Applicability) (authorizationHolderIsNotNaturalPerson fullAndFinalRevocation fullAndFinalNonrenewal : Prop) : Prop :=
  a.verified ∧ (authorizationHolderIsNotNaturalPerson ∧ ¬ fullAndFinalRevocation ∧ ¬ fullAndFinalNonrenewal)

/-- Section 574. Physician applicant refused if relevant practice suspension, limitation or temporary removal in three years. -/
def recentPhysicianDisciplineMandatoryRefusal (a : Applicability) (physicianApplicant qualifyingDisciplineInPreviousThreeYears : Prop) : Prop :=
  a.verified ∧ (physicianApplicant ∧ qualifyingDisciplineInPreviousThreeYears)

/-- Section 575. Authorization specifies operating site, practitioner status, treatment classes, rooms and beds where applicable. -/
def specializedMedicalCentreAuthorizationContent (a : Applicability) (specifiesLocation specifiesParticipationStatus specifiesAuthorizedTreatmentTypes specifiesOperatingRoomCount applicableBedCountSpecified : Prop) : Prop :=
  a.verified ∧ (specifiesLocation ∧ specifiesParticipationStatus ∧ specifiesAuthorizedTreatmentTypes ∧ specifiesOperatingRoomCount ∧ applicableBedCountSpecified)

/-- Section 576. Ordinary authorization lasts five years. -/
def specializedCentreValidityYears (a : Applicability) (periodYears : Nat) (authorizedSpecializedMedicalCentre : Prop) : Prop :=
  a.verified ∧ (authorizedSpecializedMedicalCentre ∧ periodYears = 5)

/-- Section 577. Renew at expiry unless pending revocation or nonrenewal decision. -/
def specializedCentreRenewalDuty (a : Applicability) (endOfValidity priorRevocationNotFinal lawfulNonrenewalDecision : Prop) : Prop :=
  a.verified ∧ (endOfValidity ∧ ¬ priorRevocationNotFinal ∧ ¬ lawfulNonrenewalDecision)

/-- Section 578. Holder must be notified at least 60 days before renewal decision. -/
def specializedCentreRenewalNoticePeriod (a : Applicability) (noticeDay decisionDay : Nat) (renewalDecision : Prop) : Prop :=
  a.verified ∧ (renewalDecision ∧ noticeDay + 60 ≤ decisionDay)

/-- Section 579. Prohibit transfer of specialized medical centre authorization rights. -/
def specializedCentreRightsTransferProhibited (a : Applicability) (specializedCentreAuthorizationRightsTransfer : Prop) : Prop :=
  a.verified ∧ (specializedCentreAuthorizationRightsTransfer)

/-- Section 580. Natural-person operator must be a physician belonging to Québec professional order. -/
def specializedCentreNaturalPersonOperator (a : Applicability) (naturalPerson memberPhysicianOfQuebecOrder : Prop) : Prop :=
  a.verified ∧ (naturalPerson ∧ memberPhysicianOfQuebecOrder)

/-- Section 581. Centre requires matching participation status subject to section 259 restriction. -/
def centreParticipationStatusRequired (a : Applicability) (physicianPractisesAtCentre matchesAuthorizedInsuranceStatus barredDuringSection259Period : Prop) : Prop :=
  a.verified ∧ (physicianPractisesAtCentre ∧ matchesAuthorizedInsuranceStatus ∧ ¬ barredDuringSection259Period)

/-- Section 582. Holder must not allow legally barred practitioner to practise during applicable period. -/
def nonParticipatingCentrePractitionerBar (a : Applicability) (nonParticipatingCentre physicianOrDentist nonPractisingUnder259 duringOrderedPeriod : Prop) : Prop :=
  a.verified ∧ (nonParticipatingCentre ∧ physicianOrDentist ∧ nonPractisingUnder259 ∧ duringOrderedPeriod)

/-- Section 583. Classify authorized specialized treatment service route with regulatory restrictions. -/
def authorizedSpecializedTreatmentServiceCategory (a : Applicability) (neededForListedSpecializedTreatment coveredByAuthorization compliesWithRegulatoryRestrictions : Prop) : Prop :=
  a.verified ∧ (neededForListedSpecializedTreatment ∧ coveredByAuthorization ∧ compliesWithRegulatoryRestrictions)

/-- Section 584. Agreement and professional membership prerequisite for dental treatment category. -/
def dentistTreatmentAgreementGate (a : Applicability) (authorizationHolder agreesWithMemberDentist qualifyingDentistTreatmentCategory : Prop) : Prop :=
  a.verified ∧ (authorizationHolder ∧ agreesWithMemberDentist ∧ qualifyingDentistTreatmentCategory)

/-- Section 585. Authorization limited to statutory clinical category required for covered treatment. -/
def centreClinicalAuthorizationGate (a : Applicability) (coveredInterventionCategory neededForAuthorizedSpecializedTreatment : Prop) : Prop :=
  a.verified ∧ (coveredInterventionCategory ∧ neededForAuthorizedSpecializedTreatment)

/-- Section 586. Offer associated before/after care and rehabilitation through permissible service route. -/
def nonParticipatingCentreAssociatedServicesDuty (a : Applicability) (nonParticipatingCentre receivedCoveredSpecializedTreatment : Prop) : Prop :=
  a.verified ∧ (nonParticipatingCentre ∧ receivedCoveredSpecializedTreatment)

/-- Section 587. Holder ensures recognized quality and infection-control governance practices. -/
def specializedCentreRecognizedPracticeDuty (a : Applicability) (holdsSpecializedCentreAuthorization : Prop) : Prop :=
  a.verified ∧ (holdsSpecializedCentreAuthorization)

/-- Section 588. Senior officer assigns responsibility for recognized infection-control governance. -/
def specializedCentreOfficerAssignsPracticeOversight (a : Applicability) (mostSeniorOfficerOfSpecializedCentreHolder : Prop) : Prop :=
  a.verified ∧ (mostSeniorOfficerOfSpecializedCentreHolder)

/-- Section 589. If commenced, holder and territorial institution must agree on provision of advisory physician services. -/
def specializedCentreTerritorialAdvisoryAgreementDuty (a : Applicability) (provisionVerifiedInForce specializedCentreHolder territorialInstitutionForRegion : Prop) : Prop :=
  a.verified ∧ (provisionVerifiedInForce ∧ specializedCentreHolder ∧ territorialInstitutionForRegion)

/-- Section 590. Remote insured service barred unless Santé Québec’s regulatory exception applies. -/
def participatingCentreRemoteInsuredServicesBar (a : Applicability) (insuredService remoteDelivery professionalPractisesAtParticipatingCentre regulatoryException : Prop) : Prop :=
  a.verified ∧ (insuredService ∧ remoteDelivery ∧ professionalPractisesAtParticipatingCentre ∧ ¬ regulatoryException)

/-- Section 591. Appointment must select physician practising within centre. -/
def specializedCentreDirectorAppointment (a : Applicability) (holderAppointsDirector directorPhysicianPractisesAtCentre : Prop) : Prop :=
  a.verified ∧ (holderAppointsDirector ∧ directorPhysicianPractisesAtCentre)

/-- Section 592. Annual report due by March 31 without identifying clients. -/
def specializedCentreAnnualReportDeadline (a : Applicability) (reportDay march31 : Nat) (precedingCalendarYearActivityReport noClientIdentifiable : Prop) : Prop :=
  a.verified ∧ (reportDay ≤ march31 ∧ precedingCalendarYearActivityReport ∧ noClientIdentifiable)

/-- Section 593. Apply for revocation at least 60 days before planned cessation. -/
def specializedCentreCessationApplicationDeadline (a : Applicability) (applicationDay intendedCessationDay : Nat) (holderIntendsCessation : Prop) : Prop :=
  a.verified ∧ (holderIntendsCessation ∧ applicationDay + 60 ≤ intendedCessationDay)

/-- Section 594. Santé Québec may prescribe other operating conditions by regulation. -/
def specializedCentreRegulationOperatingConditions (a : Applicability) (otherSpecializedCentreOperatingCondition : Prop) : Prop :=
  a.verified ∧ (otherSpecializedCentreOperatingCondition)

/-- Section 595. Ordinary category-specific health and social authorization criteria. -/
def seniorsResidenceOrdinaryAuthorizationCriteria (a : Applicability) (applicantMeetsHealthCriteriaForCategory applicantMeetsSocialCriteriaForCategory : Prop) : Prop :=
  a.verified ∧ (applicantMeetsHealthCriteriaForCategory ∧ applicantMeetsSocialCriteriaForCategory)

/-- Section 596. Authorization must state location and applicable categories. -/
def seniorsResidenceAuthorizationContent (a : Applicability) (specifiesResidenceSite specifiesAllApplicableCategories : Prop) : Prop :=
  a.verified ∧ (specifiesResidenceSite ∧ specifiesAllApplicableCategories)

/-- Section 597. Initial temporary authorization period may not exceed a year. -/
def temporarySeniorsResidenceInitialValidity (a : Applicability) (years : Std.Internal.Rat) (temporaryAuthorization : Prop) : Prop :=
  a.verified ∧ (temporaryAuthorization ∧ years ≤ 1)

/-- Section 598. Regular authorization lasts four years and may be renewed. -/
def regularSeniorsResidenceAuthorizationValidity (a : Applicability) (years : Nat) (regularAuthorization : Prop) : Prop :=
  a.verified ∧ (regularAuthorization ∧ years = 4)

/-- Section 599. Renew unless previously revoked without finality or lawful nonrenewal decided. -/
def regularSeniorsResidenceRenewalDuty (a : Applicability) (endOfValidity priorRevocationNotFinal lawfulNonrenewalDecision : Prop) : Prop :=
  a.verified ∧ (endOfValidity ∧ ¬ priorRevocationNotFinal ∧ ¬ lawfulNonrenewalDecision)

/-- Section 600. Notify start of renewal process at least six months before decision. -/
def regularSeniorsResidenceRenewalNoticeGate (a : Applicability) (regularAuthorizationRenewal sixMonthsAdvanceNotice : Prop) : Prop :=
  a.verified ∧ (regularAuthorizationRenewal ∧ sixMonthsAdvanceNotice)

/-- Section 601. Before refusing residence authorization, give written prior notice and at least ten days for observations. -/
def seniorsResidenceRefusalObservationPeriod (a : Applicability) (daysAllowed : Nat) (priorWrittenNotice contemplatedRefusal : Prop) : Prop :=
  a.verified ∧ (contemplatedRefusal ∧ priorWrittenNotice ∧ 10 ≤ daysAllowed)

/-- Section 602. Transfer requires written permission and prescribed transferee eligibility. -/
def seniorsResidenceTransferPermissionGate (a : Applicability) (seniorsResidenceAuthorizationTransfer writtenPermissionFromSanteQuebec proposedTransfereeMeetsRegulation : Prop) : Prop :=
  a.verified ∧ (seniorsResidenceAuthorizationTransfer ∧ writtenPermissionFromSanteQuebec ∧ proposedTransfereeMeetsRegulation)

/-- Section 603. Category regulation must prescribe health/social criteria and minimum continuous supervision staffing. -/
def residenceRegulationMinimumSupervisionContents (a : Applicability) (categoryOperatingRegulation specifiesHealthAndSocialCriteria prescribesMinimumContinuousStaffing : Prop) : Prop :=
  a.verified ∧ (categoryOperatingRegulation ∧ specifiesHealthAndSocialCriteria ∧ prescribesMinimumContinuousStaffing)

/-- Section 604. Santé Québec can require greater continuous presence based on layout or clientele. -/
def increasedResidenceMinimumSupervisionPower (a : Applicability) (prescribed proposed : Nat) (residenceHolder santeQuebecFindsLayoutOrClienteleMakesMinimumInadequate : Prop) : Prop :=
  a.verified ∧ (residenceHolder ∧ santeQuebecFindsLayoutOrClienteleMakesMinimumInadequate ∧ prescribed < proposed)

/-- Section 605. Private seniors’ residence holder ensures recognized service and infection-control governance. -/
def seniorsResidenceRecognizedPracticeComplianceDuty (a : Applicability) (holdsPrivateSeniorsResidenceAuthorization : Prop) : Prop :=
  a.verified ∧ (holdsPrivateSeniorsResidenceAuthorization)

/-- Section 606. Senior officer assigns recognized-practice compliance and oversight. -/
def seniorsResidenceOfficerAssignsPracticeOversight (a : Applicability) (mostSeniorOfficerOfResidenceHolder : Prop) : Prop :=
  a.verified ∧ (mostSeniorOfficerOfResidenceHolder)

/-- Section 607. If commenced, holder and territorial institution must agree on physician advisory services. -/
def seniorsResidenceTerritorialAdvisoryAgreementDuty (a : Applicability) (provisionVerifiedInForce seniorsResidenceHolder territorialInstitutionForRegion : Prop) : Prop :=
  a.verified ∧ (provisionVerifiedInForce ∧ seniorsResidenceHolder ∧ territorialInstitutionForRegion)

/-- Section 608. Prior revocation application at least nine months before planned cessation, with plan attached. -/
def seniorsResidenceCessationApplication (a : Applicability) (plansFullOrPartialCessation filedAtLeastNineMonthsBefore planAttached : Prop) : Prop :=
  a.verified ∧ (plansFullOrPartialCessation ∧ filedAtLeastNineMonthsBefore ∧ planAttached)

/-- Section 609. Transfer or title extinction makes new lessor subject to cessation regime if prior plan absent. -/
def newLessorCessationRuleApplies (a : Applicability) (transferOrTitleExtinction newLessor priorOperatorDidNotSendRequiredPlanInTime : Prop) : Prop :=
  a.verified ∧ (transferOrTitleExtinction ∧ newLessor ∧ priorOperatorDidNotSendRequiredPlanInTime)

/-- Section 610. Annual March 31 prescribed update return duty. -/
def seniorsResidenceAnnualReturnGate (a : Applicability) (holderOfSeniorsResidenceAuthorization scheduledMarch31Return : Prop) : Prop :=
  a.verified ∧ (holderOfSeniorsResidenceAuthorization ∧ scheduledMarch31Return)

/-- Section 611. Division III rules apply to resources offering lodging with necessary adaptations. -/
def resourceOfferingLodgingImportedConditions (a : Applicability) (resourceOffersLodging regulationWithinDivisionIII : Prop) : Prop :=
  a.verified ∧ (resourceOffersLodging ∧ regulationWithinDivisionIII)

/-- Section 612. Required authorization particulars for institution and facilities. -/
def privateInstitutionAuthorizationRequiredInformation (a : Applicability) (specifiesInstitutionName specifiesComparableServicesAndClasses specifiesFacilityLocations statesFacilityOperatingNames specifiesBedsIfApplicable : Prop) : Prop :=
  a.verified ∧ (specifiesInstitutionName ∧ specifiesComparableServicesAndClasses ∧ specifiesFacilityLocations ∧ statesFacilityOperatingNames ∧ specifiesBedsIfApplicable)

/-- Section 613. Private institution authorization continues until revoked. -/
def privateInstitutionContinuedAuthorization (a : Applicability) (authorizationIssued revoked : Prop) : Prop :=
  a.verified ∧ (authorizationIssued ∧ ¬ revoked)

/-- Section 614. Residential and long-term care may be offered only by institution under agreement. -/
def privateInstitutionLongTermCareAgreementGate (a : Applicability) (privateInstitution offersResidentialLongTermCare institutionUnderAgreement : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ offersResidentialLongTermCare ∧ institutionUnderAgreement)

/-- Section 615. Clinical procedure authority applies only to covered categories necessary for qualifying service. -/
def privateInstitutionClinicalAuthorizationGate (a : Applicability) (privateInstitutionAuthorization scheduledInterventionCategory necessaryForComparableHospitalGroupService : Prop) : Prop :=
  a.verified ∧ (privateInstitutionAuthorization ∧ scheduledInterventionCategory ∧ necessaryForComparableHospitalGroupService)

/-- Section 616. Apply section 608 when institution plans to stop non-short-term lodging services. -/
def privateInstitutionLodgingCessationGate (a : Applicability) (privateInstitution intendsToCeaseLodging lodgingNotRequiredForShortTermAdmission : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ intendsToCeaseLodging ∧ lodgingNotRequiredForShortTermAdmission)

/-- Section 617. Covered authorization transferable only to community organization with written permission. -/
def communityOrganizationAuthorizationTransferGate (a : Applicability) (coveredCommunityOrganizationAuthorization transfereeCommunityOrganization writtenPermissionFromSanteQuebec : Prop) : Prop :=
  a.verified ∧ (coveredCommunityOrganizationAuthorization ∧ transfereeCommunityOrganization ∧ writtenPermissionFromSanteQuebec)

/-- Section 618. Community organization ensures recognized quality and infection-control governance for covered services. -/
def communityOrganizationRecognizedPracticesDuty (a : Applicability) (organizationOffersStatutoryPregnancyTerminationServices : Prop) : Prop :=
  a.verified ∧ (organizationOffersStatutoryPregnancyTerminationServices)

/-- Section 619. Senior officer assigns governance responsibilities for statutory infection-prevention practices. -/
def communityOrganizationOfficerAssignsPracticeOversight (a : Applicability) (mostSeniorOfficerOfOrganizationOfferingCoveredServices : Prop) : Prop :=
  a.verified ∧ (mostSeniorOfficerOfOrganizationOfferingCoveredServices)

/-- Section 620. If commenced, organization and territorial institution must agree on physician advisory services. -/
def communityOrganizationTerritorialAdvisoryAgreementDuty (a : Applicability) (provisionVerifiedInForce organizationOffersCoveredServices territorialInstitutionForRegion : Prop) : Prop :=
  a.verified ∧ (provisionVerifiedInForce ∧ organizationOffersCoveredServices ∧ territorialInstitutionForRegion)

/-- Section 621. Assign organizational and quality responsibilities to practising professionals according to competence. -/
def communityOrganizationProfessionalResponsibilitiesAssignment (a : Applicability) (communityOrganizationOfferingCoveredServices professionalPractisesWithinOrganization responsibilityWithinCompetence : Prop) : Prop :=
  a.verified ∧ (communityOrganizationOfferingCoveredServices ∧ professionalPractisesWithinOrganization ∧ responsibilityWithinCompetence)

/-- Section 622. Classify revocation as voluntary when pronounced on holder application. -/
def voluntaryAuthorizationRevocationClassification (a : Applicability) (santeQuebecRevoked pursuantToHoldersApplication : Prop) : Prop :=
  a.verified ∧ (santeQuebecRevoked ∧ pursuantToHoldersApplication)

/-- Section 623. Premises-based partial revocation affects all activities in selected covered premises. -/
def partialRevocationByPremises (a : Applicability) (partialRevocation premisesWithinScope allActivitiesInThosePremisesAffected : Prop) : Prop :=
  a.verified ∧ (partialRevocation ∧ premisesWithinScope ∧ allActivitiesInThosePremisesAffected)

/-- Section 624. Finality after undertaken services are resolved and applicable cessation conditions are met. -/
def revocationFinality (a : Applicability) (revocationOrNonrenewal outstandingUndertakenServices cessationConditionsApplicable applicableConditionsSatisfied : Prop) : Prop :=
  a.verified ∧ (revocationOrNonrenewal ∧ ¬ outstandingUndertakenServices ∧ (¬ cessationConditionsApplicable ∨ applicableConditionsSatisfied))

/-- Section 625. New-client services prohibited during pending enforcement or suspension absent existing-right exception. -/
def newClientServicesProhibition (a : Applicability) (revocationNonrenewalPendingOrSuspensionActive offerOrUndertakingToNewClient coveredActivities respectsExistingRight : Prop) : Prop :=
  a.verified ∧ (revocationNonrenewalPendingOrSuspensionActive ∧ offerOrUndertakingToNewClient ∧ coveredActivities ∧ ¬ respectsExistingRight)

/-- Section 626. Selected revocation grounds for loss of qualifications, operating noncompliance or breached obligations. -/
def generalRevocationGround (a : Applicability) (coveredAuthorization holderNoLongerMeetsEligibility failsOperatingConditions failsStatutoryHolderObligations : Prop) : Prop :=
  a.verified ∧ (coveredAuthorization ∧ (holderNoLongerMeetsEligibility ∨ failsOperatingConditions ∨ failsStatutoryHolderObligations))

/-- Section 627. Professional order finding supports suspension, revocation or nonrenewal. -/
def specializedCentreProfessionalOrderEnforcementGround (a : Applicability) (specializedCentre boardOfProfessionalOrderFindsInadequateQualityOrSafety : Prop) : Prop :=
  a.verified ∧ (specializedCentre ∧ boardOfProfessionalOrderFindsInadequateQualityOrSafety)

/-- Section 628. Failure to address covered maltreatment supports private institution revocation or suspension. -/
def privateInstitutionMaltreatmentEnforcementGround (a : Applicability) (privateInstitution informedOfStatutoryMaltreatment holderFailedToTakeNecessaryMeasures : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ informedOfStatutoryMaltreatment ∧ holderFailedToTakeNecessaryMeasures)

/-- Section 629. Authorize revocation or suspension for practices inconsistent with private institution mission. -/
def privateInstitutionMissionEnforcementGround (a : Applicability) (privateInstitution incompatiblePractice toleratesIncompatibleSituation : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ (incompatiblePractice ∨ toleratesIncompatibleSituation))

/-- Section 630. Santé Québec may order corrective measures rather than specified enforcement. -/
def correctiveMeasureInsteadOfEnforcement (a : Applicability) (statutoryGroundForSuspensionRevocationOrNonrenewal proposedCorrectionAddressesGround : Prop) : Prop :=
  a.verified ∧ (statutoryGroundForSuspensionRevocationOrNonrenewal ∧ proposedCorrectionAddressesGround)

/-- Section 631. Written prior notice and at least ten days for observations. -/
def enforcementPriorNoticeObservationPeriod (a : Applicability) (daysAllowed : Nat) (contemplatedSuspensionForcedRevocationOrNonrenewal writtenPriorNotice : Prop) : Prop :=
  a.verified ∧ (contemplatedSuspensionForcedRevocationOrNonrenewal ∧ writtenPriorNotice ∧ 10 ≤ daysAllowed)

/-- Section 632. Forced revocation and nonrenewal decisions must specify cessation deadline. -/
def enforcementDecisionCessationDeadlineContents (a : Applicability) (forcedRevocationOrNonrenewal decisionSpecifiesCessationTimeLimit : Prop) : Prop :=
  a.verified ∧ (forcedRevocationOrNonrenewal ∧ decisionSpecifiesCessationTimeLimit)

/-- Section 633. Holder must receive written notice of covered enforcement decisions. -/
def enforcementWrittenDecisionDuty (a : Applicability) (nonrenewal suspension forcedRevocation : Prop) : Prop :=
  a.verified ∧ (nonrenewal ∨ suspension ∨ forcedRevocation)

/-- Section 634. Operator may contest within 60 days of notification. -/
def operatorEnforcementContestDeadline (a : Applicability) (notificationDay contestDay : Nat) (operator coveredSuspensionForcedRevocationOrNonrenewal : Prop) : Prop :=
  a.verified ∧ (operator ∧ coveredSuspensionForcedRevocationOrNonrenewal ∧ notificationDay ≤ contestDay ∧ contestDay ≤ notificationDay + 60)

/-- Section 635. Successor route requires appropriate authorization and assumption of existing service obligations. -/
def voluntaryRevocationSuccessorArrangements (a : Applicability) (holderApplied appropriateAuthorizedSuccessor arrangedSuccessionToActivities successorAssumesOutstandingServiceObligations : Prop) : Prop :=
  a.verified ∧ (holderApplied ∧ appropriateAuthorizedSuccessor ∧ arrangedSuccessionToActivities ∧ successorAssumesOutstandingServiceObligations)

/-- Section 636. Partial revocation application must identify affected places or services. -/
def partialRevocationApplicationScope (a : Applicability) (holderRequestsPartialRevocation listsAffectedPlacesPremisesFacilitiesOrClasses : Prop) : Prop :=
  a.verified ∧ (holderRequestsPartialRevocation ∧ listsAffectedPlacesPremisesFacilitiesOrClasses)

/-- Section 637. Grant only on demonstrating a qualifying ground in section 635. -/
def voluntaryRevocationDecisionGate (a : Applicability) (revocationApplication applicantDemonstratesSection635Condition : Prop) : Prop :=
  a.verified ∧ (revocationApplication ∧ applicantDemonstratesSection635Condition)

/-- Section 638. Operator must immediately inform clientele of covered decision. -/
def enforcementClientNoticeDuty (a : Applicability) (operatorReceivedSuspensionRevocationOrNonrenewalDecision : Prop) : Prop :=
  a.verified ∧ (operatorReceivedSuspensionRevocationOrNonrenewalDecision)

/-- Section 639. Santé Québec may claim costs of applying cessation conditions from operator. -/
def cessationExpensesRecoverable (a : Applicability) (santeQuebecIncurredCostsApplyingCessationConditions : Prop) : Prop :=
  a.verified ∧ (santeQuebecIncurredCostsApplyingCessationConditions)

/-- Section 640. Lease termination notice at least 15 days before leaving and no later than 60 days after activities cease. -/
def residentLeaseTerminationNoticeWindow (a : Applicability) (noticeDay departureDay cessationDay : Nat) (tenantOfCoveredResidence revokedOrNotRenewed noticeStatesDepartureDate : Prop) : Prop :=
  a.verified ∧ (tenantOfCoveredResidence ∧ revokedOrNotRenewed ∧ noticeStatesDepartureDate ∧ noticeDay + 15 ≤ departureDay ∧ noticeDay ≤ cessationDay + 60)

/-- Section 641. Santé Québec must take steps to inform residents and may request contact details. -/
def residentCessationInformationDuty (a : Applicability) (lodgedInCoveredPrivateInstitutionResourceOrResidence operationsCeasing : Prop) : Prop :=
  a.verified ∧ (lodgedInCoveredPrivateInstitutionResourceOrResidence ∧ operationsCeasing)

/-- Section 642. Publication must include holder name, attestation and applicable section 564 conditions. -/
def publishedAuthorizationCoreInformation (a : Applicability) (authorizationGrantedUnderTitle publishesHolderName publishesAttestationInformation publishesApplicable564Conditions : Prop) : Prop :=
  a.verified ∧ (authorizationGrantedUnderTitle ∧ publishesHolderName ∧ publishesAttestationInformation ∧ publishesApplicable564Conditions)

/-- Section 643. Regulation may govern qualifications, fees and supporting material for authorized applications. -/
def applicationRequirementsRegulationPower (a : Applicability) (applicationForAuthorizationRenewalOrModification regulatesApplicationConsiderationRequirements : Prop) : Prop :=
  a.verified ∧ (applicationForAuthorizationRenewalOrModification ∧ regulatesApplicationConsiderationRequirements)

/-- Section 644. Required reports generally public subject to personal information and specific limits. -/
def requiredReportsPublicSubjectToPrivacy (a : Applicability) (requiredInformationCoveredBySection sentToSanteQuebec protectedPersonalInformation : Prop) : Prop :=
  a.verified ∧ (requiredInformationCoveredBySection ∧ sentToSanteQuebec ∧ ¬ protectedPersonalInformation)

/-- Section 645. Police verification procedures must be covered by Public Security framework agreement. -/
def securityVerificationFrameworkAgreementDuty (a : Applicability) (policeVerificationForCoveredAuthorization statutorySecurityAndQualificationChecks : Prop) : Prop :=
  a.verified ∧ (policeVerificationForCoveredAuthorization ∧ statutorySecurityAndQualificationChecks)

/-- Section 646. Prohibit identifying users or clients from required information. -/
def requiredReportsNoClientIdentification (a : Applicability) (requiredUnderSection644Or643_1_3 userOrClientIdentifiable : Prop) : Prop :=
  a.verified ∧ (requiredUnderSection644Or643_1_3 ∧ userOrClientIdentifiable)

/-- Section 647. Assistance for covered difficulties governed by agreement specifying nature, duration and expected results. -/
def providerAssistanceAgreement (a : Applicability) (coveredAuthorizedProvider relevantServiceOrOperationalDifficulties assistanceAgreement specifiesNatureDurationExpectedResults : Prop) : Prop :=
  a.verified ∧ (coveredAuthorizedProvider ∧ relevantServiceOrOperationalDifficulties ∧ assistanceAgreement ∧ specifiesNatureDurationExpectedResults)

/-- Section 648. Santé Québec may appoint up to two observers for serious service or operational difficulties. -/
def privateInstitutionObserverLimit (a : Applicability) (observers : Nat) (privateInstitution seriousServiceOrOperationalDifficulties : Prop) : Prop :=
  a.verified ∧ (privateInstitution ∧ seriousServiceOrOperationalDifficulties ∧ observers ≤ 2)

/-- Section 649. Ensure relocation assistance when needed on specified enforcement decision. -/
def relocationAssistanceDuty (a : Applicability) (coveredSuspensionOrRevocationDecision residentOrLodgedPerson needsRelocationAssistance : Prop) : Prop :=
  a.verified ∧ (coveredSuspensionOrRevocationDecision ∧ residentOrLodgedPerson ∧ needsRelocationAssistance)

/-- Section 650. Santé Québec may seek board opinion on service quality and safety. -/
def professionalOrderQualityOpinionPower (a : Applicability) (coveredCentreInstitutionOrOrganization servicesProvidedByOrderMembers requestsQualityOrSafetyOpinion : Prop) : Prop :=
  a.verified ∧ (coveredCentreInstitutionOrOrganization ∧ servicesProvidedByOrderMembers ∧ requestsQualityOrSafetyOpinion)

/-- Section 651. Initial provisional administration period not exceeding 180 days on qualifying grounds. -/
def provisionalAdministrationMaxPeriod (a : Applicability) (days : Nat) (coveredProvider verifiedStatutoryGround : Prop) : Prop :=
  a.verified ∧ (coveredProvider ∧ verifiedStatutoryGround ∧ days ≤ 180)

/-- Section 652. Operator retains unsuspended powers under provisional administration. -/
def operatorRetainsUnsuspendedPowers (a : Applicability) (provisionalAdministratorDesignated powerSuspended : Prop) : Prop :=
  a.verified ∧ (provisionalAdministratorDesignated ∧ ¬ powerSuspended)

/-- Section 653. Santé Québec provides report copy and at least fifteen days for observations. -/
def provisionalReportObservationPeriod (a : Applicability) (daysAllowed : Nat) (operatorSentPreliminaryReport : Prop) : Prop :=
  a.verified ∧ (operatorSentPreliminaryReport ∧ 15 ≤ daysAllowed)

/-- Section 654. Santé Québec may continue or end interim administration after reviewing report, recommendations and observations. -/
def provisionalAdministrationContinuationGate (a : Applicability) (receivedPreliminaryReport receivedRecommendations consideredOperatorObservations : Prop) : Prop :=
  a.verified ∧ (receivedPreliminaryReport ∧ receivedRecommendations ∧ consideredOperatorObservations)

/-- Section 655. Santé Québec may terminate provisional administration after final report. -/
def endProvisionalAdministrationAfterFinalReport (a : Applicability) (finalAdministratorReportReceived : Prop) : Prop :=
  a.verified ∧ (finalAdministratorReportReceived)

/-- Section 656. Concerned operator bears provisional administration costs, fees and expenses. -/
def operatorLiableForProvisionalAdministrationCosts (a : Applicability) (concernedOperator costsFeesOrExpensesOfProvisionalAdministration : Prop) : Prop :=
  a.verified ∧ (concernedOperator ∧ costsFeesOrExpensesOfProvisionalAdministration)

/-- Section 657. Good-faith conduct in provisional administrator’s function protected from judicial proceedings. -/
def provisionalAdministratorGoodFaithImmunity (a : Applicability) (actOrOmissionInExerciseOfFunctions performedOrOmittedInGoodFaith : Prop) : Prop :=
  a.verified ∧ (actOrOmissionInExerciseOfFunctions ∧ performedOrOmittedInGoodFaith)

/-- Section 658. Health or safety danger based on reasonable grounds permits relocation subject to statutory procedure. -/
def dangerBasedRelocationGate (a : Applicability) (residentOrLodgedPersonCovered reasonableGroundsOfDangerFromOperatorPracticesOrSituation : Prop) : Prop :=
  a.verified ∧ (residentOrLodgedPersonCovered ∧ reasonableGroundsOfDangerFromOperatorPracticesOrSituation)

/-- Section 659. Rent exemption during covered evacuation. -/
def evacuatedResidenceRentExemption (a : Applicability) (privateSeniorsResidenceResident evacuatedUnder658 duringEvacuation : Prop) : Prop :=
  a.verified ∧ (privateSeniorsResidenceResident ∧ evacuatedUnder658 ∧ duringEvacuation)

/-- Section 660. Santé Québec may evacuate and relocate covered people where operator lacks authorization. -/
def unauthorizedOperatorRelocationGate (a : Applicability) (enterpriseInEnumeratedCategory operatedWithoutAuthorization residentOrLodgedPerson : Prop) : Prop :=
  a.verified ∧ (enterpriseInEnumeratedCategory ∧ operatedWithoutAuthorization ∧ residentOrLodgedPerson)

/-- Section 661. Ordinary uncontested section 660 evacuation requires ten-day lapse and tribunal authorization. -/
def uncontestedEvacuationTribunalPermission (a : Applicability) (elapsedDays : Nat) (notifiedUnder660 noProceedingInTenDays tribunalAuthorization separateDangerRoute : Prop) : Prop :=
  a.verified ∧ (notifiedUnder660 ∧ 10 ≤ elapsedDays ∧ noProceedingInTenDays ∧ tribunalAuthorization ∧ ¬ separateDangerRoute)

/-- Section 662. Clinical categories may be provided only under specified authorization or public institution exception. -/
def listedClinicalInterventionOutsideAuthorizedSettingBar (a : Applicability) (coveredStatutoryIntervention compliesWith585Or615 providedInPublicInstitution : Prop) : Prop :=
  a.verified ∧ (coveredStatutoryIntervention ∧ ¬ compliesWith585Or615 ∧ ¬ providedInPublicInstitution)

/-- Section 663. Non-practising physician or dentist personally barred during statutory period. -/
def practitionerPersonalCentrePracticeBar (a : Applicability) (physicianOrDentist nonPractisingUnder259 withinDeterminedPeriod practisesAtSpecializedCentre : Prop) : Prop :=
  a.verified ∧ (physicianOrDentist ∧ nonPractisingUnder259 ∧ withinDeterminedPeriod ∧ practisesAtSpecializedCentre)

/-- Section 664. Prohibit regulated operations and claims of authorization when lacking authorization. -/
def unlicensedRegulatedEnterpriseOrRepresentationBar (a : Applicability) (requiresSanteQuebecAuthorization operatesOrCarriesOn representsAuthorized holdsRequiredAuthorization : Prop) : Prop :=
  a.verified ∧ (requiresSanteQuebecAuthorization ∧ (operatesOrCarriesOn ∨ representsAuthorized) ∧ ¬ holdsRequiredAuthorization)

/-- Section 665. Statutorily reserved names require corresponding authorization. -/
def protectedPrivateResidenceOrCentreNameBar (a : Applicability) (usesProtectedPrivateResidenceOrCentreName holdsMatchingAuthorization : Prop) : Prop :=
  a.verified ∧ (usesProtectedPrivateResidenceOrCentreName ∧ ¬ holdsMatchingAuthorization)

/-- Section 666. Protection for listed establishment names, subject to named statutory exceptions. -/
def protectedInstitutionalNameBar (a : Applicability) (operatesFacilityOrActivity usesListedInstitutionalName holdsPrivateInstitutionAuthorization statutoryNamingException : Prop) : Prop :=
  a.verified ∧ (operatesFacilityOrActivity ∧ usesListedInstitutionalName ∧ ¬ holdsPrivateInstitutionAuthorization ∧ ¬ statutoryNamingException)

/-- Section 667. Regulation-reserved words may be used only with required authorization. -/
def regulationReservedNameBar (a : Applicability) (activityUsesNameReservedByRegulation holdsRequiredAuthorization : Prop) : Prop :=
  a.verified ∧ (activityUsesNameReservedByRegulation ∧ ¬ holdsRequiredAuthorization)

/-- Section 667.1. Ministerial premises authorization required outside Santé Québec facility, excluding mobile units. -/
def supervisedConsumptionPremisesAuthorizationGate (a : Applicability) (offersSupervisedConsumptionServices outsideSanteQuebecMaintainedFacility mobileUnit : Prop) : Prop :=
  a.verified ∧ (offersSupervisedConsumptionServices ∧ outsideSanteQuebecMaintainedFacility ∧ ¬ mobileUnit)

/-- Section 667.2. Applicant must have future right of use and submit to Santé Québec. -/
def premisesApplicationApplicantEligibility (a : Applicability) (sendsApplicationToSanteQuebec rightToUsePremisesWhenServicesOffered : Prop) : Prop :=
  a.verified ∧ (sendsApplicationToSanteQuebec ∧ rightToUsePremisesWhenServicesOffered)

/-- Section 667.3. Application requires applicant identification/contact details and exact premises address. -/
def premisesApplicationRequiredInformation (a : Applicability) (applicantNameAndContactInfo exactPremisesAddress : Prop) : Prop :=
  a.verified ∧ (applicantNameAndContactInfo ∧ exactPremisesAddress)

/-- Section 667.4. Attach occupancy evidence, impact analysis and mitigation plan. -/
def premisesApplicationAttachments (a : Applicability) (evidenceOfRightToUsePremises impactAnalysis actionPlanAttached : Prop) : Prop :=
  a.verified ∧ (evidenceOfRightToUsePremises ∧ impactAnalysis ∧ actionPlanAttached)

/-- Section 667.5. Santé Québec forwards documented application to Minister. -/
def premisesApplicationReferralDuty (a : Applicability) (requiredInformationProvided requiredAttachmentsIncluded : Prop) : Prop :=
  a.verified ∧ (requiredInformationProvided ∧ requiredAttachmentsIncluded)

/-- Section 667.6. Requires agency cooperation and a citizen participation mechanism in the plan. -/
def premisesCohabitationPlanParticipants (a : Applicability) (cooperatesWithApplicant cooperatesWithAffectedMunicipality cooperatesWithCompetentPoliceForce cohabitationPlanIncludesCitizenParticipation : Prop) : Prop :=
  a.verified ∧ (cooperatesWithApplicant ∧ cooperatesWithAffectedMunicipality ∧ cooperatesWithCompetentPoliceForce ∧ cohabitationPlanIncludesCitizenParticipation)

/-- Section 667.7. Minister may request documents and information necessary to evaluate application. -/
def ministerialPremisesAdditionalInformationPower (a : Applicability) (premisesAuthorizationApplication considersInformationNecessaryToEvaluate : Prop) : Prop :=
  a.verified ∧ (premisesAuthorizationApplication ∧ considersInformationNecessaryToEvaluate)

/-- Section 667.8. No grant for premises on land of listed education or childcare place or within its contiguous statutory 150-metre band. -/
def schoolNeighbourhoodPremisesRestriction (a : Applicability) (premisesOnListedPlaceLand premisesInContiguousStatutory150MetreBand : Prop) : Prop :=
  a.verified ∧ (premisesOnListedPlaceLand ∨ premisesInContiguousStatutory150MetreBand)

/-- Section 667.9. Mandatory consultation with both Ministers and affected municipality before grant. -/
def premisesAuthorizationConsultationDuty (a : Applicability) (beforeGranting consultsEducationMinister consultsFamiliesMinister consultsMunicipality : Prop) : Prop :=
  a.verified ∧ (beforeGranting ∧ consultsEducationMinister ∧ consultsFamiliesMinister ∧ consultsMunicipality)

/-- Section 667.10. Power to attach service-continuity condition to premises authorization. -/
def premisesContinuityConditionPower (a : Applicability) (conditionAttachedToPremisesAuthorization ministerConsidersConditionAppropriateForServiceContinuity : Prop) : Prop :=
  a.verified ∧ (conditionAttachedToPremisesAuthorization ∧ ministerConsidersConditionAppropriateForServiceContinuity)

/-- Section 667.11. Attestation states holder, address, date, action-plan measures and conditions. -/
def premisesAuthorizationDocumentContents (a : Applicability) (grantedAuthorization statesHolderName statesExactPremisesAddress statesGrantDate statesActionPlanMeasures statesAnyConditions : Prop) : Prop :=
  a.verified ∧ (grantedAuthorization ∧ statesHolderName ∧ statesExactPremisesAddress ∧ statesGrantDate ∧ statesActionPlanMeasures ∧ statesAnyConditions)

/-- Section 667.12. Contemplated refusal requires written advance notice and at least 30 days for observations. -/
def premisesRefusalPriorNoticeObservationPeriod (a : Applicability) (daysAllowed : Nat) (priorWrittenNotice contemplatedPremisesRefusal : Prop) : Prop :=
  a.verified ∧ (contemplatedPremisesRefusal ∧ priorWrittenNotice ∧ 30 ≤ daysAllowed)

/-- Section 667.13. Condition changes require written notice and at least 30 days for observations except where granting holder’s request. -/
def premisesConditionChangePriorNotice (a : Applicability) (daysAllowed : Nat) (ministerChangingConditions grantsHoldersRequest priorWrittenNotice : Prop) : Prop :=
  a.verified ∧ (ministerChangingConditions ∧ ¬ grantsHoldersRequest ∧ priorWrittenNotice ∧ 30 ≤ daysAllowed)

/-- Section 667.14. Holder must keep services inside authorized location and comply with attached terms and plan. -/
def premisesAuthorizationOperatingDuty (a : Applicability) (servicesOnlyInsideAuthorizedPremises compliesWithAuthorizationConditions implementsActionPlanMeasures : Prop) : Prop :=
  a.verified ∧ (servicesOnlyInsideAuthorizedPremises ∧ compliesWithAuthorizationConditions ∧ implementsActionPlanMeasures)

/-- Section 667.15. Inactivity revocation requires application, both six-month tests and no pending steps. -/
def inactivePremisesPermissionRevocationGate (a : Applicability) (interestedPersonApplied grantedMoreThanSixMonthsAgo noServiceForMoreThanSixMonths noCoveredStepsUnderway : Prop) : Prop :=
  a.verified ∧ (interestedPersonApplied ∧ grantedMoreThanSixMonthsAgo ∧ noServiceForMoreThanSixMonths ∧ noCoveredStepsUnderway)

/-- Section 667.16. Minister may revoke for failure to comply with conditions or implement action plan. -/
def premisesNoncomplianceRevocationGate (a : Applicability) (holderFailedAuthorizationConditions holderFailedToImplementActionPlanMeasures : Prop) : Prop :=
  a.verified ∧ (holderFailedAuthorizationConditions ∨ holderFailedToImplementActionPlanMeasures)

/-- Section 667.17. Written advance notice and at least 30 days for observations before specified revocation. -/
def premisesRevocationObservationPeriod (a : Applicability) (daysAllowed : Nat) (contemplatedRevocationUnder667_15Or667_16 priorWrittenNotice : Prop) : Prop :=
  a.verified ∧ (contemplatedRevocationUnder667_15Or667_16 ∧ priorWrittenNotice ∧ 30 ≤ daysAllowed)

/-- Section 667.18. Authorization ends on fourth anniversary or earlier qualifying statutory event. -/
def premisesAuthorizationEndEarliest (a : Applicability) (actualEnd fourthAnniversary : Nat) (earlierStatutoryEndDates : List Nat) : Prop :=
  a.verified ∧ (actualEnd = earlierStatutoryEndDates.foldl min fourthAnniversary)

/-- Section 667.19. Renewal application must be sent at least six months before authorization ends. -/
def premisesAuthorizationRenewalTiming (a : Applicability) (coveredAuthorization renewalApplicationSentAtLeastSixMonthsBeforeEnd : Prop) : Prop :=
  a.verified ∧ (coveredAuthorization ∧ renewalApplicationSentAtLeastSixMonthsBeforeEnd)

/-- Section 667.20. Covered ministerial decision contestable within 60 days of notice. -/
def premisesTribunalContestWindow (a : Applicability) (notificationDay contestDay : Nat) (holder coveredDecisionOrNonrenewal : Prop) : Prop :=
  a.verified ∧ (holder ∧ coveredDecisionOrNonrenewal ∧ notificationDay ≤ contestDay ∧ contestDay ≤ notificationDay + 60)

/-- Section 667.21. Delegation instrument must be published in Gazette officielle du Québec. -/
def premisesDelegationPublicationDuty (a : Applicability) (ministerialDelegationToSanteQuebecUnderTitle : Prop) : Prop :=
  a.verified ∧ (ministerialDelegationToSanteQuebecUnderTitle)

/-- Section 667.22. Santé Québec publishes address, conditions, projected end and any earlier end date. -/
def premisesAuthorizationPublicRecord (a : Applicability) (publishesExactAddress publishesApplicableConditions publishesProjectedEnd publishesEarlierActualEndIfAny : Prop) : Prop :=
  a.verified ∧ (publishesExactAddress ∧ publishesApplicableConditions ∧ publishesProjectedEnd ∧ publishesEarlierActualEndIfAny)

end QuebecLaw.HealthSystemGovernance.Provisions557To695
