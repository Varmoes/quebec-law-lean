namespace QuebecLaw.Interpretation

structure CalendarSessionCitation where
  firstYear : Nat
  lastYearIfDifferent : Option Nat
  ordinalInCalendarYear : Option Nat
  deriving DecidableEq, Repr

structure HistoricalLegislatureSession where
  legislature : Nat
  session : Nat
  openingDate : Nat
  prorogationDate : Nat
  calendarCitation : CalendarSessionCitation
  deriving DecidableEq, Repr

/-- The calendar-year column of Schedule A, keyed by legislature and session.
Date fields are encoded as YYYYMMDD. Regnal citations are outside this model. -/
def scheduleACalendarSessions : List HistoricalLegislatureSession :=
  [
    ⟨1, 1, 18671227, 18680224, ⟨1867, (some 1868), none⟩⟩,
    ⟨1, 2, 18690120, 18690405, ⟨1869, none, none⟩⟩,
    ⟨1, 3, 18691123, 18700201, ⟨1869, (some 1870), none⟩⟩,
    ⟨1, 4, 18701103, 18701224, ⟨1870, none, none⟩⟩,
    ⟨2, 1, 18711107, 18711223, ⟨1871, none, none⟩⟩,
    ⟨2, 2, 18721107, 18721224, ⟨1872, none, none⟩⟩,
    ⟨2, 3, 18731204, 18740128, ⟨1873, (some 1874), none⟩⟩,
    ⟨2, 4, 18741203, 18750223, ⟨1874, (some 1875), none⟩⟩,
    ⟨3, 1, 18751104, 18751224, ⟨1875, none, none⟩⟩,
    ⟨3, 2, 18761110, 18761228, ⟨1876, none, none⟩⟩,
    ⟨3, 3, 18771219, 18780309, ⟨1877, (some 1878), none⟩⟩,
    ⟨4, 1, 18780604, 18780720, ⟨1878, none, none⟩⟩,
    ⟨4, 2, 18790619, 18791031, ⟨1879, none, none⟩⟩,
    ⟨4, 3, 18800528, 18800724, ⟨1880, none, none⟩⟩,
    ⟨4, 4, 18810428, 18810630, ⟨1881, none, none⟩⟩,
    ⟨5, 1, 18820308, 18820527, ⟨1882, none, none⟩⟩,
    ⟨5, 2, 18830118, 18830330, ⟨1883, none, none⟩⟩,
    ⟨5, 3, 18840327, 18840610, ⟨1884, none, none⟩⟩,
    ⟨5, 4, 18850305, 18850509, ⟨1885, none, none⟩⟩,
    ⟨5, 5, 18860408, 18860621, ⟨1886, none, none⟩⟩,
    ⟨6, 1, 18870127, 18870518, ⟨1887, none, none⟩⟩,
    ⟨6, 2, 18880515, 18880712, ⟨1888, none, none⟩⟩,
    ⟨6, 3, 18890109, 18890321, ⟨1889, none, none⟩⟩,
    ⟨6, 4, 18900107, 18900402, ⟨1890, none, (some 1)⟩⟩,
    ⟨7, 1, 18901104, 18901230, ⟨1890, none, (some 2)⟩⟩,
    ⟨8, 1, 18920426, 18920624, ⟨1892, none, none⟩⟩,
    ⟨8, 2, 18930112, 18930227, ⟨1893, none, none⟩⟩,
    ⟨8, 3, 18931109, 18940108, ⟨1893, (some 1894), none⟩⟩,
    ⟨8, 4, 18941120, 18950112, ⟨1894, (some 1895), none⟩⟩,
    ⟨8, 5, 18951030, 18951221, ⟨1895, none, none⟩⟩,
    ⟨8, 6, 18961117, 18970109, ⟨1896, (some 1897), none⟩⟩,
    ⟨9, 1, 18971123, 18980115, ⟨1897, (some 1898), none⟩⟩,
    ⟨9, 2, 18990112, 18990310, ⟨1899, none, none⟩⟩,
    ⟨9, 3, 19000118, 19000323, ⟨1900, none, none⟩⟩,
    ⟨10, 1, 19010214, 19010328, ⟨1901, none, none⟩⟩,
    ⟨10, 2, 19020213, 19020326, ⟨1902, none, none⟩⟩,
    ⟨10, 3, 19030226, 19030425, ⟨1903, none, none⟩⟩,
    ⟨10, 4, 19040322, 19040602, ⟨1904, none, none⟩⟩,
    ⟨11, 1, 19050302, 19050520, ⟨1905, none, none⟩⟩,
    ⟨11, 2, 19060118, 19060309, ⟨1906, none, none⟩⟩,
    ⟨11, 3, 19070115, 19070314, ⟨1907, none, none⟩⟩,
    ⟨11, 4, 19080303, 19080425, ⟨1908, none, none⟩⟩,
    ⟨12, 1, 19090302, 19090529, ⟨1909, none, none⟩⟩,
    ⟨12, 2, 19100315, 19100604, ⟨1910, none, none⟩⟩,
    ⟨12, 3, 19110110, 19110324, ⟨1911, none, none⟩⟩,
    ⟨12, 4, 19120109, 19120403, ⟨1912, none, (some 1)⟩⟩,
    ⟨13, 1, 19121105, 19121221, ⟨1912, none, (some 2)⟩⟩,
    ⟨13, 2, 19131111, 19140219, ⟨1913, (some 1914), none⟩⟩,
    ⟨13, 3, 19150107, 19150305, ⟨1915, none, none⟩⟩,
    ⟨13, 4, 19160111, 19160316, ⟨1916, none, (some 1)⟩⟩,
    ⟨14, 1, 19161107, 19161222, ⟨1916, none, (some 2)⟩⟩,
    ⟨14, 2, 19171204, 19180209, ⟨1917, (some 1918), none⟩⟩,
    ⟨14, 3, 19190121, 19190317, ⟨1919, none, none⟩⟩,
    ⟨15, 1, 19191210, 19200214, ⟨1919, (some 1920), none⟩⟩,
    ⟨15, 2, 19210111, 19210319, ⟨1921, none, none⟩⟩,
    ⟨15, 3, 19220110, 19220321, ⟨1922, none, (some 1)⟩⟩,
    ⟨15, 4, 19221024, 19221229, ⟨1922, none, (some 2)⟩⟩,
    ⟨16, 1, 19231217, 19240315, ⟨1923, (some 1924), none⟩⟩,
    ⟨16, 2, 19250107, 19250403, ⟨1925, none, none⟩⟩,
    ⟨16, 3, 19260107, 19260324, ⟨1926, none, none⟩⟩,
    ⟨16, 4, 19270111, 19270401, ⟨1927, none, none⟩⟩,
    ⟨17, 1, 19280110, 19280322, ⟨1928, none, none⟩⟩,
    ⟨17, 2, 19290108, 19290404, ⟨1929, none, none⟩⟩,
    ⟨17, 3, 19300107, 19300404, ⟨1930, none, none⟩⟩,
    ⟨17, 4, 19301202, 19310404, ⟨1930, (some 1931), none⟩⟩,
    ⟨18, 1, 19311103, 19320219, ⟨1931, (some 1932), none⟩⟩,
    ⟨18, 2, 19330110, 19330413, ⟨1933, none, none⟩⟩,
    ⟨18, 3, 19340109, 19340420, ⟨1934, none, none⟩⟩,
    ⟨18, 4, 19350108, 19350518, ⟨1935, none, none⟩⟩,
    ⟨19, 1, 19360324, 19360611, ⟨1936, none, (some 1)⟩⟩,
    ⟨20, 1, 19361007, 19361112, ⟨1936, none, (some 2)⟩⟩,
    ⟨20, 2, 19370224, 19370527, ⟨1937, none, none⟩⟩,
    ⟨20, 3, 19380126, 19380412, ⟨1938, none, none⟩⟩,
    ⟨20, 4, 19390118, 19390428, ⟨1939, none, none⟩⟩,
    ⟨21, 1, 19400220, 19400622, ⟨1940, none, none⟩⟩,
    ⟨21, 2, 19410107, 19410517, ⟨1941, none, none⟩⟩,
    ⟨21, 3, 19420224, 19420529, ⟨1942, none, none⟩⟩,
    ⟨21, 4, 19430223, 19430623, ⟨1943, none, none⟩⟩,
    ⟨21, 5, 19440118, 19440603, ⟨1944, none, none⟩⟩,
    ⟨22, 1, 19450207, 19450601, ⟨1945, none, none⟩⟩,
    ⟨22, 2, 19460213, 19460417, ⟨1946, none, none⟩⟩,
    ⟨22, 3, 19470212, 19470510, ⟨1947, none, none⟩⟩,
    ⟨22, 4, 19480114, 19480401, ⟨1948, none, none⟩⟩,
    ⟨23, 1, 19490119, 19490310, ⟨1949, none, none⟩⟩,
    ⟨23, 2, 19500215, 19500405, ⟨1950, none, none⟩⟩,
    ⟨23, 3, 19501108, 19510314, ⟨1950, (some 1951), none⟩⟩,
    ⟨23, 4, 19511107, 19520123, ⟨1951, (some 1952), none⟩⟩,
    ⟨24, 1, 19521112, 19530226, ⟨1952, (some 1953), none⟩⟩,
    ⟨24, 2, 19531118, 19540305, ⟨1953, (some 1954), none⟩⟩,
    ⟨24, 3, 19541117, 19550222, ⟨1954, (some 1955), none⟩⟩,
    ⟨24, 4, 19551116, 19560223, ⟨1955, (some 1956), none⟩⟩,
    ⟨25, 1, 19561114, 19570221, ⟨1956, (some 1957), none⟩⟩,
    ⟨25, 2, 19571113, 19580221, ⟨1957, (some 1958), none⟩⟩,
    ⟨25, 3, 19581119, 19590305, ⟨1958, (some 1959), none⟩⟩,
    ⟨25, 4, 19591118, 19600318, ⟨1959, (some 1960), none⟩⟩,
    ⟨26, 1, 19600920, 19600922, ⟨1960, none, none⟩⟩,
    ⟨26, 2, 19601110, 19610610, ⟨1960, (some 1961), none⟩⟩,
    ⟨26, 3, 19620109, 19620919, ⟨1962, none, none⟩⟩,
    ⟨27, 1, 19630115, 19630711, ⟨1963, none, (some 1)⟩⟩,
    ⟨27, 2, 19630821, 19630823, ⟨1963, none, (some 2)⟩⟩,
    ⟨27, 3, 19640114, 19640731, ⟨1964, none, none⟩⟩,
    ⟨27, 4, 19650121, 19650806, ⟨1965, none, (some 1)⟩⟩,
    ⟨27, 5, 19651022, 19651022, ⟨1965, none, (some 2)⟩⟩,
    ⟨27, 6, 19660125, 19660418, ⟨1966, none, none⟩⟩,
    ⟨28, 1, 19661201, 19670812, ⟨1966, (some 1967), none⟩⟩,
    ⟨28, 2, 19671020, 19671021, ⟨1967, none, none⟩⟩,
    ⟨28, 3, 19680220, 19681218, ⟨1968, none, none⟩⟩,
  ]

