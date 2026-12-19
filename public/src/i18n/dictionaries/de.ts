import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const de: Dictionary = {
  meta: {
    homeTitle: "DiveBubble: ein Tauchlogbuch ohne unnötige Komplexität",
    homeDescription:
      "DiveBubble ist ein einfaches Tauchlogbuch. Lade Tauchgänge von deinem Tauchcomputer und verknüpfe sie mit deinen Buddys.",
    faqTitle: "Häufige Fragen",
    faqDescription: "Antworten zu DiveBubble: Tauchcomputer, Buddys, Privatsphäre, Offline-Nutzung und dein Konto.",
  },
  nav: {
    faq: "FAQ",
    privacy: "Datenschutz",
    terms: "AGB",
    openMenu: "Menü öffnen",
    closeMenu: "Menü schließen",
    language: "Sprache",
  },
  banner: {
    text: "DiveBubble wird zum Tauchlogbuch: Reisen und Chats entfallen.",
    link: "Warum wir das ändern",
  },
  comingSoon: {
    label: "Bald verfügbar",
    title: "Die neue Version von DiveBubble wird gerade im App Store und bei Google Play geprüft.",
    body: "In wenigen Tagen kannst du sie hier herunterladen.",
  },
  download: {
    scan: "Zum Download scannen",
    title: "Hol dir die App",
    subtitle: "und führe dein Logbuch ganz einfach.",
  },
  home: {
    badge: "Tauchlogbuch",
    title: "Ein Tauchlogbuch ohne unnötige Komplexität.",
    lead: "Datum, Ort, Tiefe, Tauchzeit und deine Notizen, wie in einem Logbuch auf Papier. Alles Weitere kommt von deinem Tauchcomputer. Verknüpfe deine Tauchgänge per QR-Code mit denen deiner Buddys.",
    card: {
      date: "Sa, 14. Dez · Tauchgang 128",
      stats: [
        ["18,4 m", "Max. Tiefe"],
        ["47 min", "Zeit"],
        ["12 °C", "Wasser"],
      ],
      divedWith: "Getaucht mit",
      and: "und",
      buddies: ["Alex", "Maria"],
    },
    features: [
      {
        title: "Lade deine Tauchgänge",
        body: "Von Shearwater per Bluetooth oder per Import aus Garmin, Shearwater Cloud, UDDF und anderen Logbüchern.",
      },
      {
        title: "Jeder Tauchgang im Detail",
        body: "Fahre mit dem Finger über das Tiefenprofil. Sieh dir auch Temperatur, Nullzeit (NDL) und Dekompressionsstopps an, sofern dein Tauchcomputer sie aufzeichnet.",
      },
      {
        title: "Gemeinsam getaucht",
        body: "Dein Buddy scannt den QR-Code des Tauchgangs, und schon erscheint er in seinem Logbuch. Ganz ohne Internet.",
      },
      {
        title: "Teile deinen Tauchgang",
        body: "Eine Grafik mit deinen Tauchgangsdaten auf deinem Foto oder dem Tiefenprofil, bereit für jeden Chat und jede Story.",
      },
    ],
  },
  faq: {
    badge: "Hilfe",
    title: "Fragen und Antworten.",
    intro: "Alles, was du über DiveBubble wissen möchtest. Noch Fragen? Schreib uns an",
    items: [
      {
        q: "Was ist DiveBubble?",
        a: "DiveBubble ist ein einfaches Tauchlogbuch für dein Handy. Lade Tauchgänge von deinem Tauchcomputer oder trage sie von Hand ein, sieh dir das Tiefenprofil jedes Tauchgangs an und verknüpfe Tauchgänge per QR-Code mit deinen Buddys.",
      },
      {
        q: "Ist DiveBubble kostenlos?",
        a: "Ja, DiveBubble ist kostenlos. Es gibt keine kostenpflichtigen Funktionen, und wir wickeln in der App keine Zahlungen ab.",
      },
      {
        q: "Welche Tauchcomputer funktionieren mit DiveBubble?",
        a: "Shearwater-Computer (Peregrine, Perdix, Teric, Petrel und andere) verbinden sich per Bluetooth: Wähle die gewünschten Tauchgänge aus der Liste des Computers, und nur diese werden ausgelesen. Weitere Marken folgen. Bis dahin importierst du deine Tauchgänge aus einer Datei: Garmin Connect (FIT oder das exportierte ZIP), Shearwater Cloud, UDDF, CSV, Diving Log und DiveLog. Sag uns auf dem Ladebildschirm in der App, welchen Computer du hast, dann wissen wir, welchen wir als Nächstes hinzufügen.",
      },
      {
        q: "Kann ich einen Tauchgang ohne Tauchcomputer eintragen?",
        a: "Ja. Trage Datum, Ort, Tiefe, Zeit und deine Notizen ein, wie in einem Logbuch aus Papier. Lädst du denselben Tauchgang später von einem Computer, ergänzt DiveBubble deinen Eintrag um das Profil, statt eine Kopie anzulegen.",
      },
      {
        q: "Wie füge ich einen Tauchgang zum Logbuch meines Buddys hinzu?",
        a: "Öffne den Tauchgang und zeig seinen QR-Code. Dein Buddy scannt ihn, und der Tauchgang erscheint in seinem Logbuch. Das funktioniert ohne Internet. Hat dein Buddy denselben Tauchgang schon eingetragen, werden die beiden verknüpft statt kopiert, und jeder behält sein eigenes Profil und seine Notizen. Noch keine App? Der QR-Code öffnet den Tauchgang im Browser.",
      },
      {
        q: "Kann jemand ungefragt Tauchgänge oder Buddys zu meinem Logbuch hinzufügen?",
        a: "Nein. Wer einen Tauchgang verknüpft, schickt eine Buddy-Anfrage, und ein Tauchgang, bei dem dich jemand markiert, kommt als Vorschlag, den du annimmst oder ablehnst. Nichts landet in deinem Logbuch, und niemand wird dein Buddy, bevor du zustimmst.",
      },
      {
        q: "Wer kann mein Profil und meine Tauchgänge sehen?",
        a: "Das legst du unter Profil → Wer was sieht fest. Dein Profil kann nur für deine Buddys sichtbar sein oder für alle mit dem Link (praktisch, um es in einer Tauchbasis zu zeigen). Dein Logbuch kann nur dir gehören oder für deine Buddys offen sein. Deine Notizen siehst immer nur du.",
      },
      {
        q: "Brauche ich ein Konto?",
        a: "Nein. Du kannst dein Logbuch auch ohne Konto führen, dann bleiben deine Tauchgänge auf deinem Handy. Melde dich an, um sie zu sichern und auf einem anderen Handy zu nutzen, Tauchgänge per QR-Code mit Buddys zu verknüpfen, dein Profil zu teilen und Dateien zu importieren. Tauchgänge, die du vor der Anmeldung eingetragen hast, wandern in dein Konto.",
      },
      {
        q: "Funktioniert die App offline?",
        a: "Ja. Trage Tauchgänge überall ein und lade sie, und DiveBubble synchronisiert, sobald du wieder online bist. Auch das Verknüpfen per QR-Code funktioniert ohne Internet.",
      },
      {
        id: "trips",
        q: "Was ist mit Tauchreisen und Chats passiert?",
        a: `DiveBubble ist als App entstanden, um Tauchreisen gemeinsam zu planen, mit einem Chat für jede Reise. In Gesprächen mit Tauchern haben wir gemerkt, dass nur wenige eine App zum Planen einer Reise brauchen, aber jeder ein Logbuch führt, und die meisten Logbuch-Apps sind zu kompliziert geworden. Deshalb haben wir DiveBubble als Tauchlogbuch ohne unnötige Komplexität neu gebaut. Seit Version 2.0 sind Tauchreisen, ihre Chats und geteilte Ausgaben aus der App verschwunden. Dein Konto bleibt, wie es ist. Daten deiner alten Reisen werden aufbewahrt und zusammen mit deinem Konto gelöscht, oder früher, wenn du uns unter ${SUPPORT_EMAIL} darum bittest.`,
      },
      {
        q: "Wo werden meine Daten gespeichert, und ist das DSGVO-konform?",
        a: "Ja. Wir sind ein dänisches Unternehmen, und DiveBubble wird DSGVO-konform entwickelt und betrieben. Deine Daten liegen auf einer verwalteten Cloud-Infrastruktur, bei der Übertragung verschlüsselt, und wir verkaufen sie nie und nutzen sie nicht für Werbung. Alle Details, auch zu deinen Rechten, findest du in unserer Datenschutzerklärung (auf Englisch).",
      },
      {
        id: "delete-account",
        q: "Wie lösche ich mein Konto oder nutze meine Datenschutzrechte?",
        a: `Du kannst dein DiveBubble-Konto direkt in der App löschen: Profil → Einstellungen → Konto löschen. Du kannst die Löschung auch per E-Mail an ${SUPPORT_EMAIL} beantragen. Wird dein Konto gelöscht, werden dein Profil, dein Logbuch, deine Buddy-Liste, Brevets, Ausrüstung und Sitzungen dauerhaft entfernt. Tauchgänge, die deine Buddys in ihren eigenen Logbüchern gespeichert haben, bleiben ihre, und gemeinsamer Verlauf, den andere noch sehen, wird anonymisiert statt gelöscht: Sie sehen dann "Gelöschter Nutzer" statt deines Namens. Restkopien können vorübergehend in Backups bleiben, bis diese überschrieben werden. Für alles andere, etwa Auskunft, Berichtigung oder andere Datenschutzfragen, schreib an ${SUPPORT_EMAIL}, wir antworten innerhalb eines Monats.`,
      },
      {
        q: "Wie erreiche ich den Support?",
        a: `Schreib uns an ${SUPPORT_EMAIL}, und wir melden uns.`,
      },
    ],
  },
};

export default de;
