#!/usr/bin/env python3
"""Check the links of the Civil Procedure Code to its own anchors, and three references read in words.

Every link of the text to an anchor of the same text is read: the article and
the part its words name, and the article and the part its anchor stands in.
References in words to a part or a point, of the same article or of another,
are checked against the parts and points that article has.

Pinned by their wording: the part of article 152 that article 158 names and the
part that sets the term for the claim; the part of article 141 that article 142
names; the grounds for refusing a court order in article 165 and the two lists
of article 166 that say what a refusal means. A point «2-1» is written as 201.
"""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CORPUS = ROOT.parent / "source-of-truth"
DEFAULT_SKELETON = ROOT.parent / "skeleton"

CORPUS_COMMIT = "736055ecb1cecf8a1a739a04ae59545ebcbd44fd"
SKELETON_COMMIT = "19efb0127dc0829e390e164e9a661e62ed630a57"
SOURCE_SHA256 = "40d86198268359534651c4aa3bcf03853908e20376de1d2e22cff58da6c3c15a"
NREG = "1618-15"
ACT_DIR = "1618-15"
SKELETON_SLUG = "1618-15"
SKELETON_LEAN = "civilProcedure"
EDITION_DATE = "2026-11-25"
EXPECTED_ARTICLES = 525

HEADING_RE = re.compile(r"^###### Стаття\s+(\d+(?:\s*-\s*\d+)*)\.?\s*(.*)$")
SECTION_RE = re.compile(r"^#{1,5}\s+\S")
LINK_RE = re.compile(r"\[([^\]]*)\]\([^)]*\)")

LIB = "TspkReferences"
TITLE_ON_NEXT_LINE = True
BODY_NOTES = frozenset()

REFUSAL_POINTS = [
    (4545, "1", 1, "заява подана з порушенням"), (4548, "2", 2, "заяву подано особою"), (4551, "2 1", 201, "заяву подано особою"),
    (4557, "3", 3, "заявлено вимогу"), (4560, "4", 4, "наявні обставини"), (4563, "5", 5, "з моменту виникнення"),
    (4566, "6", 6, "судом раніше видани"), (4569, "7", 7, "судом раніше відмовлено"), (4572, "8", 8, "із поданої заяви не"),
    (4575, "9", 9, "заяву подано з порушенням правил підсудності"),
]

