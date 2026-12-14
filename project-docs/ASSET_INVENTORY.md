# Branding and asset inventory

Phase 1 · Step 1.2 · 2026-12-14 · [Source tree at fa105ea](https://github.com/Eerosa48/GoldenCloverRecovery/tree/fa105eaf6124a3e15d1ec4868d0322f808723562/docs)

**Preserve the recognizable clover and the context behind the photography.** The strongest immediate optimization opportunity is the social icon set. The business owner has yet to choose the final palette, typography, image selection or layouts. All actions below are recommendations for a future approved build. No original file was altered.

## Scope and method

All **36 files** in the production tree are listed by repository-relative path. Sizes are exact Git blob bytes, before HTTP compression or local Windows line-ending conversion. Dimensions are intrinsic pixel width × height. Local inspection decoded each image and reviewed its composition at preview size. Suitability notes address screen use and likely cropping. Print quality, color accuracy and licensing remain unverified.

| Inventory | Files | Bytes | Use |
|---|---:|---:|---|
| JPEG | 15 | 2,688,756 | Photography and service composites |
| PNG | 4 | 1,404,152 | Transparent brand and social marks |
| WOFF | 5 | 99,848 | Font fallbacks |
| WOFF2 | 5 | 74,524 | First font sources |
| HTML | 5 | 45,989 | Public pages and inline behavior |
| CSS | 1 | 15,558 | Shared style rules |
| Plain text | 1 | 24 | Custom domain |
| **Total** | **36** | **4,328,851** | **All production files** |

No standalone illustration, SVG, video, audio, JavaScript file, downloadable document or other local media was found. The illustrated clover is raster artwork. The map and reviews are remote frames. [Technical audit](WEBSITE_AUDIT.md) documents dependencies and observed page loads.

## Image register

“Shared” means Home, About, Services and Contact. Credits has no images. Every PNG has an alpha channel and all JPEGs decoded as RGB. The files used for the four service summaries and their detail articles show matching scenes at different pixel dimensions. They are distinct encodings, so confirm the source and usage terms before consolidating.

| Rights label | Verified evidence and review still required |
|---|---|
| Credit | [Image Credits lines 19–30](../docs/credits.html#L19-L30) lists the exact filename under Ashley Wolfrey Photography. Verify web usage, attribution, crops, resizing, composites and permission for identifiable subjects. |
| Source | No entry on that credits page. Owner to confirm provenance, permission and attribution, including for family photos and photographed artwork. |
| Brand | Published clover artwork. Confirm ownership, approved source files and treatment on light and dark backgrounds. |
| Platform | Third-party mark. Verify current official artwork, usage rules and destination with the business owner. |

| Repository path | Format and pixels | Bytes | Current use | Rights | Suitability and proposed treatment |
|---|---|---:|---|---|---|
| `docs/assets/logo.png` | PNG · 156 × 216 | 19,128 | Brand mark · shared header, 4 uses | Brand | Fine gold clover on transparency. Enough height for the current 44–60 px slot. Retain identity, seek a master before enlarging or printing. |
| `docs/assets/favicon.png` | PNG · 60 × 83 | 5,708 | Clover icon · browser and Apple touch icon, 8 links | Brand | Same recognizable motif. Tall 60 × 83 canvas can leave a small mark at tab size. Review square, padded exports and home-screen sizes. |
| `docs/assets/neon-sign.jpg` | JPEG · 725 × 357 | 63,676 | Neon lettering · Home hero | Source | “Work Hard Recover Harder” is embedded in the photo. At 1,068 CSS px the 725 px source is enlarged. Confirm wording and obtain a larger original or limit display. Provide equivalent text if meaningful. |
| `docs/assets/Instagram logo.png` | PNG · 5001 × 5001 | 1,335,709 | Social icon · shared footer and Contact, 5 uses | Platform | Transparent gradient mark at 36–40 px. Extremely oversized. First optimization candidate. Verify the official mark and use permitted small high-density sizes. |
| `docs/assets/FB logo.png` | PNG · 960 × 960 | 43,607 | Social icon · shared footer and Contact, 5 uses | Platform | Blue square and white mark at 36–40 px. Oversized despite modest bytes. Verify current artwork and permitted sizes alongside Instagram. |
| `docs/assets/about-portrait.jpg` | JPEG · 1048 × 1600 | 272,623 | Portrait · About profile | Credit | Vertical source fills a square up to 320 px. Retain if approved, check face framing at the square crop and prepare smaller sizes. |
| `docs/assets/family 1.jpg` | JPEG · 300 × 225 | 38,015 | Personal photo · About pair, left | Source | Landscape selfie in a square up to 234 px. Limited crop and density headroom. Check permission and edge cropping. Seek a larger original if kept. |
| `docs/assets/family 2.jpg` | JPEG · 1067 × 1600 | 290,481 | Personal photo · About pair, right | Credit | Tall portrait in a square up to 234 px. Confirm permission for all subjects and check framing. Downsize only an approved derivative. |
| `docs/assets/dog-1.jpg` | JPEG · 300 × 400 | 41,601 | Pet photo · About strip, left | Source | Close portrait. At up to 232 px square, check ears and face after cropping. Keep small if approved. |
| `docs/assets/dog-2.jpg` | JPEG · 300 × 400 | 29,101 | Pet photo · About strip, middle | Source | Wider outdoor framing with small subject. Check legibility at 83 px and square crop. Retain if the subject remains clear. |
| `docs/assets/dog-3.jpg` | JPEG · 300 × 400 | 36,087 | Pet photo · About strip, right | Source | Tight portrait. Check the square crop and order against the adjacent story. Avoid enlarging if retained. |
| `docs/assets/functional massage home.jpg` | JPEG · 1067 × 1600 | 236,938 | Massage scene · Home card 1 | Credit | Portrait shows practitioner and treatment. Good source for smaller widths. Preserve subject framing and offer width variants. |
| `docs/assets/functional massage services.jpg` | JPEG · 500 × 750 | 219,625 | Massage scene · Services `#functional` | Credit | Same scene at 500 px maximum display width. Little density headroom. Compare an approved derivative from the larger original. |
| `docs/assets/prenatal postpartum home.jpg` | JPEG · 1067 × 1600 | 272,082 | Prenatal scene · Home card 2 | Credit | Vertical positioning photo. Preserve context and verify subject permission and accuracy before generating sizes. |
| `docs/assets/prenatal postpartum services.jpg` | JPEG · 500 × 750 | 250,762 | Prenatal scene · Services `#prenatal-postpartum` | Credit | 500 px source at up to 500 CSS px. Check clarity on high-density displays and consistency with approved positioning description. |
| `docs/assets/iv hydration home.jpg` | JPEG · 1067 × 1600 | 260,149 | IV scene · Home card 3 | Credit | Portrait composition with administration context. Review the scene for accuracy and privacy, then size to the card. |
| `docs/assets/iv hydration services.jpg` | JPEG · 500 × 750 | 232,752 | IV scene · Services `#iv` | Credit | 500 px detail version is close in bytes to Home. Compare a suitable smaller encoding and a higher-density option after approval. |
| `docs/assets/combo home.jpg` | JPEG · 1819 × 1819 | 288,446 | Split image with plus sign · Home card 4 | Credit | Large square composite among portrait cards. Check panel readability, alignment and permission to reuse the composite. Offer smaller square variants. |
| `docs/assets/combo services.jpg` | JPEG · 500 × 500 | 156,418 | Split image · Services `#combo` | Credit | Same square concept at the rendered 500 px limit. Inspect fine detail and contrast in each panel before selecting the source. |

The ten credited assets comprise the profile portrait, the second family image and the eight service images. All ten filenames resolve. Avoid treating a missing credit as proof of ownership. Keep permission records and personal releases outside the public repository.

## Font register

Each row lists both containers in **WOFF, WOFF2** order with bytes in parentheses. Pixel dimensions do not apply. Both files in each pair report the same internal face and weight. All are static, upright faces. Glyph counts come from `maxp`, names and license clues from `name`, and weights from [OpenType OS/2](https://learn.microsoft.com/en-us/typography/opentype/spec/os2#usweightclass). Embedded notices are leads for verification. No separate license files were found in the production tree.

| Files and bytes | Embedded face and weight | Glyphs | Current usage and local Chrome evidence | Licensing and recommendation |
|---|---|---:|---|---|
| `docs/assets/fonts/LatinCompressed.woff` (15,352)<br>`docs/assets/fonts/LatinCompressed.woff2` (11,720) | Latin 2 Compressed · Regular 400 | 241 / 240 | Brand initials, page titles, footer headings, service headings and Home card titles. WOFF2 loaded on all five pages. | Monotype notice. Verify web embedding rights, coverage and readability of condensed display type. Retain a licensed version if approved. |
| `docs/assets/fonts/MerriweatherSans.woff` (15,108)<br>`docs/assets/fonts/MerriweatherSans.woff2` (11,520) | Merriweather Sans · Regular 400 | 234 / 234 | 85 inline mentions in navigation, paragraphs, service content, contact and footer. WOFF2 loaded on the four standard pages. | OFL reference. Verify the distributed files, notices and weights. Candidate for consistent body use with approved fallbacks. |
| `docs/assets/fonts/Brittany.woff` (19,380)<br>`docs/assets/fonts/Brittany.woff2` (16,436) | Brittany Signature · Regular 400 | 121 / 121 | Declared as Brittany and assigned to an unused variable. No load observed. | Creatype license reference. Smallest glyph count here. Omit from the future build unless selected, licensed and tested for needed characters. |
| `docs/assets/fonts/Poppins.woff` (15,264)<br>`docs/assets/fonts/Poppins.woff2` (10,996) | Poppins Bold · 700 | 353 / 353 | Second `--font-alt-4` assignment. No consuming selector or load observed. | OFL reference. Verify notices and intended weight. Omit from the future build unless an approved use emerges. |
| `docs/assets/fonts/TheSeasons.woff` (34,744)<br>`docs/assets/fonts/TheSeasons.woff2` (23,852) | The Seasons Bold · 700 | 498 / 498 | First `--font-alt-4` assignment, overwritten by Poppins. No load observed. | No license text or URL in the inspected name fields. Request proof. Omit from the future build unless approved. |

[CSS lines 1–42](../docs/styles.css#L1-L42) describe **every face as 800, normal, swap**, with WOFF2 first and WOFF fallback. None reports weight 800 internally. The Latin pair's glyph counts differ by one. Both Windows Unicode format 4 maps expose the same 235 code points in the inspected subtables. Character mappings alone cannot establish identical outlines. Verify rendering, punctuation, diacritics and fallback before selection.

Chrome requested only the two used WOFF2 sources across these pages, totaling 23,240 distinct bytes. The other 151,132 stored font bytes did not appear in this sample. Retain a fallback until target-browser support and approved usage are established. Do not count unused repository bytes as current page transfers.

## Pages, stylesheet and supporting file

These files have no intrinsic pixel dimensions. The owner should confirm rights to reused code, terms and business content. The image and font checks above apply independently. Domain configuration is operational rather than a licensed creative asset.

| Repository path | Type and usage | Bytes | Suitability and proposed treatment |
|---|---|---:|---|
| `docs/index.html` | HTML · Home | 10,037 | Service discovery, booking and reviews. Preserve root and brand route. Review hero and card sizes. |
| `docs/about.html` | HTML · About | 9,511 | Profile, two personal photos and three pet photos. Preserve route, review permissions and heading hierarchy. |
| `docs/services.html` | HTML · Services | 14,895 | Four articles and booking links. Preserve fragments and review the claims in each article. |
| `docs/contact.html` | HTML · Contact | 10,004 | Business details and map. Preserve clear text directions and direct channels. Review embed use. |
| `docs/credits.html` | HTML · Image Credits | 1,542 | Ten attributed files. Keep reachable, reconcile approved derivatives and provide return navigation. |
| `docs/styles.css` | CSS · all five pages | 15,558 | Single stylesheet, duplicated declarations, two URL forms. Preserve the visual reference and consolidate approved styles in a future build. |
| `docs/CNAME` | Text · GitHub Pages | 24 | Production custom domain. Keep intact until a separately approved migration. No media optimization applies. |

Inline scripts appear inside the four standard pages. Their sizes are already included in HTML. The supporting file identifies `goldencloverrecovery.com`.

## Existing visual language

This is a description of the current site. [Design system](DESIGN_SYSTEM.md) remains the authority for future approvals.

| Observable characteristic | Likely identity worth discussing | Implementation detail to reconsider |
|---|---|---|
| Hand-drawn gold clover, spaced GCR initials, dark bars and light panels | Clover silhouette, full business name and gold-on-dark recognition | Exact shades, raster sizing, border thickness and fixed header treatment |
| First-person story, portraits and real service settings | Personal connection, original photography and consistent service scenes | Fixed square crops, image duplication, mixed card proportions and the neon hero position |
| Condensed display lettering, softer sans-serif text and script lettering in a photograph | Familiar hierarchy and the sign's motivational character | Font file names, forced 800 weights, inline styles and the precise sign treatment |
| Indigo booking buttons repeated in headers, articles and footers | A clear, recognizable path to booking | Low-contrast text, exact color pair, repeated markup and new-tab behavior |

### Color inventory

| CSS values | Existing role | Suitability check |
|---|---|---|
| `#efd14e`, `#f1dc78` | Gold page background, clover context, navigation, display text and soft footer labels | Gold on black measured 13.90 to 1. Keep recognition while testing every combination. |
| `#777db3` | Indigo booking fill and border, some hover accents | Gold text on this fill measured 2.59 to 1. Revisit before approval. |
| `#000`, `#222`, `#111`, `#444` | Black bars and heading plates, dark borders, body and muted text | Check hierarchy on each surface and distinct focus states. |
| `#fff`, `#eee`, white at 86% and 60% | White cards, footer text, legacy borders, translucent main and pill declarations | Gold on white measured 1.51 to 1 for Open in Maps. Some legacy declarations may never render. |
| `#1a56db` and browser default links | Main links and unstyled credit link respectively | Check hover, focus and visited states, particularly on black. |
| Black at 10%, 12%, 15%, 25%, 35%. Gold at 25%, 35%, 80%. Indigo at 80%. | Borders, panels and underlines | Consolidate equivalent roles after testing against actual backgrounds. |

### Type, spacing and responsive conventions

| Area | Current rules in [styles.css](../docs/styles.css) |
|---|---|
| Base and weights | System UI, Apple system, Segoe UI, Roboto, Arial and sans-serif fallback. Body line height 1.5, headings 1.2. Explicit weights include 700, 800 and 900. Emphasis also uses HTML strong, small and italic elements. No separate italic face is supplied. |
| Display type | GCR clamps from 34 to 48 px with 0.08 em spacing. Title plates clamp from 26 to 44 px with 0.10 em spacing and 1.1 line height. Service headings range from 28 to 44 px. Home card titles use inline 30 px and the footer rights line uses 12 px. |
| Spacing and shape | Centered 1,100 px maximum wrapper with 16 px padding. Cards use 14 px padding and one-pixel borders. Buttons use 10 × 14 px padding. Section padding often uses 22 px. Recurring gaps include 10, 12, 14, 18, 22 and 28 px. Most corner radii span 10–18 px. No uniform spacing scale is enforced. |
| Navigation and grid | Sticky black header. At 600 px and below the footer actions take full width. At 800 px the menu becomes horizontal and Home changes from one to two columns. At 900 px the footer becomes three columns, About and Contact switch to two columns and icons shrink from 40 to 36 px. |
| Media and motion | Services stay stacked. The family section stays vertical with inner two- and three-image strips. The map uses 16:9. Page reveals combine opacity with 14 px translation over 800 ms. Reduced motion removes this effect. |

## Owner review order

1. Identify the approved clover master, essential lettering, photo and portrait choices, and any attribution or consent constraints. Preserve the credit trail when associating variants.
2. Verify webfont provenance and permitted use, especially the two faces actually loaded. Choose roles and weights after checking readability and license evidence.
3. If design work is later authorized, compare approved small social marks first, then responsive photo sizes, square crops and hero clarity. Record the chosen palette and component conventions only after approval.
