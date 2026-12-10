namespace QuebecLaw.HistoricalGovernmentAirService.Provisions041To060

inductive FormerReference where
  | supplyAndServicesMinister
  | supplyAndServicesDeputyOrDepartment
  | communicationsMinister
  | communicationsDeputyOrDepartment
  | supplyAndServicesActOrProvision
  | communicationsActOrProvision

inductive ReferenceDestination where
  | administeringMinister
  | treasuryBoardChair
  | designatedDepartmentDeputyMinister
  | designatedBodyChiefExecutive
  | treasuryBoardSecretary
  | designatedDepartment
  | designatedBody
  | treasuryBoard
  | governmentServicesActOrCorrespondingProvision
  | formerFinancialAdministrationActOrCorrespondingProvision

/-- The statutory alternatives in section 52 do not select the controlling matter. -/
def referenceDestinationListed : FormerReference → ReferenceDestination → Prop
  | .supplyAndServicesMinister, target
  | .communicationsMinister, target =>
      target = .administeringMinister ∨ target = .treasuryBoardChair
  | .supplyAndServicesDeputyOrDepartment, target
  | .communicationsDeputyOrDepartment, target =>
      target = .designatedDepartmentDeputyMinister ∨ target = .designatedBodyChiefExecutive ∨
        target = .treasuryBoardSecretary ∨ target = .designatedDepartment ∨
        target = .designatedBody ∨ target = .treasuryBoard
  | .supplyAndServicesActOrProvision, target
  | .communicationsActOrProvision, target =>
      target = .governmentServicesActOrCorrespondingProvision ∨
        target = .formerFinancialAdministrationActOrCorrespondingProvision

/-- F-3.2.2, s. 52. The controlling matter and covered document are classified inputs. -/
def historicalReferenceReadAs
    (verifiedHistoricalApplicability coveredExternalDocument contextIndicatesOtherwise
      destinationMatchesMatter : Prop) (source : FormerReference) (target : ReferenceDestination) : Prop :=
  verifiedHistoricalApplicability ∧ coveredExternalDocument ∧ ¬ contextIndicatesOtherwise ∧
    destinationMatchesMatter ∧ referenceDestinationListed source target

/-- F-3.2.2, s. 53. Covered predecessor regulations are deemed made under former chapter A-6. -/
def formerSupplyRegulationDeemedFinancialAdministrationRegulation
    (verifiedHistoricalApplicability adoptedUnderM2301ChapterTwo inForceOn1994June17 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ adoptedUnderM2301ChapterTwo ∧ inForceOn1994June17

/-- F-3.2.2, s. 54. The section 11 special funds continue the two specified predecessor funds. -/
def predecessorFundContinues
    (verifiedHistoricalApplicability section11SpecialFund predecessorEstablishedUnderM2301Section151
      predecessorEstablishedUnderM24Section22 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ section11SpecialFund ∧
    (predecessorEstablishedUnderM2301Section151 ∨ predecessorEstablishedUnderM24Section22)

/-- F-3.2.2, s. 55. The classified first Labour Code order may take effect from January 19, 1994. -/
def firstLabourCodeOrderMayTakeEffectFrom1994January19
    (verifiedHistoricalApplicability firstOrderUnderSpecifiedLabourCodeProvision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ firstOrderUnderSpecifiedLabourCodeProvision

end QuebecLaw.HistoricalGovernmentAirService.Provisions041To060
