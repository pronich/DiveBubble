import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const fr: Dictionary = {
  meta: {
    homeTitle: "DiveBubble : un carnet de plongée qui reste simple",
    homeDescription:
      "DiveBubble est un carnet de plongée simple. Chargez vos plongées depuis votre ordinateur de plongée et liez-les à vos buddies.",
    faqTitle: "Questions fréquentes",
    faqDescription:
      "Réponses sur DiveBubble : ordinateurs de plongée, buddies, confidentialité, usage hors ligne et compte.",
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
    text: "DiveBubble devient un carnet de plongée : les voyages et les chats disparaissent.",
    link: "Pourquoi ce changement",
  },
  comingSoon: {
    label: "Bientôt",
    title: "Le nouveau DiveBubble est en cours de validation sur l'App Store et Google Play.",
    body: "Vous pourrez le télécharger ici dans quelques jours.",
  },
  download: {
    scan: "Scannez pour télécharger",
    title: "Téléchargez l'app",
    subtitle: "et gardez un carnet de plongée simple.",
  },
  home: {
    badge: "Carnet de plongée",
    title: "Un carnet de plongée qui reste simple.",
    lead: "Date, lieu, profondeur, durée et vos notes, comme dans un carnet papier. Tout le reste vient de votre ordinateur de plongée. Liez vos plongées à vos buddies par QR, directement sur le bateau.",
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
        title: "Chargez vos plongées",
        body: "Shearwater en Bluetooth, ou import depuis Garmin, Shearwater Cloud, UDDF et d'autres carnets.",
      },
      {
        title: "Chaque plongée en détail",
        body: "Parcourez le profil de profondeur du doigt. Température, NDL et paliers de déco quand votre ordinateur les enregistre.",
      },
      {
        title: "Plongé ensemble",
        body: "Votre buddy scanne le QR de la plongée sur le bateau, et elle arrive dans son carnet. Sans internet.",
      },
      {
        title: "Partagez la plongée",
        body: "Une image sur votre photo ou le profil de profondeur, prête pour n'importe quel chat ou story.",
      },
    ],
  },
  faq: {
    badge: "Aide",
    title: "Vos questions, nos réponses.",
    intro: "Tout ce que vous voulez savoir sur DiveBubble. Encore une question ? Écrivez-nous à",
    items: [
      {
        q: "Qu'est-ce que DiveBubble ?",
        a: "DiveBubble est un carnet de plongée simple pour votre téléphone. Chargez vos plongées depuis votre ordinateur de plongée ou saisissez-les à la main, voyez le profil de profondeur de chaque plongée et liez vos plongées à vos buddies par QR.",
      },
      {
        q: "DiveBubble est-il gratuit ?",
        a: "Oui, DiveBubble est gratuit. Il n'y a aucune fonction payante, et nous ne traitons aucun paiement dans l'app.",
      },
      {
        q: "Quels ordinateurs de plongée fonctionnent avec DiveBubble ?",
        a: "Les ordinateurs Shearwater (Peregrine, Perdix, Teric, Petrel et d'autres) se connectent en Bluetooth : choisissez les plongées voulues dans la liste de l'ordinateur, et seules celles-ci sont lues. D'autres marques arrivent. En attendant, importez vos plongées depuis un fichier : Garmin Connect (FIT ou le ZIP exporté), Shearwater Cloud, UDDF, CSV, Diving Log et DiveLog. Indiquez-nous votre ordinateur sur l'écran de chargement de l'app, et nous saurons lequel ajouter ensuite.",
      },
      {
        q: "Puis-je enregistrer une plongée sans ordinateur de plongée ?",
        a: "Oui. Saisissez la date, le lieu, la profondeur, la durée et vos notes, comme dans un carnet papier. Si vous chargez plus tard la même plongée depuis un ordinateur, DiveBubble ajoute le profil à votre entrée au lieu de créer une copie.",
      },
      {
        q: "Comment ajouter une plongée au carnet de mon buddy ?",
        a: "Ouvrez la plongée et montrez son QR. Votre buddy le scanne, et la plongée apparaît dans son carnet. Ça marche sur le bateau sans internet. Si votre buddy a déjà enregistré la même plongée, les deux sont liées au lieu d'être copiées, et chacun garde son propre profil et ses notes. Pas encore l'app ? Le QR ouvre la plongée dans un navigateur.",
      },
      {
        q: "Quelqu'un peut-il ajouter des plongées ou des buddies à mon carnet sans me demander ?",
        a: "Non. Lier une plongée envoie une demande de buddy, et une plongée sur laquelle quelqu'un vous identifie arrive comme une suggestion que vous acceptez ou refusez. Rien n'entre dans votre carnet, et personne ne devient votre buddy, tant que vous n'avez pas dit oui.",
      },
      {
        q: "Qui peut voir mon profil et mes plongées ?",
        a: "C'est vous qui choisissez dans Profil → Qui voit quoi. Votre profil peut être visible par vos buddies seulement, ou par toute personne ayant le lien (pratique pour le montrer dans un centre de plongée). Votre carnet peut rester privé ou être ouvert à vos buddies. Vos notes ne sont jamais visibles que par vous.",
      },
      {
        q: "Ai-je besoin d'un compte ?",
        a: "Non. Vous pouvez tenir un carnet sans compte, et vos plongées restent sur votre téléphone. Connectez-vous pour les sauvegarder et les retrouver sur un autre téléphone, lier des plongées à vos buddies par QR, partager votre profil et importer des fichiers. Les plongées enregistrées avant la connexion passent dans votre compte.",
      },
      {
        q: "Est-ce que ça marche hors ligne ?",
        a: "Oui. Enregistrez et chargez vos plongées n'importe où, et DiveBubble synchronise dès que vous êtes de nouveau en ligne. Lier une plongée par QR fonctionne aussi sans internet.",
      },
      {
        id: "trips",
        q: "Que sont devenus les voyages et les chats ?",
        a: `DiveBubble est né comme une app pour organiser des voyages de plongée ensemble, avec un chat pour chaque voyage. En parlant avec des plongeurs, nous avons vu que peu d'entre eux ont besoin d'une app pour organiser un voyage, mais que chaque plongeur tient un carnet, et que la plupart des apps de carnet sont devenues trop compliquées. Nous avons donc refait DiveBubble en carnet de plongée qui reste simple. Depuis la version 2.0, les voyages, leurs chats et les dépenses partagées ont disparu de l'app. Votre compte reste le même. Les données de vos anciens voyages sont conservées et supprimées avec votre compte, ou plus tôt si vous nous le demandez à ${SUPPORT_EMAIL}.`,
      },
      {
        q: "Où sont stockées mes données, et est-ce conforme au RGPD ?",
        a: "Oui. Nous sommes une entreprise danoise, et DiveBubble est conçu et exploité conformément au RGPD. Vos données sont stockées sur une infrastructure cloud gérée, chiffrées en transit, et nous ne les vendons jamais ni ne les utilisons pour de la publicité. Consultez notre Politique de confidentialité (en anglais) pour tous les détails, y compris vos droits.",
      },
      {
        id: "delete-account",
        q: "Comment supprimer mon compte ou exercer mes droits ?",
        a: `Vous pouvez supprimer votre compte DiveBubble directement dans l'app : Profil → Réglages → Supprimer le compte. Vous pouvez aussi demander la suppression en écrivant à ${SUPPORT_EMAIL}. Quand votre compte est supprimé, votre profil, votre carnet, votre liste de buddies, vos certifications, votre équipement et vos sessions sont définitivement effacés. Les plongées que vos buddies ont enregistrées dans leurs propres carnets restent les leurs, et l'historique partagé que d'autres peuvent encore voir est anonymisé plutôt que supprimé : ils voient « Utilisateur supprimé » à la place de votre nom. Des copies résiduelles peuvent rester temporairement dans les sauvegardes jusqu'à ce qu'elles soient écrasées. Pour toute autre demande, comme l'accès, la rectification ou d'autres questions de confidentialité, écrivez à ${SUPPORT_EMAIL} et nous répondrons sous un mois.`,
      },
      {
        q: "Comment contacter le support ?",
        a: `Écrivez-nous à ${SUPPORT_EMAIL} et nous vous répondrons.`,
      },
    ],
  },
};

export default fr;
