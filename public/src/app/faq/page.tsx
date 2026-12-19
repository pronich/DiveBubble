import { BubbleBackground } from "@/components/BubbleBackground";
import { Header } from "@/components/Header";
import { Footer } from "@/components/Footer";
import { SUPPORT_EMAIL } from "@/lib/constants";

const FAQ_ITEMS = [
  {
    q: "What is DiveBubble?",
    a: "DiveBubble is a simple dive log for your phone. Load dives from your dive computer or write them by hand, see the depth profile of every dive, and link dives with your buddies by QR.",
  },
  {
    q: "Is DiveBubble free?",
    a: "Yes, DiveBubble is free. There are no paid features, and we don't process any payments in the app.",
  },
  {
    q: "Which dive computers work with DiveBubble?",
    a: "Shearwater computers (Peregrine, Perdix, Teric, Petrel and others) connect over Bluetooth: pick the dives you want from the computer's list, and only those are read. Other brands are coming. Until then, import your dives from a file: Garmin Connect (FIT or the exported ZIP), Shearwater Cloud, UDDF, CSV, Diving Log and DiveLog. Tell us which computer you have on the load screen in the app, and we'll know which one to add next.",
  },
  {
    q: "Can I log a dive without a dive computer?",
    a: "Yes. Write the date, place, depth, time and your notes, like in a paper logbook. If you load the same dive from a computer later, DiveBubble adds the chart to your entry instead of making a copy.",
  },
  {
    q: "How do I add a dive to my buddy's log?",
    a: "Open the dive and show its QR. Your buddy scans it, and the dive appears in their log. It works on the boat without internet. If your buddy has already logged the same dive, the two are linked instead of copied, and each diver keeps their own profile and notes. No app yet? The QR opens the dive in a browser.",
  },
  {
    q: "Can someone add dives or buddies to my log without asking?",
    a: "No. Linking a dive sends a buddy request, and a dive someone tags you on arrives as a suggestion you take or decline. Nothing lands in your log, and nobody becomes your buddy, until you say yes.",
  },
  {
    q: "Who can see my profile and my dives?",
    a: "You choose in Profile → Who sees what. Your profile can be visible to your buddies only, or to anyone with the link (handy for showing a dive center). Your log can be just yours, or open to your buddies. Your notes are only ever yours.",
  },
  {
    q: "Do I need an account?",
    a: "No. You can keep a log without one, and your dives stay on your phone. Sign in to back them up and use them on another phone, link dives with buddies by QR, share your profile and import files. Dives you logged before signing in move into your account.",
  },
  {
    q: "Does it work offline?",
    a: "Yes. Log and load dives anywhere, and DiveBubble syncs when you're back online. Linking a dive by QR works without internet too.",
  },
  {
    id: "trips",
    q: "What happened to trips and chats?",
    a: `DiveBubble started as an app for planning dive trips together, with a chat for every trip. Talking to divers, we saw that few of them need an app to plan a trip, but every diver keeps a log, and most dive log apps have grown too complicated. So we rebuilt DiveBubble as a dive log that stays simple. Since version 2.0, trips, their chats and shared expenses are gone from the app. Your account stays as it is. Data from your old trips is kept and deleted together with your account, or earlier if you ask us at ${SUPPORT_EMAIL}.`,
  },
  {
    q: "Where is my data stored, and is it GDPR-compliant?",
    a: `Yes. We're a Danish company, and DiveBubble is built and operated to comply with the GDPR. Your data is stored on managed cloud infrastructure with encryption in transit, and we never sell it or use it for advertising. See our Privacy Policy for the full details, including your rights.`,
  },
  {
    id: "delete-account",
    q: "How do I delete my account or exercise my privacy rights?",
    a: `You can delete your DiveBubble account directly from the app: go to Profile → Settings → Delete account. You can also request deletion by emailing ${SUPPORT_EMAIL}. When your account is deleted, your profile, dive log, buddy list, certifications, gear and sessions are permanently removed. Dives your buddies saved in their own logs stay theirs, and shared history other people can still see is anonymised rather than deleted, so they see "Deleted user" instead of your name. Residual copies may remain temporarily in system backups until those backups are overwritten. For anything else, such as access, correction or other privacy questions, email ${SUPPORT_EMAIL} and we'll respond within a month.`,
  },
  {
    q: "How can I contact support?",
    a: `Email us at ${SUPPORT_EMAIL} and we'll get back to you.`,
  },
];

export default function FaqPage() {
  return (
    <>
      <BubbleBackground />
      <Header />
      <main className="relative flex-1">
        <section className="mx-auto max-w-4xl px-6 pt-16 pb-24">
          <span className="rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-white/70">
            Help
          </span>
          <h1 className="mt-6 font-serif text-5xl font-semibold">Questions, answered.</h1>
          <p className="mt-4 max-w-xl text-white/75">
            Everything you might want to know about DiveBubble. Still stuck? Reach us at{" "}
            <a href={`mailto:${SUPPORT_EMAIL}`} className="underline underline-offset-2 hover:text-white">
              {SUPPORT_EMAIL}
            </a>
            .
          </p>

          <div className="mt-10 overflow-hidden rounded-2xl bg-white text-brand-blue">
            {FAQ_ITEMS.map((item, i) => (
              <details
                key={item.q}
                id={item.id}
                className={`group px-6 py-5 ${i > 0 ? "border-t border-brand-blue/10" : ""}`}
                open={i === 0 || Boolean(item.id)}
              >
                <summary className="flex cursor-pointer list-none items-center justify-between gap-4 font-serif text-lg font-semibold">
                  {item.q}
                  <span className="flex h-6 w-6 flex-none items-center justify-center rounded-full bg-brand-blue/10 text-sm group-open:rotate-45">
                    +
                  </span>
                </summary>
                <p className="mt-3 text-sm text-brand-blue/70">{item.a}</p>
              </details>
            ))}
          </div>
        </section>
      </main>
      <Footer />
    </>
  );
}