# (line, name, wording on the softened line, the words it must capture, their values)
PINS = [
    (4386, "claimTermPartNamed", r"^1 неподання заявником відповідної позовної заяви згідно з вимогами частини (\S+) статті (\d+) цього кодексу$",
     ("третьої", "152"), (3, 152)),
    (4161, "arbitrationCourtPart", r"^(\d) заява про забезпечення позову у справі яка передана на розгляд міжнародного комерційного арбітражу", ("3",), (3,)),
    (4164, "claimTermPart", r"^(\d) у разі подання заяви про забезпечення позову до подання позовної заяви заявник повинен пред.?явити позов протягом (\S+) днів",
     ("4", "десяти"), (4, 10)),
    (3750, "costsPartNamed", r"за умови дотримання відповідною стороною вимог частини (\S+) статті (\d+) цього кодексу$", ("дев'ятої", "141"), (9, 141)),
    (3702, "costsEvidencePart", r"^(\d) розмір витрат які сторона сплатила або має сплатити у зв.?язку з розглядом справи встановлюється судом на підставі поданих сторонами доказів",
     ("8",), (8,)),
    (3711, "abusePart", r"^(\d) у випадку зловживання стороною чи її представником процесуальними правами", ("9",), (9,)),
    *[(line, f"refusalPoint{value}", rf"^({label}) {start}", (label,), (value,)) for line, label, value, start in REFUSAL_POINTS],
    (4611, "mayApplyAgain", r"^1 відмова у видачі судового наказу з підстав передбачених пунктами (1) (2) (2 1) (8) (9) частини першої статті 165 цього кодексу не є перешкодою",
     ("1", "2", "2 1", "8", "9"), (1, 2, 201, 8, 9)),
    (4617, "mayNotApplyAgain", r"^2 відмова у видачі судового наказу з підстав передбачених пунктами (3) (6) частини першої статті 165 цього кодексу унеможливлює",
     ("3", "6"), (3, 4, 5, 6)),
    (4605, "refusalOutsidePartOne", r"^(\d) у разі якщо отримана судом інформація не дає можливості встановити .* суд відмовляє у видачі судового наказу$", ("9",), (9,)),
    (4602, "transferPart", r"^(\d) якщо за результатами розгляду отриманих судом відомостей про місцезнаходження боржника юридичної особи або фізичної особи підприємця буде встановлено що заява про видачу судового наказу не підсудна цьому суду суд не пізніше (\S+) днів з дня надходження заяви постановляє ухвалу про передачу заяви", ("8", "десяти"), (8, 10)),
    (8025, "advocateAlways", r"^5 у випадках встановлених пунктами (1) (9) і (10) частини другої цієї статті розгляд справ проводиться судом за обов.?язковою участю адвоката особи", ("1", "9", "10"), (1, 9, 10)),
    (8001, "psychiatricPoint", r"^(9) надання особі психіатричної допомоги в примусовому порядку$", ("9",), (9,)),
    (8760, "advocateOrRepresentative", r"з обов.?язковою участю прокурора лікаря психіатра представника закладу з надання психіатричної допомоги який подав заяву (адвоката чи законного представника) особи", ("адвоката чи законного представника",), (341,)),
    (5286, "residenceInfoPartNamed", r"з дня отримання судом у порядку передбаченому частиною (\S+) цієї статті інформації про зареєстроване", ("восьмою",), (8,)),
    (5334, "registryRequestPart", r"^(6) у разі якщо відповідачем у позовній заяві вказана фізична особа .* суд не пізніше двох днів з дня надходження позовної заяви до суду звертається до відповідного органу реєстрації", ("6",), (6,)),
    (5340, "demographicRegisterPart", r"^(8) суддя з метою визначення підсудності може також користуватися даними єдиного державного демографічного реєстру$", ("8",), (8,)),
    (4623, "orderResidenceInfoPartsNamed", r"у порядку передбаченому частинами (\S+) (\S+) статті 165 цього кодексу інформації про зареєс", ("п'ятою", "шостою"), (5, 6)),
    (5916, "videoActsParagraphNamed", r"при цьому дії передбачені абзацом (\S+) частини (\S+) цієї статті здійснюються службовою особою такої установи$", ("другим", "третьої"), (2, 3)),
    (5907, "videoActsPart", r"^(7) суд який забезпечує проведення відеоконференції перевіряє явку і встановлює особи тих хто з.?явився", ("7",), (7,)),
    (5853, "lrSuspensionAtMerits", r"тільки з підстав встановлених пунктами (1) (3) (4 1) частини першої статті 251", ("1", "3", "4 1"), (1, 2, 3, 401)),
    (6648, "lrReconciliationGround", r"^(4) надання сторонам у справі про розірвання шлюбу строку для примирення подружжя", ("4",), (4,)),
    (6360, "lrReconciliationAtMerits", r"^7 у справі про розірвання шлюбу суд (може зупинити розгляд справи) і призначити строк для примирення", ("може зупинити розгляд справи",), (240,)),
    (6076, "lrAbsentHeardWithout", r"^2 (повторної неявки в судове засідання учасника справи) його представника (крім відповідача) незалежно від причин неявки$", ("повторної неявки в судове засідання учасника справи", "крім відповідача"), (3,)),
    (6088, "lrAbsentClaimLeft", r"^5 у разі повторної неявки позивача в судове засідання без поважних причин або неповідомлення ним про причини неявки (суд залишає позовну заяву без розгляду)", ("суд залишає позовну заяву без розгляду",), (5,)),
    (4623, "lrOrderReviewDays", r"^1 суд розглядає заяву про видачу судового наказу протягом (п.?яти) днів з дня її надходження", ("п'яти",), (5,)),
    (4578, "lrOrderRefusalDays", r"не пізніше (десяти) днів з дня надходження до суду заяви", ("десяти",), (10,)),
    (6085, "lrDefaultMust", r"суд вирішує справу на підставі наявних у ній даних чи доказів (постановляє заочне рішення)$", ("постановляє заочне рішення",), (223,)),
    (7692, "lrDefaultMay", r"^1 суд (може ухвалити заочне рішення) .* за одночасного існування таких умов", ("може ухвалити заочне рішення",), (280,)),
    (5379, "lrJoinderUntil", r"допускається (до початку підготовчого засідання)", ("до початку підготовчого засідання",), (188,)),
    (5544, "lrJoinderInHearing", r"^4 вирішує питання про .* (об.?єднання справ) і роз", ("об'єднання справ",), (197,)),
    (5025, "lrNoResponseDecides", r"без поважних причин (суд вирішує справу) за наявними матеріалами", ("суд вирішує справу",), (178,)),
    (5463, "lrNoResponseMay", r"без поважних причин (суд має право вирішити спір) за наявними матеріалами", ("суд має право вирішити спір",), (191,)),
    (2623, "lrQuestionsTo", r"не більше (десяти) запитань (іншому учаснику справи)", ("десяти", "іншому учаснику справи"), (1,)),
    (2626, "lrAnswerOnlyTo", r"^2 учасник справи якому поставлено питання (позивачем) зобов.?язаний надати", ("позивачем",), (2,)),
    (7509, "lrChildTravelSimplified", r"^(3) про надання судом дозволу на тимчасовий виїзд дитини за межі україни", ("3",), (3,)),
    (7548, "lrFamilyNotSimplified", r"^1 (що виникають з сімейних відносин) крім спорів про стягнення аліментів", ("що виникають з сімейних відносин",), (1,)),
    (12719, "lrLateWritLeft", r"^3 заява подана після закінчення строку встановленого частиною другою цієї статті (залишається без розгляду)", ("залишається без розгляду",), (483,)),
    (12821, "lrLateWritRefused", r"^3 (пропущено встановлений строк для звернення за видачею виконавчого листа)", ("пропущено встановлений строк для звернення за видачею виконавчого листа",), (486,)),
    (10254, "lrCassationOpenedByPanel", r"(колегія суддів у складі трьох суддів) вирішує питання про відкриття касаційного провадження", ("колегія суддів у складі трьох суддів",), (1,)),
    (10311, "lrCassationOpenedByJudge", r"(суддя доповідач) постановляє ухвалу про відкриття касаційного провадження", ("суддя доповідач",), (7,)),
    (13286, "lrTransitionalRange", r"передбачені пунктами 1 (6) (9) 11 14 16 20", ("6", "9"), (6, 7, 8, 9)),
    (12473, "lrArbitrationToKyiv", r"подається до апеляційного суду (юрисдикція якого поширюється на місто київ)", ("юрисдикція якого поширюється на місто київ",), (475,)),
    (878, "lrArbitrationAtSeat", r"^1 якщо місце арбітражу знаходиться на території україни (апеляційними загальними судами за місцезнаходженням арбітражу)$", ("апеляційними загальними судами за місцезнаходженням арбітражу",), (23,)),
    (13361, "lrDuplicateWritAppeal", r"(ухвала про видачу чи відмову у видачі дубліката виконавчого документа) може бути оскаржена в апеляційному та касаційному порядку", ("ухвала про видачу чи відмову у видачі дубліката виконавчого документа",), (1704,)),
]
# (name, wording on the softened line, the lines that must have it and no other)
GUARDS = []

