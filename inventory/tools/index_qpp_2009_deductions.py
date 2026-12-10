"""Extract and compare Tables A and B from the two Gazette issue texts.

Generate each input with pdftotext -layout from issue 48, November 26, 2008.
Supply the English text first and the French text second.
"""
import argparse
import csv
import re
import sys
from collections import defaultdict
from pathlib import Path

HEADINGS = {
    "en": re.compile(
        r"QPP Contributions [–-] Table A\s*:.*?(52|26|24|12) pay periods per year"
        r"|QPP Contributions [–-] Table B\s*:.*?Rate per (hour|day)"
    ),
    "fr": re.compile(
        r"Cotisations au RRQ [–-] Table A\s*:.*?(52|26|24|12) périodes de paie par année"
        r"|Cotisations au RRQ [–-] Table B\s*:.*?Taux (horaire|quotidien)"
    ),
}
EXPECTED_ROWS = {"52": 4115, "26": 8240, "24": 8990, "12": 17990, "hour": 300, "day": 300}
AMOUNT = r"\d+(?:[, \u00a0]\d{3})?[.,]\d{2}"
BAND = re.compile(
    rf"(?<![\d.,])({AMOUNT})\s*[–-]\s*({AMOUNT})\s+({AMOUNT})(?![\d.,])"
)
REMOVE_SEPARATORS = str.maketrans("", "", ",. \u00a0")


def read_tables(path, language):
    tables = defaultdict(list)
    for page in path.read_text(encoding="utf-8").split("\f"):
        heading = HEADINGS[language].search(page)
        if heading is None:
            continue
        period = heading[1] or {"horaire": "hour", "quotidien": "day"}.get(heading[2], heading[2])
        for fields in BAND.findall(page):
            tables[period].append(tuple(int(amount.translate(REMOVE_SEPARATORS)) for amount in fields))
    return {period: sorted(bands) for period, bands in tables.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("english", type=Path)
    parser.add_argument("french", type=Path)
    args = parser.parse_args()
    english = read_tables(args.english, "en")
    french = read_tables(args.french, "fr")
    if english != french:
        raise ValueError("English and French numeric table bands differ")
    if {period: len(bands) for period, bands in english.items()} != EXPECTED_ROWS:
        raise ValueError("Unexpected number of bands per pay period")
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("period", "lower_cents", "upper_cents", "deduction_cents"))
    for period in EXPECTED_ROWS:
        previous_upper = -1
        for lower, upper, deduction in english[period]:
            if lower != previous_upper + 1 or upper < lower:
                raise ValueError(f"Noncontiguous band for {period}: {lower}–{upper}")
            writer.writerow((period, lower, upper, deduction))
            previous_upper = upper


if __name__ == "__main__":
    main()
