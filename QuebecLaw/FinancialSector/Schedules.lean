namespace QuebecLaw.FinancialSector.Schedules

inductive ListedInstrument where
  | creditAssessmentAgents | depositInstitutionsAndProtection | derivatives | insurers
  | financialServicesCooperatives | distributionOfFinancialProductsAndServices
  | trustCompaniesAndSavingsCompanies | securities | mouvementDesjardins
  deriving DecidableEq

def scheduleOneCitation : ListedInstrument → String
  | .creditAssessmentAgents => "A-8.2"
  | .depositInstitutionsAndProtection => "I-13.2.2"
  | .derivatives => "I-14.01"
  | .insurers => "A-32.1"
  | .financialServicesCooperatives => "C-67.3"
  | .distributionOfFinancialProductsAndServices => "D-9.2"
  | .trustCompaniesAndSavingsCompanies => "S-29.02"
  | .securities => "V-1.1"
  | .mouvementDesjardins => "2000, c. 77"

def automobileInsuranceTitleListed (title : Nat) : Prop := title = 7

def retirementSavingsPlanWholeSectionListed (number : Nat) : Prop :=
  number = 14 ∨ (28 ≤ number ∧ number ≤ 44) ∨ (107 ≤ number ∧ number ≤ 109) ∨
  number = 114 ∨ number = 115 ∨ number = 122 ∨ number = 139 ∨ number = 143

def retirementSavingsPlanSection117ItemListed
    (subparagraph : Nat) (concernsInformationProvidedToAuthority : Prop) : Prop :=
  (subparagraph = 6 ∧ concernsInformationProvidedToAuthority) ∨ subparagraph = 8

inductive PredecessorBody where
  | bureauDesServicesFinanciers | chambreAssurance | commissionValeursMobilieres
  | fondsIndemnisationServicesFinanciers | inspectorGeneralFinancialInstitutions
  | institutQuebecoisPlanificationFinanciere | regieAssuranceDepots
  deriving DecidableEq

def scheduleTwoItem : PredecessorBody → Nat
  | .bureauDesServicesFinanciers => 1
  | .chambreAssurance => 2
  | .commissionValeursMobilieres => 3
  | .fondsIndemnisationServicesFinanciers => 4
  | .inspectorGeneralFinancialInstitutions => 5
  | .institutQuebecoisPlanificationFinanciere => 6
  | .regieAssuranceDepots => 7

def scheduleThreeItem : PredecessorBody → Option Nat
  | .bureauDesServicesFinanciers => some 1
  | .commissionValeursMobilieres => some 2
  | .fondsIndemnisationServicesFinanciers => some 3
  | .inspectorGeneralFinancialInstitutions => some 4
  | .regieAssuranceDepots => some 5
  | .chambreAssurance | .institutQuebecoisPlanificationFinanciere => none

inductive PriorProvision where
  | formerRevisedChapter
  | annualActSection (number : Nat)
  | annualActParagraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq

def repealScheduleLists : PriorProvision → Prop
  | .formerRevisedChapter => True
  | .annualActSection number => number = 373 ∨ number = 445 ∨ number = 730
  | .annualActParagraph number paragraph =>
      (number = 104 ∧ paragraph = 1) ∨ (number = 358 ∧ paragraph = 1) ∨
      (number = 359 ∧ paragraph = 2) ∨ (number = 374 ∧ paragraph = 2)

def repealScheduleApplies (provision : PriorProvision)
    (inForceInMarch2005 commencementOfRelevantConsolidation : Prop) : Prop :=
  repealScheduleLists provision ∧ inForceInMarch2005 ∧ commencementOfRelevantConsolidation

end QuebecLaw.FinancialSector.Schedules