EXPECTED_COUNTS = {'reference': 429, 'selfReference': 423, 'pin': 54}
EXPECTED_TALLIES = {'byKind': {'article': 167, 'bareArticle': 26, 'other': 33, 'part': 147, 'point': 56},
 'notInForce': [],
 'anchorMissing': [],
 'anchorElsewhere': [],
 'partElsewhere': [],
 'selfChecked': 423,
 'selfMissing': [],
 'duplicatePoints': []}

EXTRA_LEAN = [
    "/-- The points of part one of article 165, as the pinned lines give them. -/",
    "def refusalPoints : List Nat :=",
    "  " + " ++ ".join(f"refusalPoint{value}" for _, _, value, _ in REFUSAL_POINTS),
    "",
    "/-- Article 166 says what a refusal means for every ground of part one of article 165 but point 7. -/",
    "theorem ground_without_consequence :",
    "    refusalPoints.filter (fun p => !mayApplyAgain.contains p && !mayNotApplyAgain.contains p) = [7] := by",
    "  decide",
    "",
    "/-- Article 158 names part three of article 152; the term for the claim stands in part four. -/",
    "theorem claim_term_stands_in_another_part : claimTermPartNamed.head? = some 3 ∧ claimTermPart.head? = some 4 := by",
    "  decide",
    "",
    "/-- A claim filed with the wrong court is refused under point 9 of part one of article 165 and",
    "sent to the right court under part eight of the same article. -/",
    "theorem wrong_court_is_named_twice : refusalPoint9 = [9] ∧ transferPart.head? = some 8 := by",
    "  decide",
    "",
    "/-- Compulsory psychiatric care is point 9 of part two of article 293, one of the points for",
    "which part five asks for an advocate; article 341 speaks of «an advocate or a lawful representative». -/",
    "theorem psychiatric_care_is_among_the_advocate_points :",
    "    psychiatricPoint.all (advocateAlways.contains ·) = true ∧ advocateOrRepresentative = [341] := by",
    "  decide",
    "",
    "/-- Article 187 names its part eight (the register) for the information the court asks for",
    "under part six; article 212 names part three for the acts part seven describes. -/",
    "theorem named_parts_differ_from_where_the_rule_stands :",
    "    residenceInfoPartNamed ≠ registryRequestPart ∧ residenceInfoPartNamed = demographicRegisterPart ∧",
    "      videoActsParagraphNamed.getLast? ≠ videoActsPart.head? := by",
    "  decide",
    "",
    "/-- The closed list of grounds for suspension at the merits stage leaves out ground four,",
    "which article 240 allows at that stage. -/",
    "theorem reconciliation_is_outside_the_closed_list :",
    "    lrReconciliationGround.all (fun p => !lrSuspensionAtMerits.contains p) = true ∧ lrReconciliationAtMerits = [240] := by",
    "  decide",
    "",
    "/-- Five days to review an application for a court order, ten to refuse it. -/",
    "theorem refusal_has_a_longer_term :",
    "    (lrOrderReviewDays.zip lrOrderRefusalDays).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- The transitional range «6–9» runs over point 8, which is excluded. -/",
    "theorem transitional_range_covers_point_eight : lrTransitionalRange.contains 8 = true := by",
    "  decide",
    "",
    "/-- Wordings of the linear read of the whole Code. -/",
    "theorem linear_read_wordings :",
    "    lrAbsentHeardWithout = [3] ∧ lrAbsentClaimLeft = [5] ∧ lrDefaultMust = [223] ∧ lrDefaultMay = [280] ∧ lrJoinderUntil = [188] ∧",
    "      lrJoinderInHearing = [197] ∧ lrNoResponseDecides = [178] ∧ lrNoResponseMay = [191] ∧ lrQuestionsTo = [1] ∧ lrAnswerOnlyTo = [2] ∧",
    "      lrChildTravelSimplified = [3] ∧ lrFamilyNotSimplified = [1] ∧ lrLateWritLeft = [483] ∧ lrLateWritRefused = [486] ∧",
    "      lrCassationOpenedByPanel = [1] ∧ lrCassationOpenedByJudge = [7] ∧ lrArbitrationToKyiv = [475] ∧ lrArbitrationAtSeat = [23] ∧",
    "      lrDuplicateWritAppeal = [1704] := by",
    "  decide",
    "",
]


