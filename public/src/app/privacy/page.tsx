import { BubbleBackground } from "@/components/BubbleBackground";
import { Header } from "@/components/Header";
import { Footer } from "@/components/Footer";
import { LegalSection } from "@/components/LegalSection";
import { COMPANY, PRIVACY_EFFECTIVE_DATE, SUPPORT_EMAIL } from "@/lib/constants";

export default function PrivacyPage() {
  return (
    <>
      <BubbleBackground />
      <Header />
      <main className="relative flex-1">
        <section className="mx-auto max-w-4xl px-6 pt-16 pb-24">
          <span className="rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-white/70">
            Legal
          </span>
          <h1 className="mt-6 font-serif text-5xl font-semibold">Privacy Policy</h1>
          <p className="mt-4 text-white/60">Effective date: {PRIVACY_EFFECTIVE_DATE}</p>

          <div className="mt-10 space-y-8 rounded-2xl bg-white p-8 text-brand-blue sm:p-10">
            <LegalSection
              title="1. Who we are"
              paragraphs={[
                { text: "DiveBubble (“DiveBubble”, “we”, “us”) is operated by:" },
                {
                  items: [
                    `Legal name: ${COMPANY.legalName}, ${COMPANY.legalForm}`,
                    `CVR: ${COMPANY.cvr}`,
                    `Address: ${COMPANY.address}`,
                    `Email: ${SUPPORT_EMAIL}`,
                    `Website: ${COMPANY.website}`,
                  ],
                },
                {
                  text: `${COMPANY.legalName} is the data controller for the personal data described in this Privacy Policy under the EU General Data Protection Regulation (“GDPR”).`,
                },
                {
                  text: "DiveBubble is a dive log app. You can record dives by hand, load them from a dive computer or import them from files, link dives with your buddies and share your diver profile. This policy applies to the DiveBubble mobile app and to the pages on divebubble.io, including the pages that show a shared dive or profile.",
                },
              ]}
            />

            <LegalSection
              title="2. Using DiveBubble without an account"
              paragraphs={[
                {
                  text: "You can keep a dive log without creating an account. In that case your dives are stored only on your phone and are not sent to us. Features that need our servers (linking dives with buddies, sharing your profile, importing files and syncing between devices) ask you to sign in first.",
                },
                {
                  text: "If you sign in later, the dives on your phone are moved into your account. If you delete the app or change phones without signing in, those dives cannot be recovered.",
                },
              ]}
            />

            <LegalSection
              title="3. Data we collect"
              paragraphs={[
                { text: "Account data" },
                {
                  text: "When you sign in with Google, Apple or an email code, we receive an authentication identifier, your name, your email address and its verification status, and your profile photo where the provider supplies one. We also keep the sign-in sessions needed to keep you signed in and protect your account.",
                },
                { text: "Profile data" },
                { text: "You may add to your profile:" },
                {
                  items: [
                    "a profile photo and a bio",
                    "your city and languages",
                    "your certification level, specialty certifications and certification card details",
                    "your number of dives",
                    "the name shown on links and web pages you share (a nickname works too)",
                  ],
                },
                { text: "Dive log" },
                { text: "For each dive you log, we may store:" },
                {
                  items: [
                    "date, time and time zone, duration, depth and water temperature",
                    "the country and dive site, and the site's coordinates if an imported file contains them",
                    "the depth profile and other values your dive computer records, such as ascent rate, no-decompression limit and deco stops",
                    "the gases you used",
                    "the dive computer's model and its own identifier for the dive, so the same dive is not stored twice",
                    "a photo, your buddies' names and your notes",
                    "the original data your dive computer gave for each dive, and the files you import",
                  ],
                },
                { text: "Dive computers and imported files" },
                {
                  text: "Dives loaded over Bluetooth are read on your phone and saved to your log. Files you import (for example from Garmin Connect, Shearwater Cloud or UDDF) are sent to our servers to be read and saved to your log. We also keep a private copy of the original data: what your dive computer gave for each dive, and each file you import. This lets us read your dives again when DiveBubble learns to show more of their data, without asking you to load them again. These copies are never shown to other people, and we do not send them to the computer's manufacturer.",
                },
                {
                  text: "If you tell us which dive computer you have, we store the model name, linked to your account if you are signed in, to decide which computers to support next.",
                },
                { text: "Buddies and shared dives" },
                {
                  text: "When you link a dive with a buddy by QR code, the dive's details (but not your notes) are added to your buddy's log, and you both become buddies after the other person confirms. When you suggest a dive to someone from your buddy list, they can accept or decline it. We store your buddy list, buddy requests and these suggestions.",
                },
                { text: "Location" },
                {
                  text: "If you allow it, DiveBubble uses your phone's location once to fill in your city on your profile. We store only the city, not the precise location, and DiveBubble never accesses your location in the background. On older Android versions, the system asks for location permission to search for Bluetooth devices; DiveBubble uses it only to find your dive computer.",
                },
                { text: "Notifications" },
                {
                  text: "If you allow notifications, we store a push token for your device to tell you about buddy requests and dives your buddies link with you.",
                },
                { text: "Technical data" },
                {
                  text: "We process limited technical information needed to operate and secure DiveBubble, such as sign-in sessions and application and server error logs. Our infrastructure providers may process IP addresses, request times and related network information when delivering and protecting the service.",
                },
              ]}
            />

            <LegalSection
              title="4. Why we use your data"
              paragraphs={[
                { text: "Performance of our contract (GDPR Article 6(1)(b))" },
                {
                  items: [
                    "create and maintain your account",
                    "store and sync your dive log",
                    "read and import dives from your dive computer and files",
                    "link dives with your buddies and manage your buddy list",
                    "show your profile and shared dives to the people you choose",
                    "send notifications you have allowed",
                  ],
                },
                { text: "Legitimate interests (GDPR Article 6(1)(f))" },
                {
                  items: [
                    "secure and maintain DiveBubble and diagnose technical problems",
                    "prevent misuse and enforce our Terms",
                    "decide which dive computers to support next",
                    "suggest dive sites that other divers have already logged, as described in section 5",
                    "respond to complaints and legal claims",
                  ],
                },
                {
                  text: "Our legitimate interests are operating a reliable, useful service and protecting DiveBubble and its users.",
                },
                { text: "Consent (GDPR Article 6(1)(a))" },
                {
                  text: "We use your phone's location to fill in your city only with your permission. You can withdraw it in your phone's settings at any time and type your city instead. Camera, photo and Bluetooth access are also asked for by your phone and can be turned off in its settings.",
                },
                { text: "Legal obligations (GDPR Article 6(1)(c))" },
                {
                  text: "We may process or retain information where required by applicable law or a binding request from a competent authority.",
                },
              ]}
            />

            <LegalSection
              title="5. Who can see your information"
              paragraphs={[
                { text: "You choose who sees your profile and your log in Profile → Who sees what:" },
                {
                  items: [
                    "Your profile can be visible to your buddies only, or to anyone with the link. With a link, the web page shows your profile and dive statistics; otherwise it shows only the name you chose for links.",
                    "Your log can be private, or open to your buddies. Even when it is private, a buddy sees the dives you did together.",
                    "Your notes are only ever visible to you.",
                  ],
                },
                {
                  text: "A dive's QR code and link open a web page with that dive's details, without your notes. Anyone you show the QR code or send the link to can open it. Buddy names stay off a shared dive picture unless you turn them on.",
                },
                {
                  text: "When you type a dive site, DiveBubble suggests sites already logged in that country. A site is suggested only after at least two different divers have logged it, and the suggestion shows the site's name, not who logged it.",
                },
                {
                  text: "Service providers that help us run DiveBubble also process data on our behalf, as described in section 6.",
                },
              ]}
            />

            <LegalSection
              title="6. Service providers"
              paragraphs={[
                { text: "We use a small number of providers to run DiveBubble:" },
                {
                  items: [
                    "DigitalOcean: hosting, database, and storage of photos and original dive data in the EU",
                    "Cloudflare: DNS, network delivery and security",
                    "Vercel: hosting for divebubble.io, including shared dive and profile pages",
                    "Google: Google Sign-In, Firebase Cloud Messaging (push notifications) and Google Fonts (the app downloads its fonts from Google's servers)",
                    "Apple: Sign in with Apple and Apple push notifications",
                    "Resend: delivery of sign-in codes and account emails",
                  ],
                },
                {
                  text: "Live updates in the app run on our own servers. These providers process information only as needed to provide their services and under their data processing terms.",
                },
                { text: "We do not sell personal data and do not share it for advertising." },
              ]}
            />

            <LegalSection
              title="7. International transfers"
              paragraphs={[
                { text: "We host DiveBubble data in the European Union." },
                {
                  text: "Some providers, including Google, Apple, Vercel, Cloudflare and Resend, may process limited information outside the European Economic Area. Where required, such transfers are protected by an adequacy decision (including the EU-US Data Privacy Framework), the European Commission's Standard Contractual Clauses or another lawful transfer mechanism.",
                },
                { text: "You may contact us for more information about the safeguards that apply to your data." },
              ]}
            />

            <LegalSection
              title="8. Data retention and account deletion"
              paragraphs={[
                {
                  text: "We keep your dive log and profile for as long as you have an account. You can delete individual dives in the app at any time. When you delete a dive, we also delete its original data. An imported file is deleted once none of its dives remain in your log.",
                },
                {
                  text: `You can delete your account in the app (Profile → Settings → Delete account) or by emailing ${SUPPORT_EMAIL}. When your account is deleted, we permanently delete your profile, dive log, original dive data and imported files, buddy list, buddy requests, certifications, push tokens and sign-in sessions, and your name is replaced with “Deleted user” wherever other people can still see shared history. Dives your buddies saved in their own logs stay in their logs.`,
                },
                {
                  text: "Residual copies may remain in system backups until those backups are overwritten. Deleting the app from your phone does not delete your account.",
                },
                { text: "Data from earlier versions" },
                {
                  text: `Before version 2.0, DiveBubble was an app for organising dive trips. If you used it then, your trips, trip chats, transport offers and shared expenses are still stored but no longer shown in the app. They are deleted or anonymised with your account, and you can ask us to delete them earlier by emailing ${SUPPORT_EMAIL}.`,
                },
              ]}
            />

            <LegalSection
              title="9. Your rights"
              paragraphs={[
                { text: "Under the GDPR, you have the right to:" },
                {
                  items: [
                    "access your personal data",
                    "correct inaccurate or incomplete data",
                    "request deletion",
                    "restrict certain processing",
                    "object to processing based on legitimate interests",
                    "receive your data in a portable format",
                    "withdraw consent at any time where processing is based on consent",
                    "lodge a complaint with a supervisory authority",
                  ],
                },
                {
                  text: `You can edit most information and delete your account in the app. You can also exercise your rights by emailing ${SUPPORT_EMAIL}. We normally respond within one month; where the law allows a longer period, we will tell you.`,
                },
                {
                  text: "You may lodge a complaint with the data protection authority in your country of residence, place of work or the place of an alleged infringement. In Denmark, this is Datatilsynet.",
                },
              ]}
            />

            <LegalSection
              title="10. Children and teenagers"
              paragraphs={[
                {
                  text: "Many young people dive, so DiveBubble is open to anyone aged 13 or older. If you are younger than the age at which you can consent to online services in your country (between 13 and 16 in the EU, 13 in Denmark), you need permission from a parent or guardian to create an account.",
                },
                {
                  text: "We do not knowingly allow children under 13 to create accounts. A diver under 13 can keep a log on the phone without an account, which sends nothing to us.",
                },
                {
                  text: `If you believe that a child under 13, or a teenager without the required permission, has created an account or given us personal data, contact ${SUPPORT_EMAIL} and we will delete it. A parent or guardian can also exercise these rights on a minor's behalf.`,
                },
              ]}
            />

            <LegalSection
              title="11. Security"
              paragraphs={[
                {
                  text: "We use reasonable technical and organisational measures to protect personal data, including access controls and encryption in transit. No service can guarantee absolute security; contact us if you believe your account or data has been compromised.",
                },
              ]}
            />

            <LegalSection
              title="12. Changes to this policy"
              paragraphs={[
                {
                  text: "We may update this Privacy Policy as DiveBubble develops or the law changes. We will update the effective date and tell you about material changes in the app, on the website or in another appropriate way. If a change requires your consent, we will ask for it separately.",
                },
              ]}
            />

            <div>
              <h2 className="font-serif text-xl font-semibold">13. Contact</h2>
              <p className="mt-2 text-sm text-brand-blue/70">
                For questions, requests or complaints concerning personal data, contact{" "}
                <a href={`mailto:${SUPPORT_EMAIL}`} className="underline underline-offset-2">
                  {SUPPORT_EMAIL}
                </a>
                .
              </p>
            </div>
          </div>
        </section>
      </main>
      <Footer />
    </>
  );
}
