"""Write article metadata from the official Québec legislative ZIP to stdout."""

import argparse
import csv
import sys
import xml.etree.ElementTree as ET
from urllib.parse import quote
from zipfile import ZipFile

LANGUAGES = ("FR", "EN")


def articles(archive, instrument, language, include_unpaired=False, chapter_only=False,
             regulation=False):
    directory, document = ("Regulations", "Regulation") if regulation else ("Statutes", "Statute")
    member = f"{directory}/{instrument}/{language}/{instrument}_{language}.xml"
    candidates = [name for name in archive.namelist() if name.replace("\\", "/") == member]
    if len(candidates) != 1:
        raise ValueError(f"Expected one XML member for {member}")

    body = ET.fromstring(archive.read(candidates[0])).find(f"./{document}/Body")
    if body is None:
        raise ValueError(f"Missing legislative body in {member}")

    def included(section):
        code = section.attrib["Code"]
        return not chapter_only or ("-am-se:" not in code and "-am-gc:" not in code)

    result = {}
    section_count = 0
    book = 0
    for group in body:
        if group.tag == "Group1-Part":
            sections = group.findall(".//Section")
            # A standalone publisher title can precede the first numbered part.
            if not sections and group.get("Code", "").startswith("ga:h_"):
                continue
            book += 1
            section_book = book
        elif group.tag == "Section":
            sections = [group]
            section_book = 0
        else:
            continue
        for section in filter(included, sections):
            code = section.attrib["Code"]
            label = section.findtext("Label")
            if (code in result and not include_unpaired) or not code.startswith("se:") or not label:
                raise ValueError(f"Invalid or duplicate article {code} in {member}")
            result.setdefault(code, []).append(
                (section_book, label.strip(), section.attrib["full-id"], section.attrib["date-eev"])
            )
            section_count += 1

    if section_count != sum(included(section) for section in body.iter("Section")):
        raise ValueError(f"Some articles were skipped in {member}")
    if not result and not include_unpaired:
        raise ValueError(f"No articles in {member}")
    return result


def paired_articles(french, english):
    order = dict.fromkeys([*french, *english])
    for code in order:
        fr, en = french.get(code, []), english.get(code, [])
        if len(fr) == len(en) == 1:
            yield code, fr[0], en[0]
            continue
        by_date = [{row[3]: row for row in rows} for rows in (fr, en)]
        if len(by_date[0]) != len(fr) or len(by_date[1]) != len(en):
            raise ValueError(f"Ambiguous repeated article date for {code}")
        for date in dict.fromkeys([*by_date[0], *by_date[1]]):
            yield code, by_date[0].get(date), by_date[1].get(date)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", help="official statutes or regulations ZIP file")
    parser.add_argument("--instrument", default="CCQ-1991", help="publisher instrument code")
    parser.add_argument("--include-unpaired", action="store_true",
                        help="retain unmatched editions and reconcile repeated codes by date")
    parser.add_argument("--chapter-only", action="store_true",
                        help="exclude adapted provisions embedded within numbered chapter sections")
    parser.add_argument("--regulation", action="store_true", help="read a regulation archive")
    args = parser.parse_args()
    with ZipFile(args.archive) as archive:
        french, english = [
            articles(archive, args.instrument, language, args.include_unpaired, args.chapter_only,
                     args.regulation)
            for language in LANGUAGES
        ]

    if not french and not english:
        raise ValueError("Neither edition contains numbered articles")
    if not args.include_unpaired and french.keys() != english.keys():
        raise ValueError("The French and English article codes differ")

    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow([
        "instrument", "article_code", "book", "label_fr", "label_en",
        "xml_id_fr", "xml_id_en", "xml_date_eev_fr", "xml_date_eev_en",
        "source_url_fr", "source_url_en",
    ])
    french_path, english_path = ("rc", "cr") if args.regulation else ("lc", "cs")
    instrument_url = quote(args.instrument)
    if args.regulation:
        code, number = args.instrument.split(",R.")
        instrument_url = quote(f"{code}, r. {number}", safe=",")
    for code, fr, en in paired_articles(french, english):
        book = (fr or en)[0]
        if fr and en and fr[0] != en[0]:
            raise ValueError(f"Book mismatch for {code}")
        _, label_fr, id_fr, date_fr = fr or ("", "", "", "")
        _, label_en, id_en, date_en = en or ("", "", "", "")
        anchor = quote(code, safe=":_")
        writer.writerow([
            args.instrument, code, book, label_fr, label_en, id_fr, id_en, date_fr, date_en,
            f"https://www.legisquebec.gouv.qc.ca/fr/document/{french_path}/{instrument_url}#{anchor}" if fr else "",
            f"https://www.legisquebec.gouv.qc.ca/en/document/{english_path}/{instrument_url}#{anchor}" if en else "",
        ])


if __name__ == "__main__":
    main()
