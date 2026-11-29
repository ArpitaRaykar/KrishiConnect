# KrishiConnect v17.8

Agricultural trade, farmer community and market insights in one platform.
Stack: **PostgreSQL 16 + FastAPI (Python) + vanilla JS frontend**, JWT login, 6 interface languages (English, ಕನ್ನಡ, हिन्दी, मराठी, తెలుగు, தமிழ்).

## What's new in v17.11
* **Greeting under the name** – every dashboard and page shows "Namaste, Name" first and "Good morning · date · place" below it.
* **Professional menu icons** – the top menu, search, alerts, language and location use PNG line icons (`frontend/img/ic/`, Lucide, ISC licence).
* **Live tracking is inside Orders** (a "Live tracking" tab and button); farmers and sellers no longer see Market in the menu.
* **Checkout** – quantity, **home delivery or farm pick-up**, **delivery details** (name, phone, address, landmark, PIN code, date, time), **coupons**, **delivery charge** (₹50 + ₹8/km + ₹10/quintal, max ₹2,500, free above ₹25,000) and pay on delivery (cash / UPI). Starter coupons: WELCOME10, KRISHI100, FREEDEL, PLUS5. Admin → Coupons & plans to add or change coupons.
* **Krishi Plus** – the buyer delivery plan (₹99/month or ₹999/year, demo payment): free delivery on every order and the members' coupon PLUS5.
* **Emails** – when a buyer sends a request the farmer / seller gets an email; when the farmer accepts (or declines, starts delivery, delivers) the buyer gets an email. Needs the Gmail settings in `backend/.env`. Demo accounts (…@krishi.in) are never emailed. Admin → Coupons & plans shows every order email.
* **Pop-up alerts** – a farmer / seller sees a pop-up the moment a request arrives (View request), the buyer when it is accepted or on the way.
* **Orders pages** redesigned for every role: totals, status tabs, search, order cards with progress steps, delivery details, price breakdown, actions and a printable **invoice**.
* **Seller dashboard** – new **My products** and **Ordered products** sections.
* **Profile** – the role badge and the farm details are no longer shown twice; one Save button.
* **Mandi prices** – one big search bar with suggestions (state, district, mandi or crop).
* **Footer** – Developed by **Shirisha K S** (97313 97983) and **Arpitha** (94806 21386), **Chanakya University**.

## What's new in v17.10 (professional layout, several roles per person)
* **One person, several roles:** choose Farmer / Buyer / Seller (one or more) when registering; add or remove roles in Settings → My roles; switch from the account menu ("Switch role"); admins give roles on the Users page. The login "Login as" list accepts any role the account has, and only that role's dashboard opens.
* **Header in two rows:** row 1 – search button, location, language, alerts, account and the logo (top right); row 2 – the menu. The second white search bar is gone. Items already in the top bar (alerts, profile, location, videos, features) are no longer repeated in the menu.
* **Full-width pages**, a **greeting line with your name** at the top of every page, and a **footer** on every page.
* **PNG icons everywhere:** every emoji icon is shown as a PNG image (frontend/img/e/ – Noto Emoji, Apache 2.0), so icons look the same on every computer and phone.
* **Weather:** the separate Weather page is removed; a small weather button on each dashboard opens the current weather, 5-day forecast and weather at nearby mandis.
* **Each feature once:** the two weather cards, the "Mandi prices" / "Ask the community" hero buttons (already in the menu), the verified chips, the seller's "Orders to confirm" (same as Buyer requests) and the schemes card on the Community page were removed.
* **Mandi prices:** states, districts and mandis are now full-width rows across the page, and the Market outlook price ticker is shown at the top.

## What's new in v17.9.2 (role-based login)
* **"Login as" dropdown** on the login page: tap it to see the roles – Farmer, Buyer, Seller, Admin – each with its own PNG icon (frontend/img/roles/).
* **Role-based access:** the chosen role must match the role the account was registered with (checked on the server before any OTP is sent). Choosing the wrong role shows e.g. “This account is registered as Farmer, not Buyer”.
* After login, **only that role's dashboard opens** – farmer → farmer dashboard, buyer → buyer dashboard, seller → seller dashboard, admin → admin dashboard.

## What's new in v17.9.1 (Mandi prices – all products, by category)
* **Product categories** on the Mandi prices page: 🥦 Vegetables, 🍎 Fruits, 🌾 Cereals & millets, 🫘 Pulses, 🥜 Oilseeds, 🌶️ Spices, 🌸 Flowers, 🌰 Dry fruits & nuts, 🥥 Plantation & cash crops, 🐄 Livestock, dairy & fish – tap a chip to filter.
* **🧺 All products & prices** tab: every product with today's average, lowest and highest price (and where), for all India or one state. Tap a product to see every mandi's price, highest first – so a farmer sees where to sell.
* **Show all products** at any mandi: the live government feed only lists the crops a mandi traded that day, so the rest are shown with the state's average price (clearly marked “State average”). Prices from the last 10 days are kept, with their date.
* The sample dataset now has 93 products in all categories (used only until live data.gov.in data is loaded). The Mandi page loads about 20× faster.