ANCHOR_RE = re.compile(r'^<a id="n(\d+)"></a>\s*$')
INNER_RE = re.compile(r"\[([^\]]*)\]\(#n(\d+)\)")
STRUCK_NOTE_RE = re.compile(r"^> \{Стат(?:тю|ті|тя) (\d+(?:\s*-\s*\d+)*) (?:виключено|втратила чинність)")
STRUCK_TITLE_RE = re.compile(r"виключено|втратил[аи] чинність")
ARTICLE_IN_TEXT_RE = re.compile(r"стат\S+ (\d+(?:-\d+)*)")
BARE_RE = re.compile(r"^\d+(?:-\d+)*$")
PART_WORD_RE = re.compile(r"^(?:частин|пункт|підпункт|абзац|реченн)")
PART_NAMED_RE = re.compile(r"частин\S* ([а-яіїєґ']+)")
PART_AT_RE = re.compile(r"^(\d+)\\?\. ")
POINT_LABEL_RE = re.compile(r"^(\d+(?:-\d+)?)\\?\) ")
POINT_AT_RE = re.compile(r"^(?:\d+(?:-\d+)?\\?\)|[а-яіїєґ](?:-\d+)?\\?\)|\\?- |\*\*примітк|примітк)", re.I)
ORDINALS = {
    "перш": 1, "друг": 2, "трет": 3, "четверт": 4, "п'ят": 5, "шост": 6, "сьом": 7, "восьм": 8,
    "дев'ят": 9, "десят": 10, "одинадцят": 11, "дванадцят": 12, "тринадцят": 13, "чотирнадцят": 14,
    "п'ятнадцят": 15, "шістнадцят": 16, "сімнадцят": 17, "вісімнадцят": 18, "дев'ятнадцят": 19, "двадцят": 20,
}


def ordinal_of(word: str) -> int | None:
    for stem in sorted(ORDINALS, key=len, reverse=True):
        if word.startswith(stem) and len(word) - len(stem) <= 3:
            return ORDINALS[stem]
    return None


def lowered(text: str) -> str:
    text = text.replace("’", "'").replace("‘", "'").replace("ʼ", "'").replace("`", "'").replace("\\", "")
    return re.sub(r"\s+", " ", text).strip().lower()


def split_token(token: str, known: set) -> tuple | None:
    """«41-1» is an article, «39-41» is a run of articles: the headings decide. None: neither."""
    whole = tuple(int(piece) for piece in token.split("-"))
    if whole in known:
        return whole, whole
    runs = [(whole[:cut], whole[cut:]) for cut in range(1, len(whole))]
    runs = [(a, b) for a, b in runs if a in known and b in known and a < b]
    if len(runs) == 1:
        return runs[0]
    return None


