import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const da: Dictionary = {
  meta: {
    homeTitle: "DiveBubble: en dykkerlogbog uden unødige komplikationer",
    homeDescription:
      "DiveBubble er en enkel dykkerlogbog. Hent dyk fra din dykkercomputer og forbind dem med dine buddies.",
    faqTitle: "Ofte stillede spørgsmål",
    faqDescription: "Svar om DiveBubble: dykkercomputere, buddies, privatliv, brug uden internet og din konto.",
  },
  nav: {
    faq: "FAQ",
    privacy: "Privatliv",
    terms: "Vilkår",
    openMenu: "Åbn menu",
    closeMenu: "Luk menu",
    language: "Sprog",
  },
  banner: {
    text: "DiveBubble bliver en dykkerlogbog: Rejser og chats forsvinder.",
    link: "Derfor ændrer vi appen",
  },
  comingSoon: {
    label: "Kommer snart",
    title: "Den nye version af DiveBubble er til godkendelse i App Store og Google Play.",
    body: "Om få dage kan du hente den her.",
  },
  download: {
    scan: "Scan for at hente",
    title: "Hent appen",
    subtitle: "og hold din dykkerlogbog enkel.",
  },
  home: {
    badge: "Dykkerlogbog",
    title: "En dykkerlogbog uden unødige komplikationer.",
    lead: "Dato, sted, dybde, dykkertid og dine noter, ligesom i en logbog på papir. Alt andet hentes fra din dykkercomputer. Knyt dine dyk sammen med dine buddies' dyk via QR-kode.",
    card: {
      date: "Lør 14. dec · Dyk 128",
      stats: [
        ["18,4 m", "Maks. dybde"],
        ["47 min", "Tid"],
        ["12 °C", "Vand"],
      ],
      divedWith: "Dykket med",
      and: "og",
      buddies: ["Alex", "Maria"],
    },
    features: [
      {
        title: "Indlæs dine dyk",
        body: "Fra Shearwater via Bluetooth, eller importér fra Garmin, Shearwater Cloud, UDDF og andre logbøger.",
      },
      {
        title: "Se hvert dyk i detaljer",
        body: "Træk fingeren hen over dybdeprofilen. Se også temperatur, resterende tid uden dekompression (NDL) og dekompressionsstop, hvis din dykkercomputer registrerer dem.",
      },
      {
        title: "Dykkede I sammen?",
        body: "Din buddy scanner dykkets QR-kode, og dykket vises i buddyens logbog. Det kræver ikke internet.",
      },
      {
        title: "Del dit dyk",
        body: "Et billede med dine dykdata oven på dit foto eller dybdeprofilen, klar til enhver chat eller story.",
      },
    ],
  },
  faq: {
    badge: "Hjælp",
    title: "Spørgsmål og svar.",
    intro: "Alt, hvad du vil vide om DiveBubble. Har du stadig spørgsmål? Skriv til os på",
    items: [
      {
        q: "Hvad er DiveBubble?",
        a: "DiveBubble er en enkel dykkerlog til din telefon. Hent dyk fra din dykkercomputer eller skriv dem ind i hånden, se dybdeprofilen for hvert dyk, og forbind dyk med dine buddies via QR.",
      },
      {
        q: "Er DiveBubble gratis?",
        a: "Ja, DiveBubble er gratis. Der er ingen betalingsfunktioner, og vi behandler ingen betalinger i appen.",
      },
      {
        q: "Hvilke dykkercomputere virker med DiveBubble?",
        a: "Shearwater-computere (Peregrine, Perdix, Teric, Petrel og andre) forbindes via Bluetooth: vælg de dyk, du vil have, fra computerens liste, og kun de bliver læst. Andre mærker kommer senere. Indtil da kan du importere dine dyk fra en fil: Garmin Connect (FIT eller den eksporterede ZIP), Shearwater Cloud, UDDF, CSV, Diving Log og DiveLog. Fortæl os på hente-skærmen i appen, hvilken computer du har, så ved vi, hvilken vi skal tilføje næste gang.",
      },
      {
        q: "Kan jeg logge et dyk uden dykkercomputer?",
        a: "Ja. Skriv dato, sted, dybde, tid og dine noter, som i en logbog af papir. Hvis du senere henter det samme dyk fra en computer, tilføjer DiveBubble grafen til din registrering i stedet for at lave en kopi.",
      },
      {
        q: "Hvordan tilføjer jeg et dyk til min buddys log?",
        a: "Åbn dykket og vis dets QR. Din buddy scanner den, og dykket dukker op i buddyens log. Det virker uden internet. Hvis din buddy allerede har logget det samme dyk, bliver de to forbundet i stedet for kopieret, og hver dykker beholder sin egen profil og sine noter. Ingen app endnu? QR-koden åbner dykket i en browser.",
      },
      {
        q: "Kan nogen tilføje dyk eller buddies til min log uden at spørge?",
        a: "Nej. Når et dyk forbindes, sendes en buddy-anmodning, og et dyk, som nogen tagger dig på, kommer som et forslag, du tager imod eller afviser. Intet havner i din log, og ingen bliver din buddy, før du siger ja.",
      },
      {
        q: "Hvem kan se min profil og mine dyk?",
        a: "Det vælger du under Profil → Hvem ser hvad. Din profil kan være synlig kun for dine buddies eller for alle med linket (praktisk, når du skal vise den på et dykkercenter). Din log kan være kun din eller åben for dine buddies. Dine noter er altid kun dine.",
      },
      {
        q: "Skal jeg have en konto?",
        a: "Nej. Du kan føre en log uden konto, og dine dyk bliver på din telefon. Log ind for at sikkerhedskopiere dem og bruge dem på en anden telefon, forbinde dyk med buddies via QR, dele din profil og importere filer. Dyk, du har logget før login, flyttes til din konto.",
      },
      {
        q: "Virker det uden internet?",
        a: "Ja. Log og hent dyk hvor som helst, og DiveBubble synkroniserer, når du er online igen. Det virker også uden internet at forbinde et dyk via QR.",
      },
      {
        id: "trips",
        q: "Hvad er der sket med ture og chats?",
        a: `DiveBubble startede som en app til at planlægge dykkerture sammen, med en chat til hver tur. Gennem samtaler med dykkere så vi, at få har brug for en app til at planlægge en tur, men alle dykkere fører log, og de fleste logapps er blevet for komplicerede. Så vi byggede DiveBubble om til en dykkerlogbog uden unødige komplikationer. Siden version 2.0 er ture, deres chats og delte udgifter væk fra appen. Din konto forbliver, som den er. Data fra dine gamle ture gemmes og slettes sammen med din konto, eller tidligere, hvis du beder os om det på ${SUPPORT_EMAIL}.`,
      },
      {
        q: "Hvor gemmes mine data, og overholder det GDPR?",
        a: "Ja. Vi er en dansk virksomhed, og DiveBubble er bygget og drives i overensstemmelse med GDPR. Dine data gemmes på administreret cloud-infrastruktur med kryptering under overførsel, og vi sælger dem aldrig eller bruger dem til reklame. Se vores privatlivspolitik (på engelsk) for alle detaljer, herunder dine rettigheder.",
      },
      {
        id: "delete-account",
        q: "Hvordan sletter jeg min konto eller udøver mine rettigheder?",
        a: `Du kan slette din DiveBubble-konto direkte i appen: gå til Profil → Indstillinger → Slet konto. Du kan også bede om sletning ved at skrive til ${SUPPORT_EMAIL}. Når din konto slettes, fjernes din profil, din log, din buddy-liste, dine certifikater, dit udstyr og dine sessioner permanent. Dyk, som dine buddies har gemt i deres egne logs, forbliver deres, og fælles historik, som andre stadig kan se, anonymiseres i stedet for at blive slettet, så de ser "Slettet bruger" i stedet for dit navn. Restkopier kan midlertidigt blive liggende i sikkerhedskopier, indtil de overskrives. For alt andet, fx indsigt, berigtigelse eller andre spørgsmål om privatliv, skriv til ${SUPPORT_EMAIL}, så svarer vi inden for en måned.`,
      },
      {
        q: "Hvordan kontakter jeg support?",
        a: `Skriv til os på ${SUPPORT_EMAIL}, så vender vi tilbage.`,
      },
    ],
  },
};

export default da;
