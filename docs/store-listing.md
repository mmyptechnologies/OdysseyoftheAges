# Odyssey of the Ages: store listing and forms

Copy-paste text and answers for Google Play Console and App Store Connect.
Release builds use this app's production AdMob app and ad-unit IDs (debug/profile builds use Google's sample test ad units). Review every privacy and audience answer before release.

## Names and short text

| Field | Store | Limit | Text |
| --- | --- | --- | --- |
| App name | Both | 30 | Odyssey of the Ages |
| Subtitle | Apple | 30 | Run Through Legendary Worlds |
| Short description | Play | 80 | Run, jump and slide through ten legendary worlds of ancient India and beyond. |
| Keywords | Apple | 100 | endless runner,india,ayodhya,dwarka,ganga,lanka,himalaya,indus,adventure,king,arcade,ancient,myth |
| Promotional text | Apple | 170 | Season 1 Jambudvīpa is here: ten worlds from Ayodhya to the sunken city of Dwarka. Run, collect mudras and unlock every royal outfit! |
| Category | Play | | Game › Arcade |
| Category | Apple | | Primary: Games, sub-categories Arcade and Action. Secondary: Adventure |
| Developer / seller | Both | | MMYP Technologies |
| Copyright | Apple | | © 2026 MMYP Technologies |
| Price | Both | | Free |

## Full description (Play "Full description", Apple "Description", 4000 max)

```
Long ago, every age of the world was bound by one thread of golden light. Then the thread broke, and its relics scattered across Jambudvīpa. One crowned king sets out to bring them home.

Odyssey of the Ages is a fast, colourful endless runner through legendary worlds. Swipe to change lanes, jump over gaps, slide under fallen arches and collect gold mudra coins as you race toward the last city of legend.

SEASON 1: JAMBUDVĪPA, TEN WORLDS
• Ayodhya Run: lantern-lit palace streets of the royal city
• Ganga Run: sunrise ghats, boats and floating planks across the river
• Thar Desert Run: blazing dunes, sand traps and rolling boulders
• Himalayan Run: ice crevasses, rope bridges and snowy monasteries
• Vijayanagar Run: granite bazaars and toppling palace pillars
• Dragon Valley: a fantasy gorge of fire and stone
• Lanka Run: a golden palace and its moat of floating platforms
• Indus Run: the brick cities of an ancient river valley
• Dwarka: The Sunken Kingdom: coral ledges in a deep sea trench
• Dwarka Run: The Final Legend: the golden city and the final bridge

FEATURES
• Hand-painted 3D-style worlds, each with its own art, music and obstacles
• A royal outfit for the king in every world
• Daily rewards, missions and upgrades to power up your runs
• Revive with earned coins, gems or an optional rewarded ad
• Simple one-thumb swipe controls
• Plays offline, no account needed
• Available in English, Hindi, Bengali, Marathi and Tamil

Lace up, Your Majesty. Your odyssey begins now.
```

## What's new (version 1.0.0)

```
The first release of Odyssey of the Ages: Season 1 Jambudvīpa with all ten worlds.
```

## Privacy and data

| Form | Answer |
| --- | --- |
| Privacy policy URL | https://markmyproperty.com/mmyp/odysseyoftheages (the hosted copy of `docs/privacy.html`) |
| Play › Data safety › Does your app collect or share any of the required user data types? | **Yes** — Google Mobile Ads automatically collects and shares data. Review Google's current disclosure guide and map it to the Play form for the exact SDK version and settings. |
| Play › Data safety › likely SDK data types | IP address/general location, app interactions, diagnostics, and device/account identifiers; Google says SDK data is encrypted in transit. Confirm each purpose, sharing, retention and optionality in the current form. |
| Play › Data safety › Account deletion | Not applicable: the app has no accounts |
| Apple › App Privacy › Do you or your third-party partners collect data from this app? | **Yes.** Review Google's current iOS SDK disclosure and the generated privacy manifest; report the data types and purposes that apply to this build. |
| Apple › Export compliance (encryption) | None: `ITSAppUsesNonExemptEncryption` is set to NO in Info.plist, so App Store Connect will not ask each build |
| Play › Ads | **Yes, my app contains ads** |
| Play › App access | All functionality is available without special access |
| Play › Government app / Financial features / Health | No / None / None |

## Content rating

### Google Play (IARC questionnaire)

Category: **Game**.

| Question | Answer |
| --- | --- |
| Violence (any) | No. The hero stumbles when he hits an obstacle; nobody is hurt, there are no weapons or enemies to fight |
| Fear / horror | No |
| Sexuality / nudity | No |
| Language (profanity) | No |
| Controlled substances (drugs, alcohol, tobacco) | No |
| Crude humour | No |
| Gambling or simulated gambling | No (daily rewards are fixed, there are no random paid rewards or loot boxes) |
| Users can interact or exchange content | No |
| Shares user's location | No |
| Allows purchase of digital goods | No |
| Unrestricted internet / web browser | No |

Expected result: IARC 3+, PEGI 3, ESRB Everyone.

### Apple (Age rating)

Answer **None** to every content row (cartoon or fantasy violence, realistic violence, horror, mature themes, profanity, sexual content, alcohol/drugs, simulated gambling, medical) and **No** to unrestricted web access, user-generated content, messaging and contests. Not "Made for Kids". Expected rating: **4+**.

### Play › Target audience and content

Age groups: **9–12, 13–15, 16–17, 18+**. The game is child-friendly and uses child-directed Google Mobile Ads requests. Before release, complete Play's Families and ads requirements, configure AdMob for child-appropriate ads, and verify that the chosen inventory and SDK version are permitted for the declared age groups.

## Graphics

| Asset | Store | Size | File |
| --- | --- | --- | --- |
| App icon | Play | 512 × 512 PNG | `release/store-graphics/play-icon-512.png` |
| Feature graphic | Play | 1024 × 500 | `release/store-graphics/play-feature-1024x500.png` |
| Phone screenshots (2–8) | Play | 1080 × 2160 | `release/screenshots/play/` |
| iPhone 6.9" screenshots (1–10) | Apple | 1320 × 2868 | `release/screenshots/iphone-6.9/` |
| App icon | Apple | 1024 × 1024 | already inside the iOS build |

The iOS app is set to iPhone only (portrait), so no iPad screenshots are needed. It still runs on iPads in iPhone mode.

## Contact details the stores need

- Support email (both): support@markmyproperty.com
- Support URL (Apple): https://markmyproperty.com/mmyp/odysseyoftheages · marketing URL: https://markmyproperty.com
- App Review contact (Apple, private): name, phone and email of whoever answers Apple's reviewers
- Sign-in required for review: No