def walk_references(lines: list[str], title_on_next_line: bool, body_notes: frozenset = frozenset()) -> dict:
    """Every link of the text to an anchor of the same text: the article and the part its words
    name, and the article and the part its anchor stands in.

    A part is the number a paragraph starts with («2. …»). In an article that numbers no
    paragraph, it is the count of paragraphs, without the points of a list and without notes."""
    headings: list[dict] = []
    anchors: dict[int, dict] = {}
    links: list[dict] = []
    struck_notes: set = set()
    article: dict | None = None
    seen: dict = defaultdict(int)
    pending: list[int] = []
    skip_title = False
    struck_block = False
    self_refs: list[dict] = []
    duplicates: list[dict] = []
    for line_no, line in enumerate(lines, 1):
        opening = "/\\*" in line
        closing = "\\*/" in line
        inside = struck_block or opening
        struck_block = inside and not closing
        anchor = ANCHOR_RE.match(line)
        if anchor:
            pending.append(int(anchor.group(1)))
            continue
        if not line.strip():
            continue
        heading = HEADING_RE.match(line)
        note = line.lstrip().startswith(">") and line_no not in body_notes
        text = line.lstrip("> ") if line_no in body_notes else line
        if heading:
            key = parse_key(heading.group(1))
            seen[key] += 1
            title = heading.group(2).strip()
            article = {
                "key": key, "code": code_of(key), "line": line_no, "headingOrdinal": seen[key],
                "excluded": bool(STRUCK_TITLE_RE.search(title.lower())),
                "numbered": False, "paragraphs": 0, "part": 0, "anchors": [],
                "points": defaultdict(set), "pending": [], "list": set(),
            }
            headings.append(article)
            skip_title = title_on_next_line and not title
            if title and not title_on_next_line:
                article["paragraphs"] = 1
                article["part"] = 1
        elif SECTION_RE.match(line):
            article = None
        struck = STRUCK_NOTE_RE.match(line)
        if struck:
            struck_notes.add(parse_key(struck.group(1)))
        if article is not None and not heading and not note and not inside:
            if skip_title:
                skip_title = False
            else:
                numbered = PART_AT_RE.match(text)
                if numbered:
                    article["numbered"] = True
                    article["part"] = int(numbered.group(1))
                elif not POINT_AT_RE.match(lowered(text)):
                    article["paragraphs"] += 1
                    if not article["numbered"]:
                        article["part"] = article["paragraphs"]
                label = POINT_LABEL_RE.match(text)
                if label and label.group(1) == "1":
                    article["list"] = set()
                if label:
                    if label.group(1) in article["list"]:
                        duplicates.append({"line": line_no, "article": article["code"], "part": article["part"], "point": label.group(1)})
                    article["points"][article["part"]].add(label.group(1))
                    article["list"].add(label.group(1))
                article["pending"].append((line_no, article["part"], lowered(INNER_RE.sub(r"\1", text))))
        for number in pending:
            if number in anchors:
                raise ParseError(f"line {line_no}: anchor n{number} twice")
            anchors[number] = {
                "line": line_no,
                "code": article["code"] if article else 0,
                "kind": "heading" if heading else "note" if note else "body",
                "struck": code_of(parse_key(struck.group(1))) if struck else 0,
                "part": article["part"] if article and not note else 0,
                "article": article,
            }
        pending = []
        if note or heading or inside:
            continue
        for found in INNER_RE.finditer(line):
            links.append({"line": line_no, "from": article["code"] if article else 0, "text": found.group(1), "anchor": int(found.group(2))})
    in_force = {h["key"] for h in headings if not h["excluded"]}
    known = {h["key"] for h in headings}
    references = [reference_of(link, anchors, known, in_force, struck_notes) for link in links]
    by_key = {h["key"]: h for h in headings if not h["excluded"]}
    for h in headings:
        for line_no, part, text in h["pending"]:
            if h["numbered"]:
                self_refs.extend(self_references(h, line_no, part, text))
            self_refs.extend(cross_references(h, line_no, text, by_key))
    for h in headings:
        h["parts"] = sorted(k for k in h["points"] if k) if h["numbered"] else []
        del h["anchors"], h["part"], h["points"], h["pending"], h["list"]
    return {
        "headings": headings, "struckNotes": sorted(code_of(k) for k in struck_notes),
        "references": references, "selfReferences": self_refs, "duplicatePoints": duplicates,
    }


ORD = "(?:" + "|".join(sorted(ORDINALS, key=len, reverse=True)) + r")[а-яіїєґ']{0,3}"
SELF_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) цієї статті")
SELF_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) (?:частини (" + ORD + r") цієї статті|цієї частини)")


def self_references(article: dict, line_no: int, part: int, text: str) -> list[dict]:
    """«частиною другою цієї статті», «пунктом 2 частини першої цієї статті», «пунктами 1, 4 цієї
    частини»: does the article have that part, does the part have that point."""
    found: list[dict] = []
    parts = {k for k in article["points"] if k} | {p for _, p, _ in article["pending"] if p}
    for match in SELF_PARTS_RE.finditer(text):
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "part", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in SELF_POINTS_RE.finditer(text):
        target = ordinal_of(match.group(2)) if match.group(2) else part
        labels = article["points"].get(target or 0, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "point", "part": target or 0,
                              "point": label, "exists": label in labels})
    return found


CROSS_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) статті (\d+(?:-\d+)*) цього кодексу")
CROSS_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) частини (" + ORD + r") статті (\d+(?:-\d+)*) цього кодексу")


def cross_references(article: dict, line_no: int, text: str, by_key: dict) -> list[dict]:
    """«частиною третьою статті 545 цього Кодексу», «пунктом 5 частини шостої статті 100 цього
    Кодексу»: does the article named have that part, does the part have that point. Only for
    an article in force that numbers its parts."""
    found: list[dict] = []
    for match in CROSS_PARTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(2).split("-")))
        if not target or not target["numbered"]:
            continue
        parts = {k for k in target["points"] if k} | {p for _, p, _ in target["pending"] if p}
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "crossPart", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in CROSS_POINTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(3).split("-")))
        if not target or not target["numbered"]:
            continue
        number = ordinal_of(match.group(2)) or 0
        labels = target["points"].get(number, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "crossPoint", "part": number,
                              "point": label, "exists": label in labels})
    return found


def resolve_labels(piece: str, labels: set) -> list[str]:
    """«4-1» is a point if the part has it; otherwise «1-3» is a run and its two ends are checked."""
    piece = piece.replace(" - ", "-")
    if piece in labels or "-" not in piece:
        return [piece]
    ends = piece.split("-")
    if len(ends) == 2 and int(ends[0]) < int(ends[1]):
        return ends
    return [piece]