## What's new in v17.9 (languages, live temperature, live tracking page)
* **Every page changes language.** If the free Google translator refuses some words for a moment, KrishiConnect now retries by itself (after 8 s, 30 s and 90 s), so leftover English words get translated without reloading. Placeholders in text boxes and long paragraphs are translated too, and the top menu re-fits after the language changes.
* **🌡️ Live temperature in the top bar** – current temperature and humidity at your location (GPS, or your city if GPS is off). Refreshes every 15 minutes; click it to open Weather.
* **🌦️ Weather page fixed** – a new **📍 Weather at my location** card (now + 5 days) at the top; market weather keeps working even when OpenWeatherMap refuses the key (it falls back to free Open-Meteo automatically); city search no longer fails with a new key. The page refreshes itself every 15 minutes.
* **🚚 Live tracking page** (top menu → Live tracking) for farmers, sellers, buyers and admin: every delivery on one map – 🌾 farm → 🚚 vehicle (live GPS) → 🏠 buyer's location – with distance left, arrival time and a progress bar. Updates every 15 s. Tap any pin or row for the full tracking view. "All" also shows deliveries completed in the last 7 days.
* Fixed: a stray "[object Promise]" text on the farmer and seller home pages.

## What's new in v17.8 (live tracking + market weather)
* **Buyer request → farmer, instantly.** When a buyer sends a request (optionally with her live GPS location), the farmer's Home page shows it within seconds with the buyer's distance and a 🗺 Map link – no reload.
* **🚚 Live delivery tracking.** After accepting, the farmer taps **Start live tracking**: the phone's GPS is sent every 15 s (and at least every 20 s while parked), the order becomes *On the way*, and the buyer is notified. Buyer, farmer and admin see a live map (🌾 farm → 🚚 vehicle → 🏠 buyer) with distance left, arrival time, speed, last update and the order history. Maps use Leaflet + OpenStreetMap (free, bundled in `frontend/vendor/leaflet`).
* **🌦️ Market weather** (top menu → Weather): real-time temperature, humidity, wind, rain chance at every mandi of a state / district, as cards or on a map; **📅 5-day forecast** for any market; search **any city, town or village**. Uses **OpenWeatherMap** when `OPENWEATHER_API_KEY` is set in `.env`, otherwise (or while a new key is not active yet) free Open-Meteo.
* **Buyer Home page**: *My deliveries* (live) and *Weather at your state's mandis* in their own row – no more empty space beside the charts.

## What's new in v17.7 (stability)
* **Home pages always open.** Orders, reviews and reports that point to a deleted product or user are skipped; optional sections (suggestions, price outlook, mandi snapshot) can fail on their own without stopping the page; if anything still breaks, the server repairs the database and retries once. Any other page that hits an old broken record repairs it on the spot and asks you to tap *Try again*.
* **Cleaner sign-in code screen**: short, friendly messages (technical details folded under *Why?*), demo accounts (`…@krishi.in`) never try to send email, and the *mobile instead* link is hidden when no SMS service exists.
* **Version shown** on the sign-in card (`v17.7`) and in the server window (`[KrishiConnect] Version 17.7 starting`) – so you can check the update is really running.

## What's new in v17.6 (data repair)
* **Mandi prices no longer disappear.** Before, the first live sync from data.gov.in deleted the whole price dataset even when the live feed had only a few rows (early morning). Now the full dataset stays until the live data is large (≥ 1,500 rows from ≥ 8 states), and the page shows each market's **latest** price from the last 7 days. A wiped dataset is rebuilt automatically at start-up. Live sync now downloads **all India** (up to 20,000 rows); `DATA_GOV_STATE` is only your home state.
* **Dashboards fixed** – "'NoneType' object has no attribute 'name'": records pointing to deleted products / users are cleaned at start-up.
* **Price trends fixed** – "Cannot read properties of undefined": missing monthly price history is rebuilt at start-up.
* **Videos**: the server checks each video with YouTube at start-up; videos whose channel blocks other websites open directly on YouTube, deleted ones are hidden; every player has an *Open in YouTube* button.
* **Login code email**: if you log in with the same Gmail that sends the codes, the screen tells you to look in Gmail's *Sent* / *All Mail* folder (Gmail does not put mail to yourself in the Inbox).

## What's new in v17.5
* **Login fixed** – "AttributeError: 'NoneType' object has no attribute 'strftime'" after entering the OTP. Old accounts had an empty *created* date; the start-up repair now also fills empty dates.
* **👤 Account menu** (top right, your name ▾): Edit profile · ⚙️ Settings · 📍 Use my live location · 🎬 Videos · 📋 Features · ⎋ Log out.
* **⚙️ Settings page**: language, text size (Normal / Large / Extra large for elderly users), live location, Krishi Mitra read-aloud and voice test, account and log out.
* **📍 Real-time location**: a 📍 chip in the top bar and in Settings uses the phone / laptop GPS; the village, district and state come from OpenStreetMap (free, no key). Optional live tracking keeps it updated while the app is open. Used for nearby buyers (📍 Near me), farm weather and distances.
* **Krishi Mitra speaks your language**: it answers in the language you write or speak (Telugu, Kannada, Hindi, Tamil… even typed in English letters), switches when you say "reply in Telugu", and then the microphone listens in that language.
* **🎬 Farming videos**: a Videos page with 20 hand-picked YouTube videos (PM-Kisan e-KYC, crop insurance, KCC, drip irrigation, jeevamrutham, e-NAM, tomato, neem, soil testing) in Hindi, Telugu, Kannada, Tamil and English; ▶ *Watch how* on scheme cards; *Videos: how to grow & sell* on every product; a *Learn with videos* card on Home; video search with an optional free `YOUTUBE_API_KEY` for the newest videos.

