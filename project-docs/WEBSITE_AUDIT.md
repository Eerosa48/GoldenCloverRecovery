# Existing website technical audit

Phase 1 · Step 1.1 · 2026-12-14 · [Production source at fa105ea](https://github.com/Eerosa48/GoldenCloverRecovery/tree/fa105eaf6124a3e15d1ec4868d0322f808723562/docs)

**Keep the booking path and existing links working.** All local references resolved, but customers can lose the mobile menu and much of the content if scripts fail. In local Chrome tests the contact panel extended past the viewport at two tablet widths. The booking button text also fell below the project's contrast target.

This audit covers the five public pages and their dependencies. [Project status](PROJECT_STATUS.md) records the earlier production comparison. [Asset inventory](ASSET_INVENTORY.md) covers individual files, visual identity and rights. [Content inventory](CONTENT_INVENTORY.md) covers business facts, services, claims and owner questions.

## Evidence and limits

- **Source** means direct inspection of the repository or counts from the preserved Git files. The clean starting point on `develop` was `d2c4c1f`. GitHub and local `main` both pointed to `fa105ea`. The same `docs/` tree appears on both branches.
- **Local test** means an isolated Chrome 159 session on Windows. A temporary loopback server served the unchanged files to test frames. The test harness blocked external frames and connections. It measured layout, clicked only the local menu and followed local service fragments. A separate run disabled page scripts. No third-party transactions or communications occurred.
- **Recommendations** describe options for owner review. Priorities reflect likely customer impact. [Approved decisions](DECISIONS.md) and [requirements](REQUIREMENTS.md) still govern scope. No design, provider change or release is approved here.
- This is a sample of browser behavior. Physical iPhones and iPads, Safari, Firefox, screen readers, real keyboard traversal, network timing, indexing, provider availability, account settings and response headers remain untested. No live security probes, credential checks, compliance certification or production changes were part of this work.

## Review priorities

| Order | Verified evidence | Customer or migration risk | Proposed acceptance check |
|---|---|---|---|
| 1 · R01, R04 | Four shared menus stayed closed and 62 reveal targets had zero opacity when scripts were blocked at 390 px with normal motion. | A failed script can leave a customer unable to discover services or read contact details. The four footer booking links remain in the markup. | Read every page, use navigation, reach each service and find the booking link without scripts. |
| 2 · R01, R04 | All 12 Book Now links use one MassageBook service list. Text contrast is 2.59 to 1. | A customer may miss the action or expect a specific service to be selected. | Check contrast, destination and context for every placement. Preserve the single authoritative calendar. |
| 3 · R01 | Four pages were 48 CSS px too wide at both 900 and 1,024 px. Linked service photos lack accessible names in their markup. | Content can require horizontal scrolling or be hard to identify with assistive technology. | Check reflow, link names, focus visibility and sticky header clearance across breakpoints. |
| 4 · R02, R06 | External reviews and map frames load from markup. Ten photo credits are present. Rights, privacy arrangements and service claims are unverified. | Automatic external requests and inaccurate republication need review. | Confirm permissions, approved content, data flows and a usable blocked-provider experience before reuse. |
| 5 · R03, R10 | Four identical page shells, 89 inline style attributes, two CSS URL forms and one 1.34 MB icon. | Routine changes can diverge and customers may download unnecessary bytes. | Maintain shared facts once, preserve old URLs and measure actual transfers on representative devices. |

## Site structure and route map

GitHub Pages serves `main:/docs`. The root governance files and `project-docs/` sit outside that publishing directory. The production tree contains five HTML files, one shared CSS file, one `CNAME`, 19 images and ten font files. No package manifest, bundled application, local API, forms, checkout or database appears in this tree.

| Public route and source | Incoming path | Main destinations and content | Anchors / images / missing alt / reveal targets |
|---|---|---|---:|
| `/` and [index.html](../docs/index.html) | Root and four GCR brand links to `index.html` | Four service summaries, eight detail links, reviews and shared navigation | 20 / 8 / 6 / 10 |
| [about.html](../docs/about.html) | Four primary navigation links | Profile and origin story, shared navigation and footer | 12 / 9 / 7 / 10 |
| [services.html](../docs/services.html) | Four navigation links plus eight links from Home | Four service articles and four additional booking links | 16 / 7 / 5 / 33 |
| [contact.html](../docs/contact.html) | Four primary navigation links | Direct channels, hours, map, directions and coverage | 18 / 5 / 1 / 9 |
| [credits.html](../docs/credits.html) | Four footer links | Attribution list and correction invitation. No on-page return or contact link | 0 / 0 / 0 / 0 |

Of the 66 anchor elements, 28 are local, 28 use HTTPS and ten use telephone or email schemes. The 80 local references include the 28 local anchors, 29 image sources, five stylesheet links, eight icon references and ten CSS font URLs. All 35 local targets exist with exact filename case after separating query and fragment. The remaining file, `CNAME`, configures the domain. There are no duplicate IDs within a page. Existence does not establish external availability.

Each service has two inbound links from [Home lines 50–76](../docs/index.html#L50-L76), one photo and one “More” link. Preserve these exact paths or explicitly test equivalent destinations.

| Legacy path | Target in Services |
|---|---|
| `services.html#functional` | [Functional Massage](../docs/services.html#L39-L61) |
| `services.html#prenatal-postpartum` | [Prenatal / Postpartum Massage](../docs/services.html#L63-L87) |
| `services.html#iv` | [IV Hydration Therapy](../docs/services.html#L89-L111) |
| `services.html#combo` | [Ultimate Recovery Combo](../docs/services.html#L113-L137) |

## Markup and shared code

| Source evidence | Evaluation and recommendation |
|---|---|
| All pages have English language metadata, UTF-8, a device-width viewport, distinct titles and a main landmark. Four have a named primary navigation landmark, a real menu button, header and footer. | Retain these basics. Add a skip link, current-page indication and a way back from Credits. |
| [Home lines 80–84](../docs/index.html#L80-L84) starts a second `h2` where the Reviews heading should close. [About](../docs/about.html#L36-L105) has two top-level headings. Home's service titles and parent section share the same heading level. | Correct the malformed heading. Use a page heading, section headings and subordinate card headings that follow the reading order. |
| Each footer hours list wraps two `li` elements in spans. [Service copy](../docs/services.html#L44-L60) and other blocks put headings, lists or paragraphs inside font spans. The five pages use 57 `br` tags, including layout spacers. | Follow the [HTML list](https://html.spec.whatwg.org/multipage/grouping-content.html#the-ul-element) and [span](https://html.spec.whatwg.org/multipage/text-level-semantics.html#the-span-element) content models. Use inherited typography and layout spacing. Preserve meaningful address breaks. |
| The complete header, footer and inline script sections match byte for byte on four pages. Each set totals 6,319 bytes including tags, or 25,276 bytes across 45,989 HTML bytes. | Reuse a future Astro layout, header, navigation, footer, contact block and booking link. Static output can still repeat bytes. The immediate benefit is avoiding four separate edits. |
| Service names, images and teasers on Home correspond to four detailed articles. Contact repeats footer facts, and four scripts duplicate the address. | Consider one service record per stable ID, rendered by summary and detail components. Use a shared business record for contact details, hours, areas, maps and social destinations. Keep approved provider data authoritative. |

The repeated blocks can be located in [Home](../docs/index.html#L12-L32), About lines 12–32 and 109–235, Contact lines 12–32 and 117–243, and Services lines 12–32 and 141–267. The precise component boundaries are proposals.

### Styles and scripting

- [styles.css](../docs/styles.css) combines font loading, theme variables, global rules, page layouts, multiple footer treatments and motion. The pages add 85 inline treatments mentioning Merriweather Sans and four other inline styles. The unversioned stylesheet URL appears on four pages, while Home uses `styles.css?v=4`. Different cache keys could leave pages out of sync.
- [Lines 47–87](../docs/styles.css#L47-L87) declare `--font-alt-4` twice. [Line 210](../docs/styles.css#L210) uses `display: contain`, an invalid display value. Footer and contact selectors recur with different values around lines 291–321, 434–461, 621–645 and 703–709. Consolidate each component's styles and use approved tokens after design review.
- All four inline scripts passed `node --check`. There are no linked JavaScript libraries, build dependencies or first-party fetch calls in the source. Embedded documents may run their own code. [Home lines 171–214](../docs/index.html#L171-L214) show the shared menu, map selection and one-time reveal logic.
- The script toggles `open` and `aria-expanded`. A synthetic Escape event left the menu open. No focus-return, outside-click or breakpoint reset handler is present. Check keyboard and resize behavior before choosing the final disclosure pattern.
- The script checks the user agent for Apple devices and rewrites map links. Windows Chrome selected Google. The original Google address link works as a destination if rewriting fails. Verify actual iOS and iPadOS routing, including desktop browsing mode, before relying on detection.
- [Reveal CSS](../docs/styles.css#L755-L782) starts at zero opacity and a 14 px offset with 800 ms transitions. The script observes intersection with a 0.15 threshold and negative bottom margin. It has a fallback for missing IntersectionObserver or reduced motion when the script runs. Make content visible by default and opt into motion only after initialization.

## Browser and accessibility results

The width sweep used 800 px high frames with scrollbars hidden to expose exactly 320, 360, 375, 390, 430, 600, 601, 768, 799, 800, 899, 900, 1,024 and 1,440 CSS px on each page. Another pass used ordinary Windows scrollbars and 844 px height. Both measured desktop Chrome layouts. To reproduce the overflow, wait for local fonts and images, then compare the root element's `scrollWidth` and `clientWidth` with the menu closed and, where available, open.

| Local test | Observation | Implication to check |
|---|---|---|
| Reflow at 900 and 1,024 | Home, About, Services and Contact measured 948 and 1,072 px scroll width respectively. At 900 the contact panel ended near x=948. The same footer extends 48 px beyond its 1,100 px wrapper at 1,440 but fits the viewport. | The 900 px three-column switch coincides with overflow. Inspect the fixed-width actions and unbroken email. Let columns shrink and long addresses wrap. |
| Smallest width | At a full 320 px the document fit. Contact's inner grid used 300 px in a 288 px box. With a 15 px scrollbar at a nominal 320, all four standard pages needed 320 px in 305 px. Credits had no page overflow in the sweep. | Test usable width, zoom, [WCAG reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html) and long text. |
| Navigation | Menu opened and closed with the expected expanded state at all nine widths below 800. The horizontal navigation appeared from 800. At 390 the expanded sticky header measured 227 px high with ordinary scrollbars. | Check landscape height, rotation, enlarged text, focus and touch access to the last item on real devices. |
| Service fragments | At 390 each article started at y=0 underneath a 77 px sticky header. The top of the photograph was covered. The booking controls remained below the header. | Provide appropriate anchor offset and verify the service heading is discoverable on arrival. |
| Script and motion combinations at 390 | Normal scripts revealed the first heading on all four pages. With scripts blocked and normal motion, 10 Home, 10 About, 33 Services and 9 Contact targets remained transparent. Emulated reduced motion made all 62 opaque even without scripts. The mobile menu still failed without scripts. | Avoid hiding essential content with opacity. Check for invisible focusable links, particularly the service cards. Provide a usable navigation fallback. |

### Contrast, names and focus

Contrast ratios use the foreground and background colors observed in Chrome for the default unvisited state. The [WCAG 2.2 AA minimum](https://www.w3.org/TR/WCAG22/#contrast-minimum) is 4.5 to 1 for ordinary text and 3 to 1 for large text, subject to the criterion's exceptions.

| Text and context | Colors | Ratio | Review |
|---|---|---:|---|
| Book Now on indigo | `#efd14e` on `#777db3` | 2.59 | Below both thresholds |
| Open in Maps on the white card | `#efd14e` on `#fff` | 1.51 | Below both thresholds |
| Image Credits, 12 px, unvisited in Chrome | `#0000ee` on `#000` | 2.23 | Below both thresholds. Browser default can vary. |
| Gold headings on black | `#efd14e` on `#000` | 13.90 | Strong contrast in this pairing |

Of 29 image elements, 19 omit `alt`. Eight footer icons have empty alternatives within labeled links and two Contact icons have text alternatives. Keep decorative treatment intentional. Give the four photo-only service links meaningful names, distinguish the four “More” links and associate repeated booking links with their service context. Decide whether the neon wording is essential. The GCR brand link already contains text. See [W3C guidance on functional images](https://www.w3.org/WAI/tutorials/images/functional/).

The reviews iframe lacks a title. The map has one. The service wrappers contain placeholder labels. No dedicated focus-visible or skip-navigation styling was found. Default browser focus may still work. Verify tab order, announced names and headings, zoom, target sizes, reduced motion and focus under the sticky header with assistive technology. This audit does not certify conformance.

## Dependencies, error states and privacy

| Source or action | Current behavior | Preserve or improve after approval |
|---|---|---|
| MassageBook booking | Twelve ordinary HTTPS anchors open the same external services list. No embedded appointment editor. | Keep booking available through redevelopment. Verify the existing destination and query parameters. Provide a contact route if the provider is unavailable. No duplicate calendar. |
| [Reviews](../docs/index.html#L80-L84) | One automatically requested MassageBook iframe, 100% wide and 700 px high. No inline review copy, direct alternative or explicit loading/error state. | Confirm widget permissions and data handling, add a meaningful label and plan an approved fallback. Avoid copying customer reviews into Git. |
| [Map](../docs/contact.html#L82-L103) | One Google iframe uses `no-referrer-when-downgrade`. Six directions anchors use Google or Apple after script selection. Text address is separate. | Preserve directions and address when the embed fails. Review referrer exposure and whether an explicit load action would suffice. |
| Social and contact | Five links each for Instagram, Facebook, email and phone. Images are local. All 28 new-tab HTTPS anchors explicitly set `rel="noopener"`. | Verify destinations, communicate external handoffs and retain usable text when device handlers are absent. Review which inquiries are appropriate for each channel. |

No first-party login, card collection, medical intake, analytics snippet, cookie write or browser storage call was found. This cannot establish what providers receive or retain. Automatic frame loads are distinct from user-initiated links. Review provider terms, referrer data, communications and potential sensitive data flows under [SECURITY.md](SECURITY.md) and D16 before reuse. Inventory inline scripts, styles and required frame origins before testing a restrictive content policy in an approved preview. No claim is made about live headers, tracker behavior or legal compliance.

## Performance and discovery

Images occupy 4,092,908 of 4,328,851 production bytes (94.55%). The Instagram PNG alone occupies 1,335,709 bytes, about 52% of the Home estimate, for a 36–40 px display. None of the 29 images has both intrinsic size attributes or uses responsive sources or native lazy loading. The two frames also lack native lazy loading. CSS reserves space for some elements.

| Page | Unique local files including HTML | Sum of Git bytes |
|---|---:|---:|
| Home | 12 | 2,568,570 |
| Services | 11 | 2,311,694 |
| About | 13 | 2,154,661 |
| Contact | 7 | 1,447,246 |
| Credits | 3 | 28,820 |

These estimates sum each page's HTML and the unique local paths in Chrome's resource entries, including the WOFF2 files it used. They exclude third-party frames, browser icon handling, protocol overhead, caching and transfer compression. Prioritize the social icons, responsive image variants and explicit aspect ratios. Defer offscreen media selectively and measure the actual largest visible element, layout shifts and interaction delays before setting performance budgets.

All pages have titles and headings. Local links connect the four primary pages and lead to Credits, which has no outbound links. No meta descriptions, canonical links, Open Graph or social card metadata, structured business data, `sitemap.xml`, `robots.txt` or custom 404 file were found in `docs/`. Search performance and hosting behavior for missing paths are unknown. Confirm which URLs should be indexed, keep business facts consistent, and use approved descriptions and structured data only after review. Evaluate a sitemap, deliberate indexing rules and a useful missing-page route.

## Migration checklist for a future approved preview

- [ ] Compare the root and all five filenames, fragment destinations, Credits and mixed-case asset paths including encoded spaces. Check redirects, trailing slashes and the preferred canonical URL without losing fragments or duplicating Home.
- [ ] Preserve `CNAME` and current production until a separate cutover plan is approved. Verify only intended build output is published, keep previews protected and confirm rollback and link checks before any DNS work.
- [ ] Compare navigation and contact at both sides of 600, 800 and 900 px. Test keyboard, zoom, touch, rotation and no-script behavior on desktop and actual iPhone/iPad hardware.
- [ ] Verify approved booking handoffs without completing live appointments. Check the map, reviews and contact alternatives with providers blocked, slow or unavailable. Use approved sandbox flows only for transactional testing.
- [ ] Recheck color and focus states, image names, photo permissions, service wording and address consistency with the business owner. Compare real performance measurements after approved changes.

These are future checks. The audit made no site changes.