def reference_of(link: dict, anchors: dict, known: set, in_force: set, struck_notes: set) -> dict:
    plain = lowered(link["text"])
    at = anchors.get(link["anchor"])
    record = {
        "line": link["line"], "from": link["from"], "text": link["text"], "anchor": link["anchor"],
        "kind": "other", "named": 0, "namedHigh": 0, "state": "none",
        "anchorLine": at["line"] if at else 0, "anchorAt": at["code"] if at else 0,
        "anchorKind": at["kind"] if at else "missing", "anchorStruck": at["struck"] if at else 0,
        "partNamed": 0, "partAt": at["part"] if at else 0,
        "partsNumbered": bool(at and at["article"] and at["article"]["numbered"]),
    }
    token = None
    in_text = ARTICLE_IN_TEXT_RE.findall(plain.replace(" - ", "-"))
    bare = plain.replace(" ", "")
    if len(in_text) == 1:
        record["kind"], token = "article", in_text[0]
    elif len(in_text) > 1:
        record["kind"] = "several"
    elif BARE_RE.match(bare):
        if at and (at["kind"] == "heading" or at["struck"]):
            record["kind"], token = "bareArticle", bare
        else:
            record["kind"] = "point"
    elif PART_WORD_RE.match(plain):
        record["kind"] = "part"
    if token is not None:
        whole = tuple(int(piece) for piece in token.split("-"))
        run = split_token(token, known | struck_notes)
        lo, hi = run if run else (whole, whole)
        if len(lo) > 3 or len(hi) > 3:
            raise ParseError(f"line {link['line']}: article token {token}")
        record["named"], record["namedHigh"] = code_of(lo), code_of(hi)
        states = ["inForce" if k in in_force else "excluded" if (k in known or k in struck_notes) else "absent" for k in (lo, hi)]
        record["state"] = states[0] if states[0] != "inForce" else states[1]
    named_parts = PART_NAMED_RE.findall(plain)
    before_article = plain.split("стат")[0]
    if len(named_parts) == 1 and plain.startswith("частин") and not re.search(r"\d| - |,| і | та ", before_article):
        record["partNamed"] = ordinal_of(named_parts[0]) or 0
    return record


def reference_tallies(references: list[dict], self_refs: list[dict], duplicates: list[dict]) -> dict:
    by_kind: dict[str, int] = defaultdict(int)
    for r in references:
        by_kind[r["kind"]] += 1
    numbered = [r for r in references if r["kind"] in ("article", "bareArticle")]
    return {
        "byKind": dict(sorted(by_kind.items())),
        "notInForce": [[r["line"], r["named"] if r["named"] == r["namedHigh"] or r["state"] != "inForce" else r["namedHigh"]] for r in numbered if r["state"] != "inForce"],
        "anchorMissing": [r["line"] for r in references if r["anchorKind"] == "missing"],
        "anchorElsewhere": [[r["line"], r["named"], r["anchorAt"]] for r in numbered
                            if r["state"] == "inForce" and r["anchorKind"] != "missing" and r["anchorAt"] != r["named"]],
        "partElsewhere": [[r["line"], r["partNamed"], r["partAt"]] for r in references
                          if r["partNamed"] and r["partAt"] and r["anchorKind"] == "body" and r["partNamed"] != r["partAt"]
                          and r["kind"] in ("part", "article") and (r["kind"] == "part" or r["anchorAt"] == r["named"])],
        "selfChecked": len(self_refs),
        "selfMissing": [[r["line"], r["part"], r["point"]] for r in self_refs if not r["exists"]],
        "duplicatePoints": [[r["line"], r["point"]] for r in duplicates],
    }


class ParseError(ValueError):
    pass


def parse_key(raw: str) -> tuple[int, ...]:
    parts = tuple(int(piece) for piece in re.split(r"\s*-\s*", raw) if piece)
    if not parts or len(parts) > 3 or any(part <= 0 for part in parts):
        raise ParseError(f"article key: {raw}")
    return parts


def code_of(key: tuple[int, ...]) -> int:
    a = key[0]
    b = key[1] if len(key) > 1 else 0
    c = key[2] if len(key) > 2 else 0
    if b >= 100 or c >= 100:
        raise ParseError(f"article key does not fit the code: {key}")
    return a * 10000 + b * 100 + c


def soften(line: str) -> str:
    text = (
        line.replace("’", "'")
        .replace("‘", "'")
        .replace("ʼ", "'")
        .replace("`", "'")
    )
    text = LINK_RE.sub(r"\1", text)
    text = re.sub(r"<[^>]+>", " ", text)
    text = text.replace("\\", "")
    text = text.lower()
    text = re.sub(r"[^0-9a-zа-яіїєґ'\s]", " ", text)
    return re.sub(r"\s+", " ", text).strip()


def git_head(path: Path) -> str:
    result = subprocess.run(
        ["git", "-C", str(path), "rev-parse", "HEAD"], check=True, capture_output=True, text=True
    )
    return result.stdout.strip()


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def number_pins(lines: list[str]) -> list[dict]:
    """Pinned wordings: the softened line must match, and the words it captures must be the pinned ones."""
    found: list[dict] = []
    for line_no, name, wording, words, values in PINS:
        soft = soften(lines[line_no - 1])
        match = re.search(wording, soft)
        if not match:
            raise ParseError(f"line {line_no}: {name} is worded differently: {soft}")
        if list(match.groups()) != list(words):
            raise ParseError(f"line {line_no}: {name} captured {match.groups()}")
        found.append({"line": line_no, "name": name, "words": list(words), "values": list(values)})
    return found