## What's new in v17.4 (email OTP fix)
* **"SMTPServerDisconnected: Connection unexpectedly closed" fixed.** If Gmail port 587 is closed, the app automatically retries on port 465 (SSL). Common setup mistakes are cleaned (`gmail.com` as host, spaces in the app password, SSL flag with port 587). If both ports are blocked, the message says why in plain words: antivirus email shield or college / office Wi-Fi.
* **Sign-up is never stuck.** In demo mode (`DEV_SHOW_OTP=1`, the default) a failed email shows the code on screen with the reason. With `DEV_SHOW_OTP=0` (real deployment) the error is shown instead.
* **No fake SMS option.** The sign-up form only offers *Mobile (SMS)* when an SMS service is really set up; otherwise it says the code comes by email.

* **📋 Project features page** (top menu → More → Features): the required features of the project – registration & roles, adding products, search & filter, purchase requests & orders, ratings, community, smart search & recommendations, price trends & forecasting, dashboard & notifications, QR traceability, administration – each with live numbers from the database, the steps to use it and a button that opens it.
* **Voice assistant works without Gemini.** Built-in guide for every chip and common question: *Explain this page* (every page, per role), how to sell / accept requests / buy / rate / use QR / see forecasts / ask the community / change language, mandi prices, government schemes, opening pages. Replies are translated to the chosen language when the internet is available; if the online voice fails, the browser's own voice reads the answer.
* **start.ps1 checks your keys** every time: renames `.env.txt` → `.env` (Notepad mistake), shows which Gemini key will be used (`AIza…1234`), and warns about an old key saved in Windows.

* **Gemini key fixes.** The key in `.env` now always wins over an old `GEMINI_API_KEY` left in Windows (set once with `setx`). Quotes, a trailing `# comment`, spaces and invisible copy-paste characters are removed automatically. The app asks Google which models your key can use and picks the newest *flash* model, so retired models (2.0 / 2.5 flash) no longer break it.
* **Clear errors.** When the server starts, its window prints either `Gemini AI: OK – key AIza…1234 …` or the exact reason it fails (invalid key, API switched off, key restricted, free limit used up). Open `http://localhost:8000/api/assistant/status?test=1` any time to see the same check.
* **Krishi Mitra in the farmers' community, always.** Every question has a 🤖 *Ask Krishi Mitra* button and a 🎤 *Speak your question* button. Questions about loans, insurance, irrigation, machines, livestock, fish or subsidies get the matching **verified government schemes** instantly – even with no AI key. Other questions get safe next steps (KVK, Kisan Call Centre 1800-180-1551) while the AI is offline. With a working key, AI answers use the verified scheme figures.
* **Government schemes & subsidies** are back in the top menu (a v14 change had removed them) and shown as a *Schemes for you* card on Home and Community. **20 schemes** (7 new, checked 21 Nov 2026): National Mission on Natural Farming, MIDH horticulture subsidy, National Livestock Mission, PM Matsya Sampada, PM Dhan-Dhaanya Krishi Yojana, **Annadata Sukhibhava (Andhra Pradesh)** and **Rythu Bharosa (Telangana)**. State schemes appear as eligible only for farmers of that state (set in Profile / Schemes).

### Fixing "Google says this API key is not valid"
1. Open https://aistudio.google.com/apikey → **Create API key** → copy it (starts with `AIza`, 39 characters).
2. In `.env` (next to `start.ps1`) write exactly: `GEMINI_API_KEY=AIza...` – one line, nothing else on it.
3. Restart the server (`Ctrl+C`, then `.\start.ps1`) and read the `Gemini AI:` line in the server window.
4. If it still says *not valid*, compare the 4 characters it shows with the end of your key in AI Studio. Different → an old key is being read; check there is only one `GEMINI_API_KEY` line in `.env`. Same → delete that key in AI Studio and create a new one.

## What's new in v17.1 (bug fix)
* **Fixed "Something went wrong – can only concatenate str (not NoneType)" on the dashboard.** Databases upgraded from older versions had empty values in columns added later. The server now repairs them on every start (`backend/app/nullsafe.py`) and guards against new ones. Every screen was checked for farmer, buyer, seller, admin and freshly registered users.
* Price trends no longer crash when a price is 0; products with no photo show a "No photo yet" picture.

## What's new in v17
* **Quintals only, with realistic stock.** The demo farmers now hold real quintal stocks (8–80 quintal) instead of the leftovers from the old kg conversion (0.4 quintal). Existing databases are fixed once at start; real users' listings are never touched. Demo orders are 1–8 quintal. Hindi labels, the edit form, the voice assistant's price answer and the "Low stock" warning (now under 5 quintal) all use quintals – no kg anywhere on screen.
* **No duplicate request lists:** the farmer dashboard has one "New buyer requests" panel (live, with ✅ Accept / ❌ Decline); the old "Requests waiting for you" card is gone.
* **🌦️ Weather at your farm** on farmer and seller dashboards: today + 5 days, rain chance, and one plain-language tip ("Rain likely Sunday – keep harvested crop covered"). Tap **🔊 Listen** to hear it in the chosen language. Uses **Open-Meteo – free, no API key, no sign-up.**
* **Free services only.** If no SMS gateway is set up, the OTP goes to the user's email (Gmail SMTP is free). Paid Fast2SMS/Twilio are optional and switched off by default.

