# Design System: Youthinity CRM — Frost

> Single source of truth for Google Stitch screen generation and future frontend implementation. This system covers both the internal admin workspace and the invite-only student portal. The two applications share visual language, not navigation or permission assumptions.

## 1. Visual Theme & Atmosphere

**Frost is a calm, precise operating environment for a youth-led collective.** It should feel like a contemporary architecture studio translated into a useful digital workspace: cool daylight, translucent mineral surfaces, crisp information hierarchy and carefully controlled blue accents. Premium through restraint and composition, never through spectacle.

- **Density:** Admin 6/10 — information-rich but breathable. Portal 3/10 — editorial, welcoming and spacious.
- **Variance:** 7/10 — deliberate asymmetry, offset content groups and varied column widths. Never chaotic.
- **Motion:** 5/10 — fluid, weighty, quiet. Motion clarifies hierarchy and state; it must never delay a task.
- **Atmosphere words:** lucid, composed, tactile, quietly optimistic, contemporary, trustworthy, youth-led.
- **Brand character:** confident without corporate stiffness; expressive without looking like a school template or generic NGO dashboard.

The interface is light-first. A subtle cool atmospheric canvas may sit behind the application frame, but all operational data lives on stable, high-contrast surfaces. Glass is a material accent, not a readability strategy: use translucency only on low-density chrome such as the sidebar shell, command palette and top-level navigation. Dense tables, forms and body copy use opaque surfaces.

### Product distinction

**Admin workspace**
- Optimise for scanning, prioritising, editing and coordinating.
- Use a compact left navigation rail/sidebar, a clear top utility bar and a content area with a strong page title.
- Favour structured lists, tables, timelines and compact metric bands over decorative card collections.
- Expose organisation context and role-aware actions consistently.

**Student portal**
- Optimise for orientation, confidence and participation.
- Use editorial page composition, clear programme/event imagery and simple progress/status language.
- Keep the experience welcoming and self-explanatory; never expose internal CRM concepts, lead scores, private notes or staff-only records.
- Invitation status and account access must be explicit and reassuring.

## 2. Color Palette & Roles

Use one stable cool-neutral family throughout both applications. The only chromatic accent is **Glacier Blue**. Do not introduce a second accent for charts, badges or marketing flourishes; use neutral tints and semantic status treatments sparingly.

| Token | Name | Value | Functional role |
|---|---|---:|---|
| `--canvas` | Ice Field | `#F2F5F7` | Main application background |
| `--surface` | Snow Surface | `#FFFFFF` | Forms, tables, dialogs and primary content |
| `--surface-soft` | Mist Surface | `#EAF0F4` | Quiet panels, selected navigation and grouped filters |
| `--ink` | Deep Fjord | `#1D2B36` | Primary text and high-priority headings |
| `--ink-muted` | Slate Air | `#637381` | Secondary copy, descriptions and labels |
| `--ink-subtle` | Pale Slate | `#8795A1` | Timestamps and low-priority metadata; never essential instructions |
| `--line` | Haze Line | `#DCE4E9` | Dividers, table borders and control outlines |
| `--accent` | Glacier Blue | `#397FA6` | Primary actions, links, active navigation, focus and selected states |
| `--accent-soft` | Glacier Wash | `#E3EFF5` | Accent-tinted backgrounds and quiet selection fills |
| `--success` | Quiet Green | `#34765F` | Confirmed/completed states only |
| `--warning` | Ochre Signal | `#946B2D` | Due-soon or attention-required states |
| `--danger` | Brick Signal | `#A34F4F` | Destructive/error states |

Semantic status colours are reserved for status communication and must not become additional brand accents. Always pair status colour with a text label or icon; never communicate status by colour alone.

### Color rules
- Accent saturation remains controlled. Use Glacier Blue as a deliberate signal, not as a large gradient wash.
- Never use pure black or pure white text on bright blue. Use Deep Fjord for text and Snow Surface for light surfaces.
- No purple, ultraviolet, cyan-neon or electric-blue glow.
- No gradient-filled text. No gradient CTA buttons.
- Keep chart palettes monochrome/neutral with Glacier Blue as the single highlighted series. Use direct labels and accessible contrast.
- Use one neutral temperature consistently. Do not mix warm beige panels with cool slate backgrounds.