def check_guards(lines: list[str]) -> list[dict]:
    """A wording that must stand on exactly the pinned lines of the text, notes aside."""
    found: list[dict] = []
    for name, wording, expected in GUARDS:
        hits = [n for n, line in enumerate(lines, 1) if not line.lstrip().startswith(">") and re.search(wording, soften(line))]
        if hits != list(expected):
            raise ParseError(f"guard {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def check_blocks(lines: list[str]) -> list[dict]:
    """The body lines between two lines of the text, notes and anchors aside, are exactly the pinned ones."""
    found: list[dict] = []
    for name, first, last, expected in globals().get("BLOCKS", []):
        hits = [
            n for n in range(first, last + 1)
            if lines[n - 1].strip() and not lines[n - 1].lstrip().startswith(">") and not ANCHOR_RE.match(lines[n - 1])
        ]
        if hits != list(expected):
            raise ParseError(f"block {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def tallies(data: dict) -> dict:
    return reference_tallies(data["references"], data["selfReferences"], data["duplicatePoints"])


def check_corpus(data: dict) -> None:
    if data["counts"] != EXPECTED_COUNTS:
        raise ParseError(f"counts changed: {data['counts']}")
    if data["tallies"] != EXPECTED_TALLIES:
        raise ParseError(f"tallies changed: {data['tallies']}")


def self_test() -> None:
    known = {(41,), (41, 1), (39,)}
    assert split_token("41-1", known) == ((41, 1), (41, 1))
    assert split_token("39-41", known) == ((39,), (41,))
    assert split_token("7-9", known) is None
    assert ordinal_of("третьою") == 3 and ordinal_of("дванадцятій") == 12 and ordinal_of("цієї") is None
    text = [
        "###### Стаття 1. Перша",
        '<a id="n1"></a>',
        "1\\. Частина перша.",
        '<a id="n2"></a>',
        "2\\. Частина друга, [частиною першою](#n2) цієї статті, [статті 3](#n9), пунктом 2 частини першої цієї статті.",
        '<a id="n9"></a>',
        "> {Статтю 3 виключено на підставі Закону}",
    ]
    walked = walk_references(text, True)
    first, second = walked["references"]
    assert (first["partNamed"], first["partAt"]) == (1, 2)
    assert (second["named"], second["state"], second["anchorStruck"]) == (30000, "excluded", 30000)
    assert [(r["kind"], r["exists"]) for r in walked["selfReferences"]] == [("part", True), ("part", True), ("point", False)]


STATE = {"inForce": "inForce", "excluded": "excluded", "absent": "absent", "none": "none"}


def lean_bool(value: bool) -> str:
    return "true" if value else "false"


def lean_list(values: list) -> str:
    return "[" + ", ".join(str(v) for v in values) + "]"


def lean_pairs(values: list) -> str:
    return "[" + ", ".join("(" + ", ".join(str(x) for x in v) + ")" for v in values) + "]"


def emit_lean(data: dict) -> str:
    t = data["tallies"]
    missing = [[line, part] for line, part, _ in t["selfMissing"]]
    lines = [
        f"import {LIB}.Basic",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 100000",
        "",
        f"namespace {LIB}.Generated",
        "",
        f"open {LIB}",
        "",
        f"/- Corpus commit `{data['corpusCommit']}`. -/",
        "",
        "/-- Every link of the text to an anchor of the same text. `named`: the article the words of",
        "the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands",
        "in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/",
        "def references : List Ref := [",
        *[
            f"  {{ line := {r['line']}, source := {r['from']}, kind := .{r['kind']}, named := {r['named']}, "
            f"state := .{r['state']}, anchorAt := {r['anchorAt']}, anchorBody := {lean_bool(r['anchorKind'] == 'body')}, "
            f"partNamed := {r['partNamed']}, partAt := {r['partAt']}, counted := {lean_bool(not r['partsNumbered'])} }},"
            for r in data["references"]
        ],
        "]",
        "",
        "/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї",
        "частини», and the same about another article («… статті N цього Кодексу», `other`), where",
        "the article spoken of numbers its parts: does the part, or the point, exist. -/",
        "def selfReferences : List SelfRef := [",
        *[
            f"  {{ line := {r['line']}, article := {r['article']}, part := {r['part']}, point := {lean_bool(r['kind'] in ('point', 'crossPoint'))}, other := {lean_bool(r['kind'].startswith('cross'))}, "
            f"found := {lean_bool(r['exists'])} }},"
            for r in data["selfReferences"]
        ],
        "]",
        "",
        "/-- Lines where a part has a second point with a number it already has. -/",
        f"def duplicatePoints : List Nat := {lean_list([line for line, _ in t['duplicatePoints']])}",
        "",
        *[
            x
            for pin in data["pins"]
            for x in (f"/-- Line {pin['line']}: {' / '.join(pin['words'])}. -/", f"def {pin['name']} : List Nat := {lean_list(pin['values'])}")
        ],
        *([""] if data["pins"] else []),
        f"theorem reference_count : references.length = {len(data['references'])} := rfl",
        f"theorem self_reference_count : selfReferences.length = {len(data['selfReferences'])} := rfl",
        "",
        "/-- Links whose words name an article that is not in force: the line and the article. -/",
        "theorem named_articles_not_in_force :",
        "    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =",
        f"      {lean_pairs(t['notInForce'])} := by",
        "  decide",
        "",
        "/-- Links whose words name an article in force while the anchor stands in another article. -/",
        "theorem anchors_in_another_article :",
        "    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =",
        f"      {lean_pairs(t['anchorElsewhere'])} := by",
        "  decide",
        "",
        "/-- Links whose words name one part while the anchor stands in another: the line, the part",
        "named, the part the anchor stands in. Only articles that number their parts. -/",
        "theorem parts_elsewhere :",
        "    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =",
        f"      {lean_pairs([x for x, r in zip(t['partElsewhere'], data['partElsewhereCounted']) if not r])} := by",
        "  decide",
        "",
        "/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/",
        "theorem parts_elsewhere_by_count :",
        "    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =",
        f"      {sum(1 for r in data['partElsewhereCounted'] if r)} := by",
        "  decide",
        "",
        "/-- Self-references to a part or a point the article does not have: the line and the part. -/",
        "theorem self_references_missing :",
        "    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =",
        f"      {lean_pairs(missing)} := by",
        "  decide",
        "",
        *EXTRA_LEAN,
        f"end {LIB}.Generated",
        "",
    ]
    return "\n".join(lines)


def build(corpus: Path, skeleton: Path) -> dict:
    self_test()
    if git_head(corpus) != CORPUS_COMMIT:
        raise SystemExit("source-of-truth HEAD is not the pinned commit")
    if git_head(skeleton) != SKELETON_COMMIT:
        raise SystemExit("skeleton HEAD is not the pinned commit")
    act = corpus / "acts" / ACT_DIR
    meta = json.loads((act / "meta.json").read_text(encoding="utf-8"))
    if sha256(act / "source.htm") != SOURCE_SHA256 or meta["sha256"] != SOURCE_SHA256:
        raise SystemExit("source.htm hash does not match the pin")
    if meta["nreg"] != NREG or meta["edition_date"] != EDITION_DATE:
        raise SystemExit("meta.json does not match the pin")
    text_path = act / "text.md"
    lines = text_path.read_text(encoding="utf-8").splitlines()
    parsed = walk_references(lines, TITLE_ON_NEXT_LINE, BODY_NOTES)
    if len(parsed["headings"]) != EXPECTED_ARTICLES:
        raise ParseError(f"heading count {len(parsed['headings'])}")
    check_headings_against_skeleton(parsed["headings"], skeleton)
    for r in parsed["references"]:
        del r["text"]
    data = {
        "corpusCommit": CORPUS_COMMIT,
        "skeletonCommit": SKELETON_COMMIT,
        "nreg": NREG,
        "editionDate": EDITION_DATE,
        "sourceSha256": SOURCE_SHA256,
        "textSha256": sha256(text_path),
        "articleCount": len(parsed["headings"]),
        "struckNotes": parsed["struckNotes"],
        "references": parsed["references"],
        "selfReferences": parsed["selfReferences"],
        "duplicatePoints": parsed["duplicatePoints"],
        "pins": number_pins(lines),
        "guards": check_guards(lines),
        "blocks": check_blocks(lines),
    }
    data["counts"] = {
        "reference": len(data["references"]),
        "selfReference": len(data["selfReferences"]),
        "pin": len(data["pins"]),
    }
    data["tallies"] = tallies(data)
    by_line = defaultdict(list)
    for r in data["references"]:
        by_line[r["line"]].append(r)
    data["partElsewhereCounted"] = [
        next(not r["partsNumbered"] for r in by_line[line] if r["partNamed"] == named and r["partAt"] == at)
        for line, named, at in data["tallies"]["partElsewhere"]
    ]
    check_corpus(data)
    return data


def check_headings_against_skeleton(headings: list[dict], skeleton: Path) -> None:
    """The headings of the text are the articles of the skeleton, in order, with the same codes."""
    saved = json.loads((skeleton / "data" / "skeleton.json").read_text(encoding="utf-8"))
    act = next(item for item in saved["acts"] if item["slug"] == SKELETON_SLUG)
    if act["lean"] != SKELETON_LEAN or [a["code"] for a in act["articles"]] != [h["code"] for h in headings]:
        raise ParseError("the headings are not the articles of the skeleton")


def write_outputs(data: dict) -> None:
    data_path = ROOT / "data" / "references.json"
    lean_path = ROOT / LIB / "Generated.lean"
    data_path.parent.mkdir(parents=True, exist_ok=True)
    data_path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lean_path.write_text(emit_lean(data), encoding="utf-8")


def main() -> None:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_CORPUS
    skeleton = Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_SKELETON
    data = build(corpus, skeleton)
    write_outputs(data)
    print(data["counts"])
    print(data["tallies"])


if __name__ == "__main__":
    main()
