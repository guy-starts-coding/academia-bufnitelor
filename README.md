# Academia Bufnițelor 2.0 – kit de pornire

## Ce conține
- `index.html` – jocul web, profil de părinte, editor, progres pe noțiuni, personaje și coadă de sincronizare offline.
- `config.js` – configurația publică Supabase (de completat).
- `supabase_schema.sql` – tabele și politici Row Level Security.
- `manifest.webmanifest` și `sw.js` – instalare PWA și cache pentru shell-ul aplicației.

## 1. Creează proiectul Supabase
1. Creează un proiect nou în Supabase.
2. Deschide SQL Editor și rulează integral `supabase_schema.sql`.
3. Din Project Settings → API copiază Project URL și cheia publică `anon`/publishable.
4. Completează valorile în `config.js`. Nu pune niciodată cheia `service_role` sau o cheie secretă în aplicația web.
5. În Authentication → Providers → Email, activează autentificarea cu e-mail/parolă. Pentru test, confirmarea e-mailului poate fi lăsată activă; în acest caz confirmă e-mailul înainte de prima autentificare.

## 2. Publică aplicația
Încarcă fișierele din acest director în rădăcina unui repository GitHub și activează Settings → Pages → Deploy from a branch → `main` / root. Pentru un repository cu nume, URL-ul va fi de forma `https://UTILIZATOR.github.io/REPOSITORY/`.

## 3. Testează
- Deschide linkul pe telefon și autentifică-te cu contul de părinte.
- Creează profilul copilului și salvează pseudonimul.
- Rezolvă câteva exerciții cât ești online; verifică mesajul de sincronizare.
- Deschide același link pe tabletă și autentifică-te cu același cont.
- Pentru test offline, după prima încărcare, pune dispozitivul în mod avion, rezolvă câteva exerciții, apoi reconectează-l și apasă „Sincronizează acum”.

## Note importante despre această versiune
- Exercițiile implicite sunt încorporate în aplicație și se pot edita local. Salvarea în cloud a editorului necesită autentificare.
- Jurnalul de activități este append-only și folosește `event_id` ca identificator unic, astfel încât retransmiterea unui eveniment să nu creeze dubluri.
- Starea curentă a prototipului folosește IndexedDB pentru coada offline și localStorage pentru copia locală a progresului și a exercițiilor.
- Acesta este un kit funcțional de dezvoltare, nu o lansare auditată de securitate. Înainte de folosire pe scară largă, recomand testarea regulilor RLS, a recuperării parolei, a conflictelor de editare a exercițiilor și a comportamentului la logout pe dispozitive partajate.
- În prezent, autentificarea nu este păstrată offline pentru un dispozitiv care nu a mai fost autentificat. Pentru sincronizare pe alt dispozitiv este necesară autentificarea online cel puțin o dată.
- Nu introduce date personale ale copilului în pseudonim sau în conținutul exercițiilor.