def scheduleACalendarCitation (legislature session : Nat) : Option CalendarSessionCitation :=
  (scheduleACalendarSessions.find? fun entry =>
    entry.legislature == legislature && entry.session == session).map
    HistoricalLegislatureSession.calendarCitation

inductive ModernCitationNumber where
  | bill (number : Nat)
  | annualStatutesChapter (number : Nat)

def section62ModernCitationSufficient (assentYear citedYear : Nat)
    (number : ModernCitationNumber) (numberIdentifiesAct : Bool) : Bool :=
  let numberValue := match number with
    | .bill value | .annualStatutesChapter value => value
  decide (1969 ≤ assentYear ∧ citedYear = assentYear ∧ 0 < numberValue) && numberIdentifiesAct

def section62HistoricalCitationSufficient (assentYear legislature session : Nat)
    (citation : CalendarSessionCitation) (hasCorrectPublishedSessionChapter : Bool) : Bool :=
  decide (assentYear < 1969) && hasCorrectPublishedSessionChapter &&
    scheduleACalendarCitation legislature session == some citation

def repealScheduleRepealsFormerInterpretationAct
    (chapterOneOfRevisedStatutes1964AsInForceAtDecember31_1977 revisedChapterI16InForce : Bool) :
    Bool :=
  chapterOneOfRevisedStatutes1964AsInForceAtDecember31_1977 && revisedChapterI16InForce

end QuebecLaw.Interpretation
