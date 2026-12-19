import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const sv: Dictionary = {
  meta: {
    homeTitle: "DiveBubble: en dykloggbok utan krångel",
    homeDescription:
      "DiveBubble är en enkel dykloggbok. Hämta dyk från din dykdator och länka dem med dina buddies.",
    faqTitle: "Vanliga frågor",
    faqDescription: "Svar om DiveBubble: dykdatorer, buddies, integritet, användning utan internet och ditt konto.",
  },
  nav: {
    faq: "FAQ",
    privacy: "Integritet",
    terms: "Villkor",
    openMenu: "Öppna menyn",
    closeMenu: "Stäng menyn",
    language: "Språk",
  },
  banner: {
    text: "DiveBubble blir en dykloggbok: resor och chattar försvinner.",
    link: "Därför gör vi förändringen",
  },
  comingSoon: {
    label: "Kommer snart",
    title: "Den nya versionen av DiveBubble granskas just nu i App Store och Google Play.",
    body: "Om några dagar kan du ladda ner den här.",
  },
  download: {
    scan: "Skanna för att ladda ner",
    title: "Hämta appen",
    subtitle: "och håll din dykloggbok enkel.",
  },
  home: {
    badge: "Dykloggbok",
    title: "En dykloggbok utan krångel.",
    lead: "Datum, plats, djup, dyktid och dina anteckningar, precis som i en loggbok på papper. Allt annat hämtas från din dykdator. Koppla ihop dina dyk med dina parkamraters via QR-kod.",
    card: {
      date: "Lör 14 dec · Dyk 128",
      stats: [
        ["18,4 m", "Max djup"],
        ["47 min", "Tid"],
        ["12 °C", "Vatten"],
      ],
      divedWith: "Dök med",
      and: "och",
      buddies: ["Alex", "Maria"],
    },
    features: [
      {
        title: "Läs in dina dyk",
        body: "Från Shearwater via Bluetooth, eller importera från Garmin, Shearwater Cloud, UDDF och andra loggböcker.",
      },
      {
        title: "Se varje dyk i detalj",
        body: "Dra fingret längs djupprofilen. Se även temperatur, återstående tid utan dekompression (NDL) och dekompressionsstopp om din dykdator registrerar dem.",
      },
      {
        title: "Dök ni tillsammans?",
        body: "Din parkamrat skannar dykets QR-kod, så hamnar dyket i parkamratens loggbok. Inget internet behövs.",
      },
      {
        title: "Dela ditt dyk",
        body: "En bild med dina dykdata ovanpå ditt foto eller djupdiagrammet, redo för valfri chatt eller story.",
      },
    ],
  },
  faq: {
    badge: "Hjälp",
    title: "Frågor och svar.",
    intro: "Allt du kan vilja veta om DiveBubble. Fortfarande osäker? Skriv till oss på",
    items: [
      {
        q: "Vad är DiveBubble?",
        a: "DiveBubble är en enkel dykloggbok för din telefon. Hämta dyk från din dykdator eller skriv in dem för hand, se djupprofilen för varje dyk och länka dyk med dina buddies via QR.",
      },
      {
        q: "Är DiveBubble gratis?",
        a: "Ja, DiveBubble är gratis. Det finns inga betalfunktioner, och vi hanterar inga betalningar i appen.",
      },
      {
        q: "Vilka dykdatorer fungerar med DiveBubble?",
        a: "Shearwater-datorer (Peregrine, Perdix, Teric, Petrel och andra) ansluts via Bluetooth: välj de dyk du vill ha i datorns lista, så läses bara de. Fler märken kommer. Till dess kan du importera dina dyk från en fil: Garmin Connect (FIT eller den exporterade ZIP-filen), Shearwater Cloud, UDDF, CSV, Diving Log och DiveLog. Berätta vilken dator du har på hämtningsskärmen i appen, så vet vi vilken vi ska lägga till härnäst.",
      },
      {
        q: "Kan jag logga ett dyk utan dykdator?",
        a: "Ja. Skriv in datum, plats, djup, tid och dina anteckningar, som i en loggbok av papper. Om du senare hämtar samma dyk från en dator lägger DiveBubble till grafen i din post i stället för att skapa en kopia.",
      },
      {
        q: "Hur lägger jag till ett dyk i min buddys loggbok?",
        a: "Öppna dyket och visa dess QR. Din buddy skannar den, och dyket dyker upp i buddyns loggbok. Det fungerar utan internet. Om din buddy redan har loggat samma dyk länkas de två i stället för att kopieras, och var och en behåller sin egen profil och sina anteckningar. Ingen app ännu? QR-koden öppnar dyket i en webbläsare.",
      },
      {
        q: "Kan någon lägga till dyk eller buddies i min loggbok utan att fråga?",
        a: "Nej. Att länka ett dyk skickar en buddyförfrågan, och ett dyk som någon taggar dig i kommer som ett förslag som du tar emot eller avböjer. Inget hamnar i din loggbok, och ingen blir din buddy, förrän du säger ja.",
      },
      {
        q: "Vem kan se min profil och mina dyk?",
        a: "Det väljer du under Profil → Vem ser vad. Din profil kan vara synlig bara för dina buddies eller för alla med länken (praktiskt när du ska visa den på ett dykcenter). Din loggbok kan vara bara din eller öppen för dina buddies. Dina anteckningar är alltid bara dina.",
      },
      {
        q: "Behöver jag ett konto?",
        a: "Nej. Du kan föra loggbok utan konto, och dina dyk stannar på din telefon. Logga in för att säkerhetskopiera dem och använda dem på en annan telefon, länka dyk med buddies via QR, dela din profil och importera filer. Dyk som du loggade innan du loggade in flyttas till ditt konto.",
      },
      {
        q: "Fungerar det offline?",
        a: "Ja. Logga och hämta dyk var som helst, så synkar DiveBubble när du är online igen. Att länka ett dyk via QR fungerar också utan internet.",
      },
      {
        id: "trips",
        q: "Vad hände med resor och chattar?",
        a: `DiveBubble började som en app för att planera dykresor tillsammans, med en chatt för varje resa. I samtal med dykare såg vi att få behöver en app för att planera en resa, men alla dykare för loggbok, och de flesta loggboksappar har blivit för krångliga. Så vi byggde om DiveBubble till en dykloggbok utan krångel. Sedan version 2.0 finns resor, deras chattar och delade utgifter inte längre i appen. Ditt konto är som förut. Data från dina gamla resor sparas och raderas tillsammans med ditt konto, eller tidigare om du ber oss på ${SUPPORT_EMAIL}.`,
      },
      {
        q: "Var lagras mina data, och följer det GDPR?",
        a: "Ja. Vi är ett danskt företag, och DiveBubble är byggt och drivs i enlighet med GDPR. Dina data lagras på hanterad molninfrastruktur med kryptering under överföring, och vi säljer dem aldrig eller använder dem för reklam. Se vår integritetspolicy (på engelska) för alla detaljer, inklusive dina rättigheter.",
      },
      {
        id: "delete-account",
        q: "Hur raderar jag mitt konto eller använder mina rättigheter?",
        a: `Du kan radera ditt DiveBubble-konto direkt i appen: gå till Profil → Inställningar → Ta bort konto. Du kan också begära radering genom att mejla ${SUPPORT_EMAIL}. När ditt konto raderas tas din profil, din loggbok, din buddylista, dina certifikat, din utrustning och dina sessioner bort permanent. Dyk som dina buddies har sparat i sina egna loggböcker förblir deras, och delad historik som andra fortfarande kan se anonymiseras i stället för att raderas, så de ser "Raderad användare" i stället för ditt namn. Restkopior kan tillfälligt finnas kvar i säkerhetskopior tills de skrivs över. För allt annat, till exempel tillgång, rättelse eller andra integritetsfrågor, mejla ${SUPPORT_EMAIL} så svarar vi inom en månad.`,
      },
      {
        q: "Hur kontaktar jag support?",
        a: `Mejla oss på ${SUPPORT_EMAIL}, så återkommer vi.`,
      },
    ],
  },
};

export default sv;