### Free APIs used (no paid service needed)
| Feature | Service | Key needed? |
|---|---|---|
| Live mandi prices, all India | data.gov.in (AGMARKNET) | Free key – `DATA_GOV_API_KEY` |
| Krishi Mitra AI + community answers | Google Gemini (AI Studio free tier) | Free key – `GEMINI_API_KEY` |
| OTP by email | Gmail SMTP (App password) | Free – `SMTP_USER`, `SMTP_PASSWORD` |
| Farm weather | Open-Meteo | **No key** |
| Language translation | Google public translate endpoint | No key (optional `GOOGLE_TRANSLATE_API_KEY`) |
| Voice input / read-aloud | Browser Web Speech API + server `/api/tts` | No key |
| QR codes for traceability | `segno` (runs on your server) | No key |

## What's new in v16
* **Quintals everywhere (1 quintal = 100 kg).** Products are listed with price in ₹ per quintal and quantity in quintals (decimals allowed, e.g. 2.5). Orders, dashboards, mandi prices, price trends, forecasts and the voice assistant all use quintals. Existing data is converted once automatically (kg ÷ 100, ₹/kg × 100).
* **Requests go straight to the farmer:** the buyer taps **📩 Request** on a product, picks quintals with big − / + buttons and taps **Send** – the farmer's dashboard shows it within seconds (pop-up + "New buyer requests" panel with big ✅ Accept / ❌ Decline buttons). The old "request list" step is gone.
* **Focused top menu** (icon above a short label, easy to recognise without reading):
  * Farmer / Seller: Home · My products · Buyer requests · Market · Mandi prices · Price trends · Community · Alerts · Profile · 🔊 Help
  * Buyer: Home · Market · My orders · Saved · Mandi prices · Price trends · Community · Alerts · Profile · 🔊 Help
  * Admin: Home · Users · Products · Orders · Community · Prices · Mandi prices · Alerts · Profile
* **🔊 Help on every page:** Krishi Mitra explains the current page aloud in the chosen language – made for users who cannot read well. Larger text and buttons throughout.
* **Live mandi data:** add `DATA_GOV_API_KEY` in `.env` (free from data.gov.in); today's prices for all of India download automatically at start and every 6 hours.

### Feature overview
Registration with OTP and role-based access (farmer, buyer, seller, admin) · products with photos, prices, quantities and location · search, filters and product details · purchase requests and order tracking · ratings and reviews · farmer community with AI answers · smart search and recommendations · mandi prices for every state and district · price trends and 3-month forecasts · personal dashboards · live notifications · QR codes for product traceability · admin management of users, products, orders and community · 12 languages · multilingual voice assistant.

## What's new in v15
* **Fix – registration failed with `null value in column "district" of relation "users"`.** Databases created by an older version kept extra REQUIRED columns that today's code never fills. At every start (and on the spot when it happens) the server now makes such leftover columns optional – no data is deleted – and repairs id counters.
* **Clear error messages:** database problems are explained in plain words (old database layout repaired → tap again; email/mobile already registered → log in; database not running → start it), with a short reference for the developer.

## What's new in v14
* **Professional sign-in / register page:** calm brand panel (logo, headline, three key points, real numbers) and a clean white form card; on phones the form appears immediately under a short header. The demo account is no longer pre-filled, and the assistant button no longer covers the form.
* **Real OTP delivery – settings in `.env`:**
  * SMS to Indian mobiles with **Fast2SMS** (Quick SMS route, no DLT registration): set `SMS_PROVIDER=fast2sms` and `FAST2SMS_API_KEY=…`.
  * Email with **Gmail**: set `SMTP_USER`, `SMTP_PASSWORD` (a Google *App password*) and `SMTP_FROM`.
  * Until one is set, the app stays in demo mode and shows the code on screen.
* Email check no longer depends on a DNS lookup for big providers (Gmail, Yahoo, Outlook, Rediff…).

## What's new in v13
* **`start.ps1` – run the app on Windows without Docker for the backend.** It stops the OLD server still running on port 8000 (it keeps old code in memory even after you unzip new files), starts the database container if needed, installs packages and starts the new server. Use `update.ps1` if you run everything in Docker.
* `.env` is now loaded for every start (Docker or `uvicorn` directly), so `GEMINI_API_KEY`, SMTP and other settings always apply.
* **AI key:** both Google endpoints are tried (Vertex AI express and AI Studio) and the one that accepts the key is remembered. If Google rejects the key, the assistant says so in one clear sentence and how to get a new key.
* The warning banner now says plainly when an old server program is still running, with both version numbers.

## What's new in v12
* **Fix – registration "Server error" on databases carried over from older versions.** On PostgreSQL the id counter of a table can fall behind the existing rows; then every new account failed with a duplicate-key error. The counters are now repaired automatically at every start, and registration repairs them on the spot if needed.
* **No more old cached screens after an update:** the server tells browsers to re-check JS/CSS/HTML on every visit, and every file link carries a version tag.
* Error messages now include the actual reason (e.g. `IntegrityError: …`) so a problem can be diagnosed from a screenshot.
* `update.ps1` – run `.\update.ps1` in PowerShell to stop the old version, rebuild and start the new one.