## 3. Typography Rules

Use **Geist** for all interface typography and **Geist Mono** for numeric identifiers, timestamps, keyboard hints and tabular figures. The admin and portal share the same family so the product feels coherent.

- **Display / page headings:** Geist, 600–700 weight, tight tracking (-0.035em), controlled scale. Desktop page titles 30–36px; portal hero 48–68px with responsive `clamp()`.
- **Section headings:** Geist 600, 18–22px, tracking -0.02em.
- **Body:** Geist 400–450, 14–16px, line-height 1.55–1.7. Keep paragraphs to 65 characters per line where possible.
- **Labels / metadata:** Geist 500–600, 11–12px, restrained letter spacing. Avoid tiny uppercase text for anything users need to read.
- **Numbers:** Geist Mono, tabular numerals, 24–32px for key dashboard metrics; 12–14px for table values and IDs.
- **Buttons and inputs:** Geist 550–600, 13–14px.
- **Portal editorial accent:** express hierarchy through weight, scale and whitespace rather than adding a serif font.

### Type scale
| Role | Desktop | Mobile |
|---|---:|---:|
| Hero title | 64px / 1.02 | 42px / 1.08 |
| Page title | 34px / 1.15 | 28px / 1.2 |
| Section title | 20px / 1.3 | 18px / 1.3 |
| Body | 15px / 1.65 | 15px / 1.6 |
| Supporting | 13px / 1.5 | 13px / 1.5 |
| Metadata | 11px / 1.4 | 11px / 1.4 |

Never use Inter, generic system fallback as the intended premium typeface, or generic serif fonts. Serif is not used in software UI.

## 4. Component Stylings

### Navigation and application chrome
- Admin sidebar width: 248–264px on desktop; compact icon rail only when space requires it. On mobile, use a drawer or bottom navigation with labelled destinations.
- Sidebar surface: Snow Surface with a fine Haze Line border. If translucency is used, keep it subtle and preserve full text contrast.
- Active navigation: Glacier Wash background, Glacier Blue icon/text, 10px radius and a narrow left indicator. No glowing pill.
- Topbar height: 60–68px. Breadcrumbs are quiet; search, notifications and profile controls remain consistently aligned.
- Workspace switcher must display the active organisation name, not generic placeholder branding.

### Buttons
- Primary: Glacier Blue fill, Snow Surface text, 10–12px radius, 40–44px height. One primary action per page header.
- Secondary: Snow Surface with Haze Line border and Deep Fjord text.
- Tertiary: text action in Glacier Blue; use only for low-emphasis actions.
- Destructive: Brick Signal text/border or restrained filled treatment only in confirmation context.
- Hover: slight darkening or surface shift. Active: translateY(-1px) with a short tactile press response. Focus: 2px Glacier Blue outline with 2px offset.
- Disabled: visibly muted, no hover or active feedback. Never make a disabled control look actionable.

### Cards, panels and data surfaces
- Use a card only when elevation communicates a meaningful group or hierarchy.
- Radius: 14–18px for major panels; 10–12px for controls; 8px for compact tags.
- Border: 1px solid Haze Line. Shadow: very soft, tinted toward slate, used sparingly.
- High-density areas should use section dividers, row separators and whitespace rather than many nested cards.
- Metric groups may use a shared panel or a compact 4-column band; do not make every metric a floating tile.
- Tables are opaque, with sticky header where useful, 44–52px row height, subtle hover and clear empty/loading/error states.
- Never place translucent glass behind dense tables or long-form text.

### Forms and inputs
- Label sits above the control; helper text below; error text immediately below helper/field.
- Minimum control height 44px. Use 10px radius, 1px Haze Line border, white surface and 12–14px horizontal padding.
- Focus uses a 2px Glacier Blue ring. Do not use floating labels.
- Required fields are explicit. Preserve entered data on validation errors.
- Use grouped sections for long forms; show progress only when a multi-step flow genuinely has steps.

