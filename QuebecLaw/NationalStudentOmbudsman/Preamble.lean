namespace QuebecLaw.NationalStudentOmbudsman.Preamble

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- P-32.01, XML id-pr-en. The French source uses a narrow no-break space before the colon. -/
def archivedEnactingFormula : ArchiveLanguage → String
  | .french => "LE PARLEMENT DU QUÉBEC DÉCRÈTE CE QUI SUIT :"
  | .english => "THE PARLIAMENT OF QUÉBEC ENACTS AS FOLLOWS:"

/-- The enclosing id-pr node has an enacting formula and zero policy recitals. -/
def archivedRecitalCount : Nat := 0

end QuebecLaw.NationalStudentOmbudsman.Preamble