## What's new in v11
* **Fix – "Server error" after entering the OTP.** When the code was submitted twice at the same moment (for example *Fill in for me* plus a tap on *Verify & continue*), the second request crashed. Verification is now safe against double submits: a repeated request just signs in to the account the first one created.
* **One OTP only:** on the Register tab choose **📱 Mobile (SMS)** or **📧 Email**; one 6-digit code is sent there. The OTP screen can switch to the other channel ("Send the code to my email/mobile instead"), for login too.
* **Fix – assistant gave the same answer to every question.** Gemini 2.5 Flash spent the small output budget on hidden "thinking" and returned an empty answer, so the offline fallback replied each time. Thinking is now off for the flash model and the budget is larger. If Google still refuses (wrong key, Vertex AI API not enabled, quota), the assistant now shows the exact reason, and the server log prints `Assistant AI error: …`.
* `GET /api/assistant/status?test=1` makes one tiny real call to Gemini and reports whether your key works.

## What's new in v10
* **Krishi Mitra AI (Google Gemini).** Put your key in the `.env` file as `GEMINI_API_KEY=...` (already filled in for you). Keys starting with `AQ.` use Vertex AI express mode; keys starting with `AIza` use Google AI Studio. `.env` is listed in `.gitignore`, so it is never uploaded to GitHub.
* **Community answers itself:** when someone posts a question, Krishi Mitra AI replies in the thread within a few seconds, in the same language as the question, and the person gets a notification. A thread can also be answered with the **🤖 Ask Krishi Mitra AI** button, and typing **@ai** in a reply asks a follow-up. Every post and reply has a **🔊 Listen** button.
* **Voice assistant on every page (green "Krishi Mitra" button, also on the sign-in page):** speak or type in any of 12 languages; the answer is read aloud. It knows today's mandi prices and your own orders/products, can **explain the current page** for elderly farmers, and opens pages by voice ("open my orders", "मंडी भाव दिखाओ"). Without the key or internet it still tells mandi prices and opens pages.
  * Voice input works in Chrome and Edge (desktop and Android). If the device has no voice for a language, speech comes from the server (`/api/tts`).
* **Removed:** the "Your workspace" tile grid, the KPI cards and the Tip of the day on the dashboards; the demo-account box on the sign-in page; the Admin card on the main dashboard (admins still reach their dashboard with "Go to my dashboard").

## What's new in v9
* **Whole app in 12 languages:** English, हिन्दी, ಕನ್ನಡ, తెలుగు, தமிழ், मराठी, বাংলা, ગુજરાતી, മലയാളം, ਪੰਜਾਬੀ, ଓଡ଼ିଆ, اردو. Choosing a language changes everything on screen: menus, buttons, dashboards, product and mandi names, posts, schemes, pop-ups and placeholders. Switching back to English restores the exact original text.
  * The main screens are translated offline in Hindi, Kannada, Telugu, Tamil and Marathi (`backend/app/translations.json`). Everything else is machine-translated once by the server, saved in the `translations` table and reused for every user.
  * The server needs internet for the first machine translation of each text. For an official, high-volume setup set `GOOGLE_TRANSLATE_API_KEY` (Google Cloud Translation); without it Google's public endpoint is used. With no internet the text simply stays in English.