### Badges and status
- Default badges are neutral, compact and text-led.
- Status labels include a word such as Draft, Published, Pending, Approved, Overdue or Completed.
- Do not use oversized colourful pills or use status colours as decoration.

### Dialogs, drawers and command palette
- Dialog width 440–560px for standard tasks; use full-height drawer for complex record editing.
- Clear title, concise explanation, distinct cancel and primary action.
- Destructive actions require a confirmation step that names the affected record.
- Command palette uses an opaque surface, keyboard-first navigation and visible shortcuts.

### Loading, empty and error states
- Loading: skeletons that match the final layout dimensions. No generic circular spinner as the main page state.
- Empty: short explanation plus one relevant next action; show a composed visual only when it clarifies the feature.
- Error: inline, plain-language message with retry or recovery action. Never silently fail.
- Success: concise confirmation near the action; avoid blocking toast stacks.

## 5. Layout Principles

### Grid and spacing
- Main content max-width: 1440px. At large desktop widths, use a 12-column CSS Grid with 24px gutters.
- Admin content horizontal padding: 28–40px desktop, 20px tablet, 16px mobile.
- Portal content max-width: 1120px; editorial text blocks max-width: 640px.
- Spacing base: 4px. Common rhythm: 8, 12, 16, 24, 32, 40, 56, 72px.
- Use CSS Grid for page composition and responsive data layouts. Avoid percentage-based flex calculations and brittle `calc()` hacks.
- Keep every element in a clear spatial zone. Do not overlap text, images, cards or controls.
- Use asymmetry intentionally: a broad primary column plus a narrow context rail, staggered content groups or split editorial hero.

### Admin dashboard composition
1. Top utility bar with breadcrumb, global search, notifications and profile.
2. Page heading with one clear primary action and optional contextual date/filter.
3. A compact metric band for the four most useful current indicators.
4. Main 8/4 or 7/5 asymmetric content split: activity/operational queue alongside upcoming events or tasks.
5. Secondary operational lists below, separated by whitespace and fine rules.
6. Avoid a grid of three equal feature cards. Prefer varied column spans and clear task hierarchy.

### Portal composition
- Use a left-aligned or split-screen hero, never a centered stack of generic marketing content.
- Hero may combine an editorial statement with one contextual programme/event visual in a separate, clean column. No image/text overlap.
- Feature discovery should use a two-column staggered layout, a horizontal programme rail or a curated list—not three equal cards.
- Event pages should lead with date, programme name, location/format and a clear registration state.
- Keep a consistent, visible access state for invite-only users.

### Responsive rules
- Mobile-first. Below 768px, all multi-column layouts collapse to one column.
- No horizontal page overflow at any viewport.
- Sidebar becomes a drawer or compact bottom navigation; never hide labels without an accessible name.
- Page titles scale with `clamp()`. Body text remains at least 14px; key controls remain 44px tall.
- Tables switch to labelled stacked rows or a controlled horizontal data region with clear affordance; do not squeeze columns into illegibility.
- Portal hero image/visual moves below the headline on narrow screens.
- Reduce section spacing proportionally with `clamp(3rem, 8vw, 6rem)`.
- Use `min-height: 100dvh` for full-height screens, never fixed `100vh` assumptions.

## 6. Motion & Interaction

Motion is quiet, responsive and purposeful. Default spring character: **stiffness 100, damping 20**. Use spring-based transitions where available; otherwise use a restrained ease-out curve that approximates a damped spring. No linear easing.

- Route transitions: 160–220ms opacity and small translateY (4–8px).
- Menus and popovers: 140–180ms opacity/transform.
- Button press: 100–140ms tactile feedback.
- Sidebar selection: background and indicator transition, 160ms.
- List entry: cascade in small groups with 35–55ms stagger; do not delay access to critical content.
- Dashboard live activity indicator: a very subtle opacity pulse only when the underlying data is actively refreshing.
- Skeleton shimmer: slow, low-contrast gradient movement; disable under reduced motion.
- Use only transform and opacity for animation. Never animate top, left, width or height.
- Avoid parallax, large blur animations, animated gradients and perpetual movement that competes with reading.
- Respect `prefers-reduced-motion`; remove non-essential loops and stagger, preserving state feedback.
- Keep heavy animation isolated and hardware accelerated. Do not animate the whole dashboard.

