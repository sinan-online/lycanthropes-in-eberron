Editorial worklist. Check items off as you resolve them; line numbers are current as of this pass but will drift as the file changes — re-grep if a pointer looks off.

---

## Stale Cross-References

- [ ] tex/lycanthropes-in-eberron.tex:2093 — still calls it "the Moons and Associated Planes table," but the table itself was renamed to "Moons, Tribes and Associated Planes" (tex/lycanthropes-in-eberron.tex:593). Update the in-text reference.

All `\label`/`\hyperref`/`\nameref` pairs were cross-checked — every hyperref/nameref target resolves to an existing label, and there are no remaining `\hyperref{label}{text}` (missing-brackets) bugs elsewhere in the file.

---

## Spelling & Terminology Consistency

- [ ] tex/lycanthropes-in-eberron.tex:2171 — "The Traveller" → "The Traveler" (dominant spelling elsewhere; matches label `par:the-traveler`).
- [ ] tex/lycanthropes-in-eberron.tex:2173 — "the The Traveller" → "the Traveler" (also fixes a doubled "the the").
- [ ] tex/lycanthropes-in-eberron.tex:2174 — "The Traveller" → "The Traveler".
- [ ] tex/lycanthropes-in-eberron.tex:2176 — "The Traveller" (×2 on this line) → "The Traveler".
- [ ] tex/lycanthropes-in-eberron.tex:454, 465, 487 — these three use "Why Does it Matter?" (lowercase "it"); every tribe section (13 of them) uses "Why Does It Matter?" (capital "It"). Pick one and make it consistent.

---

## Structural Completeness — Still-Placeholder Prose

Matches TODO.md's "Structured Tribe Headers" tracker; these are the exact lines to fill in.

- [ ] tex/lycanthropes-in-eberron.tex:1384 — Lharvion "Common Locations" is still only a `%`-commented options list.
- [ ] tex/lycanthropes-in-eberron.tex:1386 — Lharvion "Origins" is still only a `%`-commented options list.
- [ ] tex/lycanthropes-in-eberron.tex:1394 — Lharvion "Why Does It Matter?" is still only a `%`-commented options list.
- [ ] tex/lycanthropes-in-eberron.tex:1489 — Barrakas "Common Locations" is still only a `%`-commented options list.
- [ ] tex/lycanthropes-in-eberron.tex:1491 — Barrakas "Origins" is still only a `%`-commented options list.

---

## Copyedit / Typos

- [ ] tex/lycanthropes-in-eberron.tex:81 — "comological" → "cosmological"
- [ ] tex/lycanthropes-in-eberron.tex:1109 — "aberations" → "aberrations"
- [ ] tex/lycanthropes-in-eberron.tex:1117 — "intruiging" → "intriguing"
- [ ] tex/lycanthropes-in-eberron.tex:1236 — "establised" → "established"
- [ ] tex/lycanthropes-in-eberron.tex:1256 — "crual" → "cruel"
- [ ] tex/lycanthropes-in-eberron.tex:1994 — "afer" → "after"
- [ ] tex/lycanthropes-in-eberron.tex:2007 — "perspectves" → "perspectives"; "dispappeared" → "disappeared"
- [ ] tex/lycanthropes-in-eberron.tex:2010 — "deifinition" → "definition"
- [ ] tex/lycanthropes-in-eberron.tex:2156, 2157, 2165, 2185, 2197, 2198 — "lycantrop(y/es)" missing the "h" throughout the History section → "lycanthrop(y/es)" (6 occurrences)
- [ ] tex/lycanthropes-in-eberron.tex:2167 — "possbile" → "possible"; "millenia" → "millennia"
- [ ] tex/lycanthropes-in-eberron.tex:2199 — "Khorvare" → "Khorvaire"
- [ ] tex/lycanthropes-in-eberron.tex:2209 — "that ust creates a werewolf" → "that just creates a werewolf"
- [ ] tex/lycanthropes-in-eberron.tex:2218 — "yeears" → "years"
- [ ] tex/lycanthropes-in-eberron.tex:2231 — "nother of Khorvaire" — probably "north of Khorvaire"; confirm intent

(Nearly all of these sit in the still-rough History of Lycanthropy section, which the text itself already flags as a short/unfinished draft — worth a pass once that section is otherwise settled, not urgent before then.)

---

## Lore / Fact Checks (need your call, not mine)

- [ ] tex/lycanthropes-in-eberron.tex:2199 — "spread to Khorvare from Aerenal and Valinor." "Valinor" isn't an Eberron place (it's Tolkien's Blessed Realm); likely meant Xen'drik, Valenar, or something else entirely. Confirm and fix.
- [ ] tex/lycanthropes-in-eberron.tex:1777-1782 vs. :1978-1983 — "Holy Weapon, Bestial" is written verbatim identically for both Sypheros and Vult (same text, same Available Forms, same Level 9 prerequisite), with no cross-reference between the two entries. Compare to how "Night Hunter's Sight" handles the same situation between Barrakas (tex/lycanthropes-in-eberron.tex:1501) and Lharvion (tex/lycanthropes-in-eberron.tex:1404) — Lharvion's version explicitly says "Same power as the Night Hunter's Sight feature granted to Barrakas werewolves...". Worth deciding whether Holy Weapon, Bestial should get the same explicit cross-reference, or whether the silent duplication is fine as-is.

---

## Dyrrn / Traveler Rework — Consistency Check (today's edit)

Checked the new framing (tex/lycanthropes-in-eberron.tex:106-107, 130-154, 370) against the rest of the document for contradictions. No issues found:
- The History section's alternate-origin options (tex/lycanthropes-in-eberron.tex:2138-2222) are all explicitly DM-optional variants, and the new top-matter line at :106 already hedges around them ("whatever older legends claim... the curse that passes through a bite is Dyrrn's work").
- The Dark Pack sidebar (tex/lycanthropes-in-eberron.tex:156-172) and the Rite of Olarune (tex/lycanthropes-in-eberron.tex:119-128) both read consistently with the new frame without needing changes.

No action items here — noted so the check isn't silently skipped.