* **Farmer dashboard updates live:** when a buyer sends a request (or any order changes), the farmer's/seller's dashboard, Orders and My products pages refresh by themselves within about 4 seconds. A green pop-up shows "New purchase request" and the Orders menu shows a count badge (`GET /api/live`).
* **Mandi Prices rebuilt:** three counters (**Total mandi markets · States & UTs · Districts**) and two views: **By state & district** (choose a state → choose a district → every mandi there with today's price, min–max and a product note) and **All mandi markets** (all mandis in India in one searchable, scrollable table with a state filter).
* **Unwanted data removed:** fake sign-in figures (10K+ / 2.5K+ / 50+) are replaced by real counts from the database (`/api/public/stats`); a duplicate demo line, the long sample banner, unused images and the old overridden code (old Mandi pages, old login and dashboard code) are gone.

## What's new in v8
* **Green & white only.** Every colour in the app (menus, buttons, charts, dashboards, mandi tiles, pop-ups, OTP emails and the logo itself) is now a shade of green or white.
* **Krishi Connect logo top-left on every page**, including the sign-in page (horizontal top menu bar on desktop, compact header on phones).
* **Simpler sign-up:** name, Gmail and mobile number (+ password). One OTP goes to the email and one by SMS to the mobile; both must be entered.
* **Main dashboard after the OTP:** four cards – **Farmer, Buyer, Seller, Admin**. Your own role is marked; *Continue as Farmer/Buyer/Seller* switches your workspace (API `PUT /api/me/role`), each with its own dashboard and menu. Admin opens only for staff accounts. "Main dashboard" is always the first item in the top menu.
* **Top menu:** items that don't fit the screen move into a **☰ More** drop-down, so the bar never scrolls sideways.
* **Request sent:** the button turns deep green with a ✓, the product card gets a green outline, a green toast appears and a pop-up confirms the request.
* **Mandi Prices for all of India:** the demo snapshot now covers **126 mandis in all 36 states and union territories (123 districts)**, is always dated *today*, and shows a live "Today" badge. Total Mandi / States / Districts tabs, location links and one-line product descriptions as before. Real prices still come from the data.gov.in sync.
* Fix: importing a CSV no longer fails when it updates a row that was part of the sample snapshot.

## What's new in v7
* **Horizontal top menu bar** on desktop (logo top-left, role menu, language, profile); bottom bar on phones with the logo in the header.
* **Mandi Prices page in 3 parts:** **Total Mandi** (every market with district, state, map link, today's price per product and a one-line product description, scrollable), **States** and **Districts** (tap a state to see its districts, a district to see its mandis).
* **Request sent:** the button turns amber ("✓ Request sent") and a pop-up confirms the request, with a link to My requests.
* Live data now defaults to **all of India** (state filter empty). The demo snapshot covers ~46 markets in 20 states; real prices for every mandi come from the data.gov.in sync.

## What's new in v6
### 1. OTP now reaches the user's mobile (real SMS)
**Why it didn't arrive before:** no SMS service was connected, so the app ran in demo mode and only showed the code on screen. Sending a real SMS in India needs an SMS gateway account.

**Switch it on (about 5 minutes):**
1. Sign up at **fast2sms.com** with your mobile number (new accounts get a small free test credit).
2. In Fast2SMS open **Dev API** and copy the **API key**.
3. In KrishiConnect log in as **admin → SMS & Email**: Provider = Fast2SMS, paste the key, Route = **Quick SMS (q)**, **Save**.
4. Type your mobile and press **Send test SMS**. You should receive “123456 is your KrishiConnect OTP…”.
5. Register with your own number (or put your number in your profile) and log in: the OTP arrives on your phone.

Notes:
* **Quick SMS (q)** needs no DLT registration but costs more per message. For a real launch, register a DLT sender id + template and switch the route to **dlt**.
* **Demo accounts** (…@krishi.in) have made-up numbers, so they never get a real SMS; their code stays on screen.
* If an SMS fails during login, the code is **emailed instead** and the user sees why. The OTP screen also has **“Send the code to my email instead”**.
* Errors from the SMS company are shown in plain words (e.g. “add credit to your Fast2SMS wallet”, “check the API key”).
* Settings in `.env` override the admin page. Keys are stored on your server and shown masked.
* When everything works, set `DEV_SHOW_OTP: "0"` in `docker-compose.yml` so codes are never shown on screen.

### 2. Government schemes & subsidies (farmers and sellers)
**Schemes & subsidies** page lists 13 schemes (checked 16 Nov 2026), each with benefits, who can apply, documents checklist, step-by-step instructions and the **official apply link** (gov.in / nic.in only):
PM-KISAN · PMFBY crop insurance · Kisan Credit Card · Per Drop More Crop (drip/sprinkler) · SMAM farm machinery · PM-KUSUM solar pumps · Agriculture Infrastructure Fund · PM Kisan Maan-Dhan pension · Soil Health Card · e-NAM · Karnataka: FRUITS ID, Krishi Bhagya, CM Raitha Vidya Nidhi.

* **Personal eligibility:** farmers enter land size, state and birth year (Profile or the Schemes page). Each scheme shows ✓ Eligible / ? Check / ✕ Not eligible with the reason, and the farmer's own rate (e.g. “55% subsidy for you (small/marginal farmer)”).
* **Apply directly:** “Open official portal” takes the farmer straight to the government application page; they come back and save the reference number to track it.
* **Get help applying:** the farmer requests a call-back; admins get a notification and handle it in **Admin → Scheme applications** (call, update status, add reference number, note). The farmer is notified at every step.
* **Stays current:** admin can **Check official links now** (the server opens every government link and flags broken or moved pages), hide outdated schemes, and **Add scheme** for new ones. Matching farmers are notified automatically.
* Dashboards show “Government schemes for you”; the admin dashboard shows SMS status and the help-desk queue.

KrishiConnect does not submit forms to government servers itself (there is no public API for that); applications are completed on the official portals, or with help from your team at a CSC / Raitha Samparka Kendra.

## What's new in v5
| Feature | Details |
|---|---|
| **OTP on register** | Sign-up sends **two codes**: one to the email, one by SMS to the mobile. The account is created only when both are entered, so every account has a verified email and mobile |
| **OTP on login** | Email *or* mobile number + password, then a 6-digit OTP (SMS if a mobile is on file, else email). **Login with OTP** button signs in without a password. Forgot password also uses an OTP |
| **Valid email only** | Strict format, blocks throw-away inboxes (mailinator, yopmail…) and example domains, catches typos (`gmial.com` → “Did you mean gmail.com?”), and checks the domain can actually receive mail (DNS MX lookup) |
| **Valid mobile only** | Indian 10-digit mobiles starting 6–9, accepts `+91`, `0` or spaces, rejects fakes like `9999999999`; one account per mobile number |
| OTP security | Codes stored only as hashes, expire in 5 minutes, 5 wrong tries max, 30 s resend cooldown, max 5 resends, rate limit per email/mobile |
| **Four separate dashboards** | **Farmer** (green): your price vs today's mandi + best market to sell, crop mix, harvests, price outlook, buyers, questions to answer. **Seller / co-op** (purple-orange): avg order value, fulfilment %, repeat customers, inventory value, margin vs mandi, top customers, nearby supply farmers. **Buyer** (blue-teal): today's mandi prices, what you paid vs mandi, spending, recommendations. **Admin** (indigo): dataset health, verified-account rates, OTP activity, plus all platform stats |
| **Present-day dataset + API key** | New **Mandi prices** page (all roles) with daily min / max / modal prices per market from AGMARKNET (data.gov.in), filters, market comparison, CSV download. Admin → **Dataset & API**: paste the data.gov.in API key, **Sync now**, auto-sync every 6 h, or **Import CSV**. Real prices also feed the 3-month forecasts |

### Turning on real OTP delivery
Copy `.env.example` to `.env`, fill in SMTP (email) and Fast2SMS or Twilio (SMS), then set `DEV_SHOW_OTP: "0"` in `docker-compose.yml` and rebuild.
Until then the app runs in **demo mode**: codes are printed in the server log and shown on the OTP screen with a “Fill in for me” button.

### Connecting the live mandi dataset
1. Sign up free at **data.gov.in**, open *My Account*, copy your **API key**.
2. Log in as admin → **Dataset & API** → paste the key → **Save** → **Sync now** (or put it in `.env` as `DATA_GOV_API_KEY`).
3. Default resource: `9ef84268-d588-465a-a308-a864a43d0070` (Current Daily Price of Various Commodities from Various Markets). State filter defaults to Karnataka.
4. No internet on the server? Download the CSV from data.gov.in / agmarknet.gov.in and use **Import CSV**.

Until real data is loaded the Mandi page shows a **sample snapshot** with a clear yellow “Sample” label. It is generated demo data, not market prices; it is removed automatically when the first real sync or import succeeds.

Demo logins still work: pick the role, press Login, then use the code shown (or “Fill in for me”). Passwords for new accounts need 8+ characters with letters and numbers.

## Run with Docker (recommended)
```
docker compose up --build
```
Open http://localhost:8000 (API docs at /docs). The database is created and seeded on first start with
53 products, 8 farmers, 4 buyers, a seller co-op, about 45 orders over 6 months, reviews, traceability steps, community posts and 24 months of price history.

Demo logins (password `demo1234`): farmer@krishi.in · buyer@krishi.in · seller@krishi.in · admin@krishi.in

**Upgrading from the earlier version?** Just rebuild. On start-up the app adds the new tables and columns to your existing database and keeps your data (`migrate()` in `backend/app/db.py`).

## Run without Docker
1. Create a database: `createdb krishiconnect` (user `krishi`, password `krishi`) or set `DATABASE_URL`.
2. `cd backend && python -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt`
3. `uvicorn app.main:app --reload` then open http://localhost:8000

Run the tests (they use a temporary SQLite file): `pip install pytest httpx && pytest -q`

## Feature map
| Requirement | Where it is |
|---|---|
| Registration, login, roles (farmer, buyer, seller, admin) | Register/login screen; role guards on every API route (`need(...)` in `common.py`); forgot/reset password; profile and password change |
| Add products with images, price, quantity, location | **My products → + Add product**: photo upload, price, quantity, unit, harvest date, organic flag, location (typed or GPS), description. Edit, hide or remove later |
| Search, filter, view products | **Marketplace**: server-side search (synonyms such as bhindi = okra, typo tolerance), category, price range, organic, distance, village, 6 sort options, pagination |
| Purchase requests and orders | Request from the product page or the request list (quantity, delivery date, note). Seller accepts, declines or marks delivered; buyer can cancel. Stock is reserved on accept and returned on cancel. Full status timeline per order |
| Ratings and feedback | Buyers can rate a product only after it is delivered (one review each). Product and seller ratings update automatically; seller profile page |
| Knowledge community | Topics, titles, search, sort (newest, popular, unanswered), likes, threaded replies, **best answer**, report and delete |
| Smart search and recommendations | Top-bar search across products, people and discussions. Recommended products and sellers for buyers, likely buyers for farmers/sellers, discussions that match your crops |
| Price trends and forecasting | **Prices**: 12/24-month history, 3-month forecast with confidence band, month and year change, volatility, best month to sell/buy, hold/sell advice, rising/falling lists, all-commodity table |
| Personalised dashboards | Separate layouts for **farmer/seller**, **buyer** and **admin** (see below) |
| Notifications and updates | Bell with unread count (refreshes every 30 s), full list, mark as read, admin announcements to all users or one role |
| QR traceability | Every listing has a QR (server-generated SVG). Scanning opens a public page with farm, harvest date and the sown → fertilised → harvested → packed → transported journey. Sellers add steps and print a label |
| Admin management | Users (search, change role, deactivate), listings (hide/remove), all orders, community moderation with a reports queue, price data entry, announcements |

### Dashboards
* **Farmer / Seller:** revenue, open pipeline, orders, active listings and stock, rating, views; revenue by month; orders by status; requests waiting (accept/decline in one click); low-stock alerts; best sellers; price outlook for your crops; buyers who may want your produce; recent reviews; community questions you could answer.
* **Buyer:** orders, in-progress, delivered, total spent, saved items; spending by month and category; deliveries waiting for a rating; recommended products; recent orders; price watch; top sellers near you; discussions you may like.
* **Admin:** users by role, listings, orders, trade value (GMV), open reports; trade value and sign-ups by month; users, orders and categories breakdown; top sellers; reports to review; newest users; latest orders.

## Brand and theme
Only green and white are used. The logo (`frontend/assets/brand/`) is recoloured to greens.

| Colour | Hex | Used for |
|---|---|---|
| Forest | `#0f3d24` | menu bar, sent-request buttons, headings |
| Deep green | `#14532d` | links, active tabs |
| Action green | `#15803d` | buttons, success states |
| Leaf | `#22a052` / `#4cc27a` | highlights, gradients |
| Mint | `#dcf5e5` | chips, soft backgrounds |
| White | `#ffffff` | cards, text on green |

The palette is set at the top of `frontend/css/v8.css`.

## Home screen after login
Every role lands on one photo-led dashboard (`frontend/js/dashboards.js`, `frontend/js/gallery.js`):
1. **Hero banner** with a farm photo, time-of-day greeting, today's date and quick actions, plus three live "glass" stats (revenue / orders / users depending on role)
2. **Market outlook ticker** (price movers; click to open the forecast)
3. **Your workspace**: one tile per module, each with a related farm photo and live badges (pending requests, unread updates, open reports...)
4. **Main column:** KPI cards (animated count-up), charts and role-specific panels
5. **Right rail:** tip of the day (rotating farm photo), getting-started checklist with progress bar, latest updates
6. "Life on the farm" photo strip (tap to enlarge)

Inner pages (Marketplace, Orders, My products, Community, Prices, Nearby, Saved) start with a matching photo header, and use a loading skeleton while data arrives.

## Photos in the interface
All ten supplied farm photos are used (files in `frontend/assets/farm/`, code in `frontend/js/gallery.js`):
| Where | Photos |
|---|---|
| Login page: auto-playing slideshow (pauses on hover, dots to jump, no motion if the device asks for reduced motion) | rice.jpg, onion.jpg, oxen.jpg, collage.jpg, plough.jpg |
| Login page: community avatar row | the five small photos |
| Dashboard hero (one per role) | Farmer: onion.jpg · Seller: oxen.jpg · Buyer: rice.jpg · Admin: collage.jpg |
| Workspace tiles, tip card, page headers and the "Life on the farm" strip on every dashboard, "Direct from the farm" strip on the Marketplace (tap a photo to enlarge and flip through) | cabbage-sunset, potato-pickers, paddy-transplant, oxen-plough, rice-planting |
| Empty states (no orders, no saved items, no listings) | the five small photos |
| Community "Ask a question" card and the public QR traceability page header | plough.jpg, onion.jpg |

The five small photos are only about 270-375 px wide, so they are shown at thumbnail size to stay sharp. Swap in larger versions with the same file names for crisper results. Make sure you have the right to use every photo before launch.

## Structure
```
backend/app/
  main.py            app start-up, router registration, static files
  models.py          PostgreSQL tables (users, products, orders, order_events, reviews, saved_products,
                     trace_events, notifications, posts, replies, post_likes, reports, price_points)
  db.py              engine + in-place migration     security.py   passwords, JWT, reset tokens
  common.py          auth dependencies, serialisers, notifications
  search.py          synonyms + typo-tolerant ranking   recommend.py  recommendations   forecast.py  price analytics
  seed.py            demo data (runs only on an empty database)
  routers/           auth · products · orders · community · prices · notifications · dashboard · admin
backend/tests/       API tests (pytest)
frontend/
  index.html · css/style.css
  js/core.js         router, auth, navigation, notifications, search, profile, public trace page
  js/dashboards.js   role dashboards       js/charts.js   SVG charts (no external libraries)
  js/gallery.js     slideshow, banners, photo strips, lightbox
  js/market.js · orders.js · prices.js · admin.js · i18n.js · i18n_extra.js · boot.js
```

## Troubleshooting
**First check:** open http://localhost:8000/api/health in the browser. A healthy backend answers `{"ok":true,"api_version":6,"db":true}`.
The login page also shows a yellow warning box when the backend is missing, too old, or cannot reach the database.

| What you see | Meaning | What to do |
|---|---|---|
| The page does not open, or "Cannot reach the backend" | Backend is not running | `docker compose up` (or start `uvicorn`, see below) |
| `/api/health` says `Not Found`, or has no `api_version` | An **older backend** is still running on port 8000 | Stop it (`docker compose down`; on Windows also check `netstat -ano \| findstr :8000` and stop any old `python`/`uvicorn`), then `docker compose up --build` from the new folder |
| `"db": false` or "Database is not reachable" | PostgreSQL is down or the password/URL is wrong | `docker compose logs db`; check `DATABASE_URL` in `docker-compose.yml` |
| "The server had a problem (HTTP 500)" | A bug or a database error | `docker compose logs web --tail 80` and look for the line `Unhandled error ref=...` followed by a traceback |
| Everything is broken after upgrading and you do not need the old data | Old database from an earlier version | `docker compose down -v` then `docker compose up --build` (this deletes the data and re-creates the demo data) |

Always **rebuild** after replacing the project files: `docker compose up --build`. Running only `docker compose up` re-uses the old image.

**Without Docker (Windows):** install Python 3.12 and PostgreSQL, create a database `krishiconnect` (user `krishi`, password `krishi`), then
```
cd backend
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000
```
If `pip install` was done for an older version, run it again: new versions need `segno`.

## Before going live
- Set a strong `JWT_SECRET` and database password in `docker-compose.yml`; delete the demo accounts; set `DEV_SHOW_OTP=0`.
- **Password reset:** the code is printed to the server log (and shown on screen in demo mode). Connect an email or SMS provider where `forgot()` in `routers/auth.py` prints it.
- Set `PUBLIC_URL` to your real address so printed QR labels point to it.
- Replace the seeded price history with real mandi data (Admin → Price data, or load into `price_points`). The forecast is a linear trend plus monthly seasonality; swap in ARIMA/Prophet in `forecast.py` when you have enough data.
- Set `DEV_SHOW_OTP=0` and configure SMTP + SMS so OTP codes are never shown on screen. Payments are not included: orders are purchase requests settled between buyer and seller.
- New screens are translated only for navigation and key labels. The rest falls back to English; have native speakers extend `i18n_extra.js`.
- Search ranks in Python, which is fine for thousands of listings. For much larger catalogues move it to PostgreSQL full-text or trigram search.
- Serve over HTTPS and move uploads to Cloudinary or S3.
