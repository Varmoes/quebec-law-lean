namespace QuebecLaw.TransportAct.Provisions001To047


/-- Section 1. Transport means covers physical conveyance with communications excluded. -/
def meansOfTransportDefinition
    (usedForConveyance transmissionOfSignalsOrDataOnly : Prop) : Prop :=
  usedForConveyance ∧ ¬ transmissionOfSignalsOrDataOnly

/-- Section 2. Scope and remunerated automobile passenger transport exception. -/
def transportActCoverageGate
    (withinQuebecJurisdiction listedTransportVehicleRailBrokerageOrLease remuneratedAutomobilePassengerService t11_2Exception : Prop) : Prop :=
  withinQuebecJurisdiction ∧ listedTransportVehicleRailBrokerageOrLease ∧ (¬ remuneratedAutomobilePassengerService ∨ t11_2Exception)

/-- Section 3. Ministerial improvement action subject to Government approval. -/
def ministerTransportImprovementGate
    (governmentApproval : Prop) : Prop :=
  governmentApproval

/-- Section 4. Minister can withhold, cancel or reduce covered subsidies for condition breach. -/
def transportSubsidyReductionGate
    (transportSubsidy recipientNoncompliantWithCondition : Prop) : Prop :=
  transportSubsidy ∧ recipientNoncompliantWithCondition

/-- Section 4.1. Gazette-effective order can require carrier operating report on prescribed deadline and form. -/
def carrierReportOrderGate
    (gazettePublished appliesToCarrier deadlineDetermined formPrescribed : Prop) : Prop :=
  gazettePublished ∧ appliesToCarrier ∧ deadlineDetermined ∧ formPrescribed

/-- Section 4.2. Authority for published ministerial order specifying conditions and duration for unregulated safety equipment addition. -/
def schoolVehicleEquipmentOrderGate
    (carrier roadVehicleForSchoolchildren equipmentOutside5a ministerialOrder gazettePublished specifiesDurationAndConditions : Prop) : Prop :=
  carrier ∧ roadVehicleForSchoolchildren ∧ equipmentOutside5a ∧ ministerialOrder ∧ gazettePublished ∧ specifiesDurationAndConditions

/-- Section 5. Models passenger permit activity and exemptions under paragraph c. Whole section remains partial with repealed paragraphs and uncommenced paragraph a.1. -/
def permitActivityRegulationGate
    (governmentRegulation concernsPassengerPermitActivitiesOrExceptions : Prop) : Prop :=
  governmentRegulation ∧ concernsPassengerPermitActivitiesOrExceptions

/-- Section 5.1. Government regulation may confer Commission discretion for issue, renewal, reinstatement or transfer. -/
def commissionPermitDiscretionGate
    (conferredByGovernmentRegulation coveredPermitDecision : Prop) : Prop :=
  conferredByGovernmentRegulation ∧ coveredPermitDecision

/-- Section 8. Covered brokerage by-law must obtain ministerial or delegated Commission approval before effect. -/
def brokerageBylawApprovalGate
    (governmentContract brokeragePermitHolder relevantBrokerageServices approvedByMinisterOrDelegatedCommission : Prop) : Prop :=
  governmentContract ∧ brokeragePermitHolder ∧ relevantBrokerageServices ∧ approvedByMinisterOrDelegatedCommission

/-- Section 8.1. Exceptional order may suspend regulation or order within covered category and conditions. -/
def exceptionalSuspensionGate
    (governmentOrder exceptionalEvent withinDesignatedPeriod coveredCarrierCategory carrierMeetsConditions : Prop) : Prop :=
  governmentOrder ∧ exceptionalEvent ∧ withinDesignatedPeriod ∧ coveredCarrierCategory ∧ carrierMeetsConditions

/-- Section 14. Statute constitutes named Commission. -/
def commissionConstitutedName
    (name : String) : Prop :=
  name = "Commission des transports du Québec"

/-- Section 15. Required Québec City head office and Montréal office. -/
def commissionOfficesGate
    (headOfficeInQuebecCity officeInMontreal : Prop) : Prop :=
  headOfficeInQuebecCity ∧ officeInMontreal

/-- Section 16. Ordinary maximum 11 members and five-year term including president and two vice-presidents. -/
def ordinaryCommissionMembershipGate
    (governmentAppoints includesPresident includesTwoVicePresidents : Prop) (members termYears : Nat) : Prop :=
  governmentAppoints ∧ includesPresident ∧ includesTwoVicePresidents ∧ 3 ≤ members ∧ members ≤ 11 ∧ termYears ≤ 5