## 7. Data Visualisation

- Use neutral axes, gridlines and labels; Glacier Blue marks the primary series.
- Use direct labels and compact legends. Do not rely on hover alone to expose values.
- Choose chart type based on the question: trend = line; stage distribution = horizontal bar; event attendance = bar or compact progress.
- No decorative donut charts for vanity metrics.
- Never invent or display fake percentages or sample counts as live business data. When unconfigured, show an explicit empty state or em dash with setup guidance.
- Dates use a consistent local display format; persist timestamps in UTC.
- Financial amounts always show currency and period context.

## 8. Accessibility & Content

- Meet WCAG 2.2 AA contrast for text and controls.
- All actions are keyboard reachable; focus order follows visual order.
- Icon-only controls need accessible names and tooltips.
- Never use colour alone for status, errors or selection.
- Keep labels persistent; placeholders are examples, not labels.
- Use plain, specific copy. Prefer “Invite a team member” over vague marketing language.
- Use real Youthinity module names: People, Leads, Events, MUN, Community, Tasks, Partners, Finance, Certificates.
- Never imply a student is approved, registered or certified until the backend confirms that state.
- Avoid collecting or exposing sensitive student information unless necessary for a defined programme and protected by role-based access.

## 9. Anti-Patterns — Never Do

- No emojis anywhere in the interface.
- No Inter font.
- No generic serif fonts in software UI.
- No pure black (`#000000`) or harsh black backgrounds.
- No purple, neon-blue, ultraviolet or outer-glow aesthetic.
- No oversized gradient text or gradient CTA buttons.
- No custom mouse cursors.
- No overlapping elements or absolute-positioned content stacks.
- No three equal cards in a row as the default feature layout.
- No generic dashboard made entirely of floating cards.
- No centred hero composition; use a split or left-aligned editorial layout.
- No fake round-number metrics, fabricated activity, fake charts or placeholder success states.
- No generic placeholder organisations or people such as “Acme” or “John Doe”.
- No AI copy clichés such as “Elevate”, “Seamless”, “Unleash” or “Next-Gen”.
- No filler prompts such as “Scroll to explore”, scroll arrows or bouncing chevrons.
- No broken stock image URLs. Use supplied project assets, approved imagery or deliberate neutral placeholders.
- No tiny low-contrast metadata for essential information.
- No glass/transparency behind dense content.
- No animation that blocks, delays or distracts from completing a task.
- No public student sign-up UI; onboarding is invitation-only.

## 10. Stitch Screen Generation Guidance

When generating screens, always specify:
1. Which application is being designed: Admin or Student Portal.
2. The user's role and the task they are completing.
3. The data density and primary action.
4. The exact page composition and responsive behaviour.
5. The relevant design tokens from this document.

### Admin screen prompt pattern
“Design the [screen name] for Youthinity CRM Admin. The user is a [role] completing [task]. Follow the Frost design system in DESIGN.md exactly. Use a calm light canvas, opaque data surfaces, Geist typography, Glacier Blue as the only brand accent, a persistent admin sidebar and a clear page title. Prioritise [key data] in an asymmetric grid. Show realistic empty/loading/error states where data is unavailable. Do not invent live metrics. Include keyboard focus, 44px touch targets and a mobile single-column adaptation.”

### Student portal prompt pattern
“Design the [screen name] for the Youthinity Student Portal. The user is an invited student completing [task]. Follow the Frost design system in DESIGN.md exactly. Use an editorial left-aligned or split layout, welcoming but concise copy, clear programme/event information and an explicit access/registration state. Never expose internal CRM data. Include a mobile single-column adaptation, accessible controls and a clear next action.”

### Screen consistency checklist
- [ ] Correct application and user role
- [ ] Correct Frost palette and typography
- [ ] One clear primary action
- [ ] No invented live data
- [ ] Clear hierarchy and spatial separation
- [ ] Accessible contrast and focus states
- [ ] Responsive mobile composition
- [ ] Reduced-motion behaviour
- [ ] No banned patterns listed above
