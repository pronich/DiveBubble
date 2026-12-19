import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const fr: Dictionary = {
  meta: {
    homeTitle: "DiveBubble : un carnet de plongée qui reste simple",
    homeDescription:
      "DiveBubble est un carnet de plongée simple. Importe tes plongées depuis ton ordinateur de plongée et associe-les à celles de tes binômes.",
    faqTitle: "Questions fréquentes",
    faqDescription:
      "Réponses sur DiveBubble : ordinateurs de plongée, binômes, confidentialité, usage hors ligne et compte.",
  },
  nav: {
    faq: "FAQ",
    privacy: "Confidentialité",
    terms: "Conditions",
    openMenu: "Ouvrir le menu",
    closeMenu: "Fermer le menu",
    language: "Langue",
  },
  banner: {
    text: "DiveBubble devient un carnet de plongée : les voyages et les discussions disparaissent.",
    link: "Pourquoi ce changement",
  },
  comingSoon: {
    label: "Bientôt disponible",
    title: "La nouvelle version de DiveBubble est en cours de validation sur l'App Store et Google Play.",
    body: "Tu pourras la télécharger ici dans quelques jours.",
  },
  download: {
    scan: "Scanne pour télécharger",
    title: "Télécharge l'app",
    subtitle: "et garde un carnet de plongée simple.",
  },
  home: {
    badge: "Carnet de plongée",
    title: "Un carnet de plongée qui reste simple.",
    lead: "La date, le lieu, la profondeur, la durée et tes notes, comme dans un carnet papier. Tout le reste vient de ton ordinateur de plongée. Associe tes plongées à celles de tes binômes par QR code.",
    card: {
      date: "Sam. 14 déc. · Plongée 128",
      stats: [
        ["18,4 m", "Prof. max"],
        ["47 min", "Durée"],
        ["12 °C", "Eau"],
      ],
      divedWith: "Plongée avec",
      and: "et",
      buddies: ["Alex", "Maria"],
    },
    features: [
      {
        title: "Importe tes plongées",
        body: "Depuis Shearwater en Bluetooth, ou depuis Garmin, Shearwater Cloud, des fichiers UDDF et d'autres carnets de plongée.",
      },
      {
        title: "Chaque plongée en détail",
        body: "Fais glisser ton doigt sur le profil de profondeur. Consulte aussi la température, le temps restant sans décompression (NDL) et les paliers de décompression si ton ordinateur les enregistre.",
      },
      {
        title: "Vous avez plongé ensemble",
        body: "Ton binôme scanne le QR code de la plongée, et elle apparaît dans son carnet. Pas besoin d'internet.",
      },
      {
        title: "Partage ta plongée",
        body: "Une image avec les données de ta plongée sur ta photo ou le graphique de profondeur, prête à partager dans une discussion ou une story.",
      },
    ],
  },
  faq: {
    badge: "Aide",
    title: "Tes questions, nos réponses.",
    intro: "Tout ce que tu veux savoir sur DiveBubble. Encore une question ? Écris-nous à",
    items: [
      {
        q: "Qu'est-ce que DiveBubble ?",
        a: "DiveBubble est un carnet de plongée simple pour ton téléphone. Importe tes plongées depuis ton ordinateur de plongée ou saisis-les à la main, consulte le profil de profondeur de chaque plongée et associe tes plongées à celles de tes binômes par QR code.",
      },
      {
        q: "DiveBubble est-il gratuit ?",
        a: "Oui, DiveBubble est gratuit. Il n'y a aucune fonction payante, et nous ne traitons aucun paiement dans l'app.",
      },
      {
        q: "Quels ordinateurs de plongée fonctionnent avec DiveBubble ?",
        a: "Les ordinateurs Shearwater (Peregrine, Perdix, Teric, Petrel et d'autres) se connectent en Bluetooth : choisis les plongées voulues dans la liste de l'ordinateur, et seules celles-ci sont lues. D'autres marques arrivent. En attendant, importe tes plongées depuis un fichier : Garmin Connect (FIT ou le ZIP exporté), Shearwater Cloud, UDDF, CSV, Diving Log et DiveLog. Indique-nous ton ordinateur sur l'écran d'import de l'app, et nous saurons lequel ajouter ensuite.",
      },
      {
        q: "Puis-je enregistrer une plongée sans ordinateur de plongée ?",
        a: "Oui. Saisis la date, le lieu, la profondeur, la durée et tes notes, comme dans un carnet papier. Si tu importes plus tard la même plongée depuis un ordinateur, DiveBubble ajoute le profil à ton entrée au lieu de créer une copie.",
      },
      {
        q: "Comment ajouter une plongée au carnet de mon binôme ?",
        a: "Ouvre la plongée et montre son QR code. Ton binôme le scanne, et la plongée apparaît dans son carnet. Ça marche sans internet. Si ton binôme a déjà enregistré la même plongée, les deux sont associées au lieu d'être copiées, et chacun garde son propre profil et ses notes. Pas encore l'app ? Le QR code ouvre la plongée dans un navigateur.",
      },
      {
        q: "Quelqu'un peut-il ajouter des plongées ou des binômes à mon carnet sans me demander ?",
        a: "Non. Associer une plongée envoie une demande de binôme, et une plongée sur laquelle quelqu'un t'identifie arrive comme une suggestion que tu acceptes ou refuses. Rien n'entre dans ton carnet, et personne ne devient ton binôme, tant que tu n'as pas dit oui.",
      },
      {
        q: "Qui peut voir mon profil et mes plongées ?",
        a: "C'est toi qui choisis dans Profil → Qui voit quoi. Ton profil peut être visible par tes binômes seulement, ou par toute personne ayant le lien (pratique pour le montrer dans un centre de plongée). Ton carnet peut rester privé ou être ouvert à tes binômes. Tes notes ne sont jamais visibles que par toi.",
      },
      {
        q: "Ai-je besoin d'un compte ?",
        a: "Non. Tu peux tenir un carnet sans compte, et tes plongées restent sur ton téléphone. Connecte-toi pour les sauvegarder et les retrouver sur un autre téléphone, associer des plongées à tes binômes par QR code, partager ton profil et importer des fichiers. Les plongées enregistrées avant la connexion passent dans ton compte.",
      },
      {
        q: "Est-ce que ça marche hors ligne ?",
        a: "Oui. Enregistre et importe tes plongées n'importe où, et DiveBubble synchronise dès que tu es de nouveau en ligne. Associer une plongée par QR code fonctionne aussi sans internet.",
      },
      {
        id: "trips",
        q: "Que sont devenus les voyages et les discussions ?",
        a: `DiveBubble est né comme une app pour organiser des voyages de plongée ensemble, avec une discussion pour chaque voyage. En parlant avec des plongeurs, nous avons vu que peu d'entre eux ont besoin d'une app pour organiser un voyage, mais que chaque plongeur tient un carnet, et que la plupart des apps de carnet sont devenues trop compliquées. Nous avons donc refait DiveBubble en carnet de plongée qui reste simple. Depuis la version 2.0, les voyages, leurs discussions et les dépenses partagées ont disparu de l'app. Ton compte reste le même. Les données de tes anciens voyages sont conservées et supprimées avec ton compte, ou plus tôt si tu nous le demandes à ${SUPPORT_EMAIL}.`,
      },
      {
        q: "Où sont stockées mes données, et est-ce conforme au RGPD ?",
        a: "Oui. Nous sommes une entreprise danoise, et DiveBubble est conçu et exploité conformément au RGPD. Tes données sont stockées sur une infrastructure cloud gérée, chiffrées en transit, et nous ne les vendons jamais ni ne les utilisons pour de la publicité. Consulte notre Politique de confidentialité (en anglais) pour tous les détails, y compris tes droits.",
      },
      {
        id: "delete-account",
        q: "Comment supprimer mon compte ou exercer mes droits ?",
        a: `Tu peux supprimer ton compte DiveBubble directement dans l'app : Profil → Réglages → Supprimer le compte. Tu peux aussi demander la suppression en écrivant à ${SUPPORT_EMAIL}. Quand ton compte est supprimé, ton profil, ton carnet, ta liste de binômes, tes certifications, ton équipement et tes sessions sont définitivement effacés. Les plongées que tes binômes ont enregistrées dans leurs propres carnets restent les leurs, et l'historique partagé que d'autres peuvent encore voir est anonymisé plutôt que supprimé : ils voient « Utilisateur supprimé » à la place de ton nom. Des copies résiduelles peuvent rester temporairement dans les sauvegardes jusqu'à ce qu'elles soient écrasées. Pour toute autre demande, comme l'accès, la rectification ou d'autres questions de confidentialité, écris à ${SUPPORT_EMAIL} et nous répondrons sous un mois.`,
      },
      {
        q: "Comment contacter le support ?",
        a: `Écris-nous à ${SUPPORT_EMAIL} et nous te répondrons.`,
      },
    ],
  },
};

export default fr;
