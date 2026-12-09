"""Write article metadata from the official Québec statutes ZIP to stdout."""

import argparse
import csv
import sys
import xml.etree.ElementTree as ET
from urllib.parse import quote
from zipfile import ZipFile

LANGUAGES = ("FR", "EN")


def articles(archive, instrument, language):
    member = f"Statutes/{instrument}/{language}/{instrument}_{language}.xml"
    candidates = [name for name in archive.namelist() if name.replace("\\", "/") == member]
    if len(candidates) != 1:
        raise ValueError(f"Expected one XML member for {member}")

    body = ET.fromstring(archive.read(candidates[0])).find("./Statute/Body")
    if body is None:
        raise ValueError(f"Missing statute body in {member}")

    result = {}
    book = 0
    for group in body:
        if group.tag == "Group1-Part":
            book += 1
            sections = group.findall(".//Section")
            section_book = book
        elif group.tag == "Section":
            sections = [group]
            section_book = 0
        else:
            continue
        for section in sections:
            code = section.attrib["Code"]
            label = section.findtext("Label")
            if code in result or not code.startswith("se:") or not label:
                raise ValueError(f"Invalid or duplicate article {code} in {member}")
            result[code] = (
                section_book, label.strip(), section.attrib["full-id"], section.attrib["date-eev"]
            )

    if len(result) != len(body.findall(".//Section")) or not result:
        raise ValueError(f"Some articles were skipped in {member}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", help="official statutes ZIP file")
    parser.add_argument("--instrument", default="CCQ-1991", help="publisher instrument code")
    args = parser.parse_args()
    with ZipFile(args.archive) as archive:
        french, english = [articles(archive, args.instrument, language) for language in LANGUAGES]

    if french.keys() != english.keys():
        raise ValueError("The French and English article codes differ")

    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow([
        "instrument", "article_code", "book", "label_fr", "label_en",
        "xml_id_fr", "xml_id_en", "xml_date_eev_fr", "xml_date_eev_en",
        "source_url_fr", "source_url_en",
    ])
    for code, (book, label_fr, id_fr, date_fr) in french.items():
        book_en, label_en, id_en, date_en = english[code]
        if book != book_en:
            raise ValueError(f"Book mismatch for {code}")
        anchor = quote(code, safe=":_")
        writer.writerow([
            args.instrument, code, book, label_fr, label_en, id_fr, id_en, date_fr, date_en,
            f"https://www.legisquebec.gouv.qc.ca/fr/document/lc/{quote(args.instrument)}#{anchor}",
            f"https://www.legisquebec.gouv.qc.ca/en/document/cs/{quote(args.instrument)}#{anchor}",
        ])


if __name__ == "__main__":
    main()
