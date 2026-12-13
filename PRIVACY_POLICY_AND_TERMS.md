# Privacy Policy, Terms & Conditions, and Disclaimers — Habibi (حَبِيبِي) by SvS Studios

**Effective Date:** 13 December 2026  
**Publisher:** SvS Studios (Queensland, Australia)  
**Application:** *Habibi* (`com.habibi.arabic`, Version 12.0)

## 1. Privacy Policy & Data Safety

### 1.1 On-Device Storage & No Mandatory Account
*Habibi* is designed with a privacy-first, local-first architecture. You do not need to create an online account, submit your name, or provide an email address or password to use the application.
- **Learning Progress & Settings:** Your completed units, XP, streak count, handwriting mastery scores, custom flashcards, and display/audio preferences are stored locally on your device (`localStorage` and on-device SQLite database `habibiSQLite.db`).
- **Operating System Backup:** On Android devices where you have enabled Android's built-in Google Device Backup (`android:allowBackup="true"`), your operating system may back up local application data to your personal Google account under Google's applicable privacy policy. You may also manually export or import a `.json` backup file at any time in **Settings**.

### 1.2 Zero Data Selling & Zero Advertising Trackers
SvS Studios does **not** collect, sell, rent, or share personal information with data brokers, advertisers, or analytics networks. *Habibi* contains zero third-party behavioral advertising SDKs and does not track your location, contacts, photos, or browsing history.

### 1.3 Microphone & Speech Recognition
*Habibi* requests microphone access (`android.permission.RECORD_AUDIO`) **only** when you actively tap a **Speak (`🎙️`)** button during pronunciation or roleplay exercises.
- Spoken audio is processed transiently by your device's operating-system speech-recognition service solely to return a text match score on your screen.
- SvS Studios never records, stores, monitors, or uploads your voice audio to SvS Studios servers.
- You can use *Habibi* without granting microphone permission by tapping *Can't speak right now* on speaking steps.

### 1.4 Network Requests & On-Device Translation Pack
- **Offline Translation Pack (Android):** When you choose to download the optional offline Arabic translation model (`~30 MB`) in **Settings**, the model downloads directly from Google's ML Kit servers onto your device and translates phrases locally thereafter. Use of the ML Kit Translate SDK (`com.google.mlkit:translate`) is governed by the [Google ML Kit Terms of Service](https://developers.google.com/ml-kit/terms).
- **100% Self-Contained Offline Fonts & Styling:** Version 12.0 bundles all stylesheets and SIL-OFL *Noto Naskh Arabic* typography directly inside the application package, making **zero** external font or CSS CDN requests.

### 1.5 Future Optional Cloud Sign-In Standards
If SvS Studios introduces an optional cross-device cloud account in a future version:
- Cloud sign-in will be **strictly opt-in** (local offline mode will remain available).
- All data in transit will be encrypted over HTTPS/TLS, passwords will be protected using industry-standard cryptographic hashing (never stored in plain text), and row-level access controls will isolate each learner's progress record.
- Users will be provided an in-app option to export or permanently delete their cloud account and associated records at any time.

### 1.6 Your Data Controls & Deletion Rights
You retain complete control over your data on your device at all times:
1. **Export:** Save a copy of your learning progress anytime via **Settings ➔ Save / Share Progress**.
2. **Erase In-App:** Permanently clear all local progress and custom flashcards anytime via **Settings ➔ Reset Progress on This Device**.
3. **Uninstall:** Uninstalling *Habibi* removes local application storage from your device.

## 2. Terms & Conditions of Use

### 2.1 Personal Educational License
SvS Studios grants you a personal, non-exclusive, non-transferable, revocable license to install and use *Habibi* for personal, non-commercial educational study of Arabic. You agree not to copy, scrape, redistribute commercially, resell, or reverse-engineer the application's proprietary curriculum datasets, source code, artwork, or audio assets (except to the extent expressly permitted by applicable open-source licenses or mandatory law).

### 2.2 Educational Disclaimer (Not Certified Translation or Professional Advice)
*Habibi* is a language-learning tool covering spoken regional Arabic dialects (Egyptian/Cairo, Levantine, and Gulf/Khaleeji) alongside Modern Standard Arabic (MSA).
- Regional dialects vary naturally by country, city, and social context, and automated Text-to-Speech (TTS), Speech Recognition, or offline neural translations may contain pronunciation or translation approximations.
- Content in *Habibi* is provided **strictly for general educational and cultural learning**. Do **not** rely on *Habibi* or its phrase translator for medical, legal, financial, contractual, emergency, aviation, mining, industrial, or safety-critical communications. Always use a qualified human interpreter or certified translator where accuracy carries legal, health, financial, or safety consequences.

### 2.3 "As-Is" Availability & User Backups
To the fullest extent permitted by applicable law, *Habibi* is provided on an **"as-is"** and **"as-available"** basis without warranties of uninterrupted operation or device-specific TTS/microphone compatibility. Because progress is stored locally on your device in V12.0, you are encouraged to export a backup copy via **Settings ➔ Save / Share Progress** prior to factory-resetting, clearing browser/app storage, or replacing your device.

### 2.4 Limitation of Liability & Statutory Consumer Guarantees
To the maximum extent permitted by applicable law, SvS Studios and its creator(s) shall not be liable for any indirect, incidental, special, punitive, or consequential damages, loss of local progress data, device incompatibility, or loss arising from reliance on educational translations or pronunciations.

**Australian Consumer Law Notice:** Nothing in these Terms excludes, restricts, or modifies any consumer guarantee, right, or remedy conferred on you by the *Australian Consumer Law* (Schedule 2 to the *Competition and Consumer Act 2010 (Cth)*) or any other mandatory statutory consumer protection law that cannot lawfully be excluded. To the extent SvS Studios is entitled to limit its remedies for a failure to comply with a non-excludable guarantee, SvS Studios' liability is limited (at its election) to re-supplying the application/services or refunding the price (if any) paid by you to SvS Studios for the application.

### 2.5 Intellectual Property & Original Content Notice
All *Habibi* curriculum architecture, 1,300 four-register vocabulary entries (5,200 dialectal and MSA forms), 40 triliteral root paradigms, 10 verb-form templates, 12 syntax blueprints, 16 graded reading passages, 22 roleplay dialogues, 40 vector handwriting stroke templates, 50 Stage-Gate assessment items, custom visual artwork, and original Desert Call splash music are original proprietary works **© SvS Studios**. *Habibi* is an independent creation and is not affiliated with, endorsed by, or derived from any third-party language-learning platform or textbook publisher. Third-party open-source components are attributed in `THIRD_PARTY_LICENSES.md` and inside **Settings ➔ Original Copyright & Open-Source Notices**.

### 2.6 Governing Law
These Terms are governed by the laws in force in the State of Queensland and the Commonwealth of Australia.