/-- Section 16.0.1. Separate authority to appoint additional members for dispatch of Commission business. -/
def additionalCommissionMemberGate
    (governmentDeemsNeededForDispatch governmentAppoints : Prop) : Prop :=
  governmentDeemsNeededForDispatch ∧ governmentAppoints

/-- Section 16.1. Vice-presidents allocated to head office and Montréal office. -/
def vicePresidentOfficeAllocation
    (oneAtHeadOffice otherAtMontrealOffice : Prop) : Prop :=
  oneAtHeadOffice ∧ otherAtMontrealOffice

/-- Section 17.1. Five-member quorum including president or designee; individual and specified three-member decisions are separate. -/
def commissionQuorumGate
    (members : Nat) (presidentOrDesignatedReplacement : Prop) : Prop :=
  5 ≤ members ∧ presidentOrDesignatedReplacement

/-- Section 17.2. Three review grounds for interested person when no TAQ proceeding. Clerical corrections separate. -/
def commissionReviewGround
    (interestedPerson noTribunalProceeding materialNewFact adequateReasonPartyUnableToBeHeard potentiallyInvalidatingDefect : Prop) : Prop :=
  interestedPerson ∧ noTribunalProceeding ∧ (materialNewFact ∨ adequateReasonPartyUnableToBeHeard ∨ potentiallyInvalidatingDefect)

/-- Section 17.3. Reasoned leave application notified within 30 days after decision takes effect. -/
def reviewApplicationTimely
    (statesReasons notifiedToCommission : Prop) (daysSinceDecisionEffective : Nat) : Prop :=
  statesReasons ∧ notifiedToCommission ∧ daysSinceDecisionEffective ≤ 30

/-- Section 17.4. Grant of review leave suspends execution except special urgency decision. -/
def reviewLeaveSuspendsExecution
    (leaveGranted commissionDecidesOtherwiseForSpecialUrgency : Prop) : Prop :=
  leaveGranted ∧ ¬ commissionDecidesOtherwiseForSpecialUrgency

/-- Section 17.6. Government may appoint temporary replacement and fix salary. -/
def temporaryReplacementGate
    (presidentOrMemberAbsentOrUnable governmentAppointsReplacement : Prop) : Prop :=
  presidentOrMemberAbsentOrUnable ∧ governmentAppointsReplacement

/-- Section 17.7. Designated vice-president replaces president on vacation without salary increment. -/
def presidentVacationReplacementGate
    (presidentOnVacation designatedVicePresident : Prop) : Prop :=
  presidentOnVacation ∧ designatedVicePresident

/-- Section 17.8. Delegated decision route for unopposed grantable applications; refusals go to member. -/
def designatedApplicantDecisionGate
    (consultedPresident ministerDesignatedSection19Person noOpposition applicationCanBeGranted : Prop) : Prop :=
  consultedPresident ∧ ministerDesignatedSection19Person ∧ noOpposition ∧ applicationCanBeGranted

/-- Section 17.9. Section 17.8 designee decision is Commission decision reviewable as others. -/
def designatedDecisionReviewScope
    (validDecisionBySection17_8Designee : Prop) : Prop :=
  validDecisionBySection17_8Designee

/-- Section 19. Covered Commission staff are appointed under Public Service Act. -/
def commissionStaffAppointmentGate
    (coveredStaff accordingToPublicServiceAct : Prop) : Prop :=
  coveredStaff ∧ accordingToPublicServiceAct

/-- Section 20. Members exercise duties full-time. -/
def commissionMembersFullTime
    (commissionMember fullTime : Prop) : Prop :=
  commissionMember ∧ fullTime

/-- Section 17.1. An individual decision may be made by one member. The three-member
    route applies to reviews and the specified T-11.2 decisions. -/
def specializedDecisionPanelGate (individualDecision specifiedReviewOrTransportDecision : Prop)
    (panelMembers : Nat) : Prop :=
  (individualDecision ∧ panelMembers = 1) ∨
    (specifiedReviewOrTransportDecision ∧ panelMembers = 3)

/-- Section 4.1.1, marked not in force in both archives. No application
    follows from the archived text absent independently verified commencement. -/
def deferredExpertiseOrderGate (commencementVerified designatedApplicant
    firstRegistrationApplicationOrWithinFirst30Days gazetteOrderTakesEffect : Prop) : Prop :=
  commencementVerified ∧ designatedApplicant ∧ firstRegistrationApplicationOrWithinFirst30Days ∧
    gazetteOrderTakesEffect

end QuebecLaw.TransportAct.Provisions001To047
