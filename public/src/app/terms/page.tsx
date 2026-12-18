import { BubbleBackground } from "@/components/BubbleBackground";
import { Header } from "@/components/Header";
import { Footer } from "@/components/Footer";
import { LegalSection } from "@/components/LegalSection";
import { COMPANY, LEGAL_EFFECTIVE_DATE, SUPPORT_EMAIL } from "@/lib/constants";

export default function TermsPage() {
  return (
    <>
      <BubbleBackground />
      <Header />
      <main className="relative flex-1">
        <section className="mx-auto max-w-4xl px-6 pt-16 pb-24">
          <span className="rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-white/70">
            Legal
          </span>
          <h1 className="mt-6 font-serif text-5xl font-semibold">Terms &amp; Conditions</h1>
          <p className="mt-4 text-white/60">Effective date: {LEGAL_EFFECTIVE_DATE}</p>

          <div className="mt-10 space-y-8 rounded-2xl bg-white p-8 text-brand-blue sm:p-10">
            <LegalSection
              title="1. Agreement"
              paragraphs={[
                { text: "These Terms of Use (“Terms”) form an agreement between you and:" },
                {
                  items: [
                    `Legal name: ${COMPANY.legalName}, ${COMPANY.legalForm}`,
                    `CVR: ${COMPANY.cvr}`,
                    `Address: ${COMPANY.address}`,
                    `Email: ${SUPPORT_EMAIL}`,
                    `Website: ${COMPANY.website}`,
                  ],
                },
                { text: "These Terms apply to the DiveBubble mobile app and the pages on divebubble.io." },
                {
                  text: "By creating an account or using DiveBubble, you agree to these Terms. If you are an EU consumer, these Terms do not limit statutory rights that cannot legally be excluded or waived.",
                },
                { text: "Our Privacy Policy explains how we process personal data." },
              ]}
            />

            <LegalSection
              title="2. The service"
              paragraphs={[
                { text: "DiveBubble is a dive log. It lets you:" },
                {
                  items: [
                    "record dives by hand, load them from a supported dive computer or import them from files",
                    "see each dive's depth profile and other data recorded by your dive computer",
                    "link dives with your buddies by QR code and keep a buddy list",
                    "keep a diver profile with your certifications and share it by QR code or link",
                    "share a dive as a picture or a web page",
                  ],
                },
                {
                  text: "You can use the dive log without an account; your dives are then stored only on your phone. Features that need our servers require an account.",
                },
                { text: "DiveBubble is free. Features may change as DiveBubble develops." },
              ]}
            />

            <LegalSection
              title="3. Eligibility and accounts"
              paragraphs={[
                {
                  text: "You must be at least 13 years old to create a DiveBubble account. If you are under 18, or under the age at which you can consent to online services in your country, a parent or guardian must agree to these Terms for you. By creating an account, you confirm that you meet these requirements.",
                },
                {
                  text: "You may sign in with Google, Apple or an email code. You are responsible for keeping access to your sign-in method and for activity in your DiveBubble account.",
                },
                { text: "You must provide accurate information and must not impersonate another person." },
              ]}
            />

            <LegalSection
              title="4. Diving and safety"
              paragraphs={[
                { text: "Diving involves inherent risks. DiveBubble is a record of dives you have already made. It is not:" },
                {
                  items: [
                    "a dive computer or a dive planning tool",
                    "a source of decompression or safety advice",
                    "a certifying agency or a proof of certification",
                    "a dive operator, instructor or medical professional",
                    "an emergency or rescue service",
                  ],
                },
                {
                  text: "Dive data shown in DiveBubble comes from your dive computer, the files you import or what you type, and may be incomplete or inaccurate after transfer or conversion. Do not use it to plan dives or make decompression or safety decisions.",
                },
                {
                  text: "Certifications, experience and dive counts in a profile are self-reported. DiveBubble does not verify them, and a dive center or another diver must not rely on them as proof of qualification.",
                },
                {
                  text: "You are responsible for diving within your training and experience, assessing your medical fitness and following applicable safety rules. In an emergency, contact the emergency services directly.",
                },
              ]}
            />

            <LegalSection
              title="5. Buddies and shared dives"
              paragraphs={[
                {
                  text: "When you link a dive by QR code, the dive's details (but not your notes) are added to the other diver's log. They become your buddy only after confirming. A dive suggested from your buddy list is added only if the other diver accepts it.",
                },
                {
                  text: "Once a dive is in another diver's log, it is their copy. Deleting your dive or your account does not remove it from their log.",
                },
                {
                  text: "Anyone who sees a dive's QR code or link can open that dive on the web. Only share it with people you want to see it.",
                },
              ]}
            />

            <LegalSection
              title="6. Your content"
              paragraphs={[
                {
                  text: "You retain ownership of content you submit, including your dive log, profile information, notes and photos.",
                },
                {
                  text: `You grant ${COMPANY.legalName} a non-exclusive, worldwide, royalty-free licence to host, store, reproduce, display and transmit that content only as necessary to:`,
                },
                {
                  items: [
                    "operate and provide DiveBubble",
                    "display it to the audiences you selected",
                    "maintain and secure the service",
                    "comply with legal obligations",
                    "enforce these Terms",
                  ],
                },
                {
                  text: "This licence ends when the content is deleted, except where limited retention is technically or legally necessary or where content has been anonymised.",
                },
                {
                  text: "You are responsible for your content and must have the rights and permissions necessary to share it. This includes permission to upload photographs of other identifiable people.",
                },
              ]}
            />

            <LegalSection
              title="7. Acceptable use"
              paragraphs={[
                { text: "You must not:" },
                {
                  items: [
                    "use DiveBubble for an unlawful or fraudulent purpose",
                    "harass, threaten, exploit or endanger another person",
                    "impersonate another person or misrepresent your qualifications",
                    "publish illegal, defamatory, infringing or deceptive content",
                    "upload content without the necessary rights or permission",
                    "expose another person's private information without permission",
                    "send spam or unsolicited advertising",
                    "interfere with the operation or security of DiveBubble",
                    "attempt to gain unauthorised access to accounts or systems",
                    "scrape, reverse engineer or overload the service, except where applicable law expressly permits an activity that cannot be restricted by contract",
                    "link dives or send buddy requests to people who do not want them",
                  ],
                },
              ]}
            />

            <LegalSection
              title="8. Reporting and enforcement"
              paragraphs={[
                {
                  text: `If you believe content or conduct is illegal, unsafe or violates these Terms, contact ${SUPPORT_EMAIL} and provide enough information for us to identify and review it.`,
                },
                { text: "You can also block another diver from their buddy page." },
                { text: "We may review reports and take proportionate action, including:" },
                {
                  items: [
                    "removing content",
                    "limiting access to a feature",
                    "suspending or terminating an account",
                    "preserving information where necessary for a legal claim",
                    "notifying competent authorities where required by law",
                  ],
                },
                { text: "We are not required to monitor all content or verify all user-submitted information." },
              ]}
            />

            <LegalSection
              title="9. Intellectual property"
              paragraphs={[
                {
                  text: `DiveBubble, its software, design, branding and other materials provided by ${COMPANY.legalName} are owned by ${COMPANY.legalName} or its licensors.`,
                },
                {
                  text: "These Terms give you a limited, personal, non-exclusive and revocable right to use DiveBubble for its intended purpose. They do not transfer ownership of DiveBubble or its intellectual property to you.",
                },
              ]}
            />

            <LegalSection
              title="10. Availability and changes to the service"
              paragraphs={[
                {
                  text: "We aim to provide a reliable service but do not guarantee that DiveBubble will always be available, uninterrupted or error-free.",
                },
                {
                  text: "We may modify, suspend or discontinue features for operational, security, legal or business reasons. Where reasonably possible, we will provide notice if a change materially affects active users.",
                },
                { text: "Nothing in this section limits rights or remedies that cannot be excluded under consumer law." },
              ]}
            />

            <LegalSection
              title="11. Suspension, termination and account deletion"
              paragraphs={[
                { text: "You may stop using DiveBubble at any time. Deleting the app does not delete your account." },
                {
                  text: "You may delete your account through the app or contact us for assistance. Account deletion is handled in accordance with our Privacy Policy.",
                },
                { text: "We may suspend or terminate an account where we reasonably believe that:" },
                {
                  items: [
                    "these Terms have been materially or repeatedly violated",
                    "the account creates a safety or security risk",
                    "continued access may harm another person or DiveBubble",
                    "suspension or termination is required by law",
                  ],
                },
                { text: "Where appropriate and legally permitted, we will provide notice or an opportunity to address the issue." },
              ]}
            />

            <LegalSection
              title="12. Liability"
              paragraphs={[
                {
                  text: `DiveBubble is a tool for keeping a dive log. ${COMPANY.legalName} does not organise, supervise or operate dives.`,
                },
                { text: `To the extent permitted by law, ${COMPANY.legalName} is not responsible for:` },
                {
                  items: [
                    "the acts or omissions of other users",
                    "decisions made on the basis of dive data shown in DiveBubble",
                    "dive data that is incomplete or inaccurate after transfer from a dive computer or file",
                    "inaccurate user-submitted information",
                    "loss of dives kept only on your phone without an account",
                    "indirect or consequential losses that were not reasonably foreseeable",
                  ],
                },
                {
                  text: "Nothing in these Terms excludes or limits liability where doing so would be unlawful, including liability for fraud or for death or personal injury caused by our negligence.",
                },
                { text: "Your mandatory consumer rights remain unaffected." },
              ]}
            />

            <LegalSection
              title="13. Changes to these Terms"
              paragraphs={[
                { text: "We may update these Terms to reflect changes to DiveBubble, our business or applicable law." },
                {
                  text: "We will publish the updated Terms and revise the effective date. We will notify users of material changes through the app, website or another appropriate method before they take effect where reasonably required.",
                },
                { text: "If you do not agree to material changes, you may stop using DiveBubble and delete your account." },
              ]}
            />

            <LegalSection
              title="14. Governing law and disputes"
              paragraphs={[
                { text: "These Terms are governed by Danish law." },
                {
                  text: "If you are a consumer residing in the EU or EEA, this choice does not deprive you of mandatory protections provided by the law of your country of residence or any courts available to you under applicable consumer law.",
                },
                {
                  text: `Before starting formal proceedings, you may contact ${SUPPORT_EMAIL} so that we can try to resolve the matter.`,
                },
              ]}
            />

            <LegalSection
              title="15. Severability"
              paragraphs={[
                { text: "If any provision of these Terms is found invalid or unenforceable, the remaining provisions remain in effect." },
              ]}
            />

            <div>
              <h2 className="font-serif text-xl font-semibold">16. Contact</h2>
              <p className="mt-2 text-sm text-brand-blue/70">
                For questions concerning these Terms, contact{" "}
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
