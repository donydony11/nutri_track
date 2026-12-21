# NutriTrack

Aplicație iOS nativă în SwiftUI pentru jurnal nutrițional, SwiftData și scanare AI cu Gemini. Interfața este în limba română și țintește iOS 17+.

## Deschidere în Xcode

1. Deschide `NutriTrack.xcodeproj` în Xcode 15 sau mai nou.
2. Selectează un simulator iPhone cu iOS 17+ sau dispozitivul tău.
3. În `Config.swift`, înlocuiește `YOUR_GEMINI_API_KEY` cu cheia ta Gemini. Pentru un test rapid nu este obligatoriu: aplicația intră automat în modul demo și returnează o pizza mock.
4. Rulează cu **Cmd+R**. SwiftData creează automat baza locală la prima rulare.

## Gemini API

Cheia este folosită direct din aplicație pentru prototip. Pentru producție, nu păstra cheia în aplicația client; folosește un backend/proxy. Modelul folosit este `gemini-2.5-flash`, cu răspuns JSON strict. Erorile de rețea, cheia invalidă și JSON-ul invalid sunt afișate în UI.

## Funcționalități incluse

- Dashboard cu kcal rămase, progress ring, macro-uri și grupare pe mese.
- Căutare locală pentru Pizza Margherita, Shaorma, Piept de pui cu orez și Omletă.
- Ingredient Modifier Screen: includere/excludere, cantități cu stepper, adăugare de ingredient și totaluri recalculate live.
- Cameră și PhotosPicker pentru scanare; confirmare înainte de salvare.
- Mock fallback fără cheie API.
- SwiftData pentru `MealEntry`, `FoodItem`, `Ingredient`, `DailyGoal`.
- Light/Dark Mode prin Material și culori SwiftUI.

## Instalare pe iPhone fără costuri și fără cablu

### Varianta 1: Wireless Debugging în Xcode

Apple cere ca iPhone-ul să fie împerecheat inițial cu Mac-ul pentru dezvoltare wireless. Dacă ai acces la un cablu măcar o singură dată, conectează iPhone-ul, apasă **Trust**, activează **Window > Devices and Simulators > Connect via network**, apoi poți rula ulterior prin aceeași rețea Wi‑Fi fără cablu. Ai nevoie de un Apple ID gratuit adăugat în Xcode (**Settings > Accounts**); aplicațiile semnate cu cont gratuit expiră de regulă după 7 zile și trebuie reinstalate.

Dacă nu ai avut niciodată împerecherea inițială, Xcode nu poate face pairing complet doar prin Wi‑Fi în toate versiunile iOS/macOS. În acest caz folosește varianta de sideloading de mai jos sau un Mac al unui prieten pentru pairing inițial.

### Varianta 2: GitHub Actions + sideloading

Workflow-ul `.github/workflows/ios-build.yml` rulează pe `macos-latest` și produce un build `.app` într-o arhivă. Un `.ipa` unsigned nu poate fi instalat direct pe iPhone: iOS cere ca aplicația să fie semnată cu un certificat/profil. Workflow-ul este intenționat fără secrete Apple, deci produce artefact de build pentru testare/sideloading ulterior.

1. Creează un repository GitHub și urcă proiectul.
2. Așteaptă workflow-ul **Build iOS** din tab-ul Actions.
3. Descarcă artefactul `NutriTrack-build`.
4. Pentru instalare gratuită, folosește AltStore/SideStore sau Sideloadly, conform instrucțiunilor lor actuale. Acestea cer în continuare Apple ID, iar aplicațiile gratuite au limitări de expirare și număr de aplicații. SideStore poate reîmprospăta aplicația prin Wi‑Fi după configurarea inițială; nu există o metodă oficială Apple de instalare permanentă, gratuită, complet fără computer sau semnare.

Nu include cheia Gemini în repository sau în artefactele publice.

### Varianta 3: Preview imediat

În Xcode selectează un simulator iPhone 15/16 cu iOS 17+ și apasă **Cmd+R**. Pentru SwiftUI previews, deschide fișierele View și apasă **Resume** în canvas. Modul demo permite testarea întregului flow fără cheie și fără internet.

## Structură

- `Models/Models.swift` — modele SwiftData
- `Views/` — Dashboard, Search/Ingredient Editor, Scanner, Settings și componente
- `ViewModels/` — stare comună a aplicației
- `Services/` — Gemini REST și database local
- `Config.swift` — placeholder pentru cheia API
- `Info.plist` — permisiuni cameră și galerie
