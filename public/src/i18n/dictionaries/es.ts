import { SUPPORT_EMAIL } from "@/lib/constants";
import type { Dictionary } from "./en";

const es: Dictionary = {
  meta: {
    homeTitle: "DiveBubble: un registro de inmersiones sin complicaciones",
    homeDescription:
      "DiveBubble es un registro de inmersiones sencillo. Carga inmersiones de tu ordenador de buceo y enlázalas con tus buddies.",
    faqTitle: "Preguntas frecuentes",
    faqDescription:
      "Respuestas sobre DiveBubble: ordenadores de buceo, buddies, privacidad, uso sin conexión y tu cuenta.",
  },
  nav: {
    faq: "FAQ",
    privacy: "Privacidad",
    terms: "Términos",
    openMenu: "Abrir menú",
    closeMenu: "Cerrar menú",
    language: "Idioma",
  },
  banner: {
    text: "DiveBubble se convierte en un registro de inmersiones: los viajes y los chats desaparecen.",
    link: "Por qué cambiamos",
  },
  comingSoon: {
    label: "Muy pronto",
    title: "La nueva versión de DiveBubble está en revisión en el App Store y Google Play.",
    body: "En unos días podrás descargarla aquí.",
  },
  download: {
    scan: "Escanea para descargar",
    title: "Descarga la app",
    subtitle: "y lleva tu registro de inmersiones sin complicaciones.",
  },
  home: {
    badge: "Registro de inmersiones",
    title: "Un registro de inmersiones sin complicaciones.",
    lead: "Fecha, lugar, profundidad, tiempo y tus notas, como en una bitácora de papel. Todo lo demás viene de tu ordenador de buceo. Enlaza tus inmersiones con las de tus compañeros por código QR.",
    card: {
      date: "Sáb 14 dic · Inmersión 128",
      stats: [
        ["18,4 m", "Prof. máx."],
        ["47 min", "Tiempo"],
        ["12 °C", "Agua"],
      ],
      divedWith: "Buceaste con",
      and: "y",
      buddies: ["Alex", "María"],
    },
    features: [
      {
        title: "Carga tus inmersiones",
        body: "Desde Shearwater por Bluetooth, o impórtalas desde Garmin, Shearwater Cloud, archivos UDDF y otros registros de buceo.",
      },
      {
        title: "Cada inmersión al detalle",
        body: "Desliza el dedo por el perfil de profundidad. Consulta también la temperatura, el límite sin descompresión (NDL) y las paradas de descompresión si tu ordenador los registra.",
      },
      {
        title: "Buceasteis juntos",
        body: "Tu compañero escanea el código QR de la inmersión y esta aparece en su registro. Sin necesidad de internet.",
      },
      {
        title: "Comparte la inmersión",
        body: "Una imagen con los datos de tu inmersión sobre tu foto o el gráfico de profundidad, lista para compartir en cualquier chat o historia.",
      },
    ],
  },
  faq: {
    badge: "Ayuda",
    title: "Preguntas, respondidas.",
    intro: "Todo lo que quieras saber sobre DiveBubble. ¿Aún tienes dudas? Escríbenos a",
    items: [
      {
        q: "¿Qué es DiveBubble?",
        a: "DiveBubble es una bitácora de buceo sencilla para tu móvil. Carga inmersiones de tu ordenador de buceo o escríbelas a mano, mira el perfil de profundidad de cada inmersión y enlaza inmersiones con tus buddies por QR.",
      },
      {
        q: "¿DiveBubble es gratis?",
        a: "Sí, DiveBubble es gratis. No hay funciones de pago y no procesamos ningún pago en la app.",
      },
      {
        q: "¿Qué ordenadores de buceo funcionan con DiveBubble?",
        a: "Los ordenadores Shearwater (Peregrine, Perdix, Teric, Petrel y otros) se conectan por Bluetooth: elige las inmersiones que quieras en la lista del ordenador y solo se leen esas. Otras marcas llegarán más adelante. Mientras tanto, importa tus inmersiones desde un archivo: Garmin Connect (FIT o el ZIP exportado), Shearwater Cloud, UDDF, CSV, Diving Log y DiveLog. Dinos qué ordenador tienes en la pantalla de carga de la app y sabremos cuál añadir después.",
      },
      {
        q: "¿Puedo registrar una inmersión sin ordenador de buceo?",
        a: "Sí. Escribe la fecha, el lugar, la profundidad, el tiempo y tus notas, como en una bitácora de papel. Si más tarde cargas la misma inmersión desde un ordenador, DiveBubble añade el gráfico a tu registro en lugar de crear una copia.",
      },
      {
        q: "¿Cómo añado una inmersión a la bitácora de mi buddy?",
        a: "Abre la inmersión y muestra su QR. Tu buddy lo escanea y la inmersión aparece en su bitácora. Funciona sin internet. Si tu buddy ya registró la misma inmersión, las dos se enlazan en lugar de copiarse, y cada uno conserva su propio perfil y sus notas. ¿Aún no tiene la app? El QR abre la inmersión en el navegador.",
      },
      {
        q: "¿Alguien puede añadir inmersiones o buddies a mi bitácora sin preguntar?",
        a: "No. Enlazar una inmersión envía una solicitud de buddy, y una inmersión en la que alguien te etiqueta llega como una sugerencia que aceptas o rechazas. Nada entra en tu bitácora, y nadie se convierte en tu buddy, hasta que digas que sí.",
      },
      {
        q: "¿Quién puede ver mi perfil y mis inmersiones?",
        a: "Tú eliges en Perfil → Quién ve qué. Tu perfil puede ser visible solo para tus buddies o para cualquiera con el enlace (útil para enseñarlo en un centro de buceo). Tu bitácora puede ser solo tuya o abierta a tus buddies. Tus notas son siempre solo tuyas.",
      },
      {
        q: "¿Necesito una cuenta?",
        a: "No. Puedes llevar una bitácora sin cuenta y tus inmersiones se quedan en tu móvil. Inicia sesión para guardar una copia y usarlas en otro móvil, enlazar inmersiones con buddies por QR, compartir tu perfil e importar archivos. Las inmersiones que registraste antes de iniciar sesión pasan a tu cuenta.",
      },
      {
        q: "¿Funciona sin conexión?",
        a: "Sí. Registra y carga inmersiones en cualquier sitio, y DiveBubble se sincroniza cuando vuelves a tener conexión. Enlazar una inmersión por QR también funciona sin internet.",
      },
      {
        id: "trips",
        q: "¿Qué ha pasado con los viajes y los chats?",
        a: `DiveBubble nació como una app para planificar viajes de buceo en grupo, con un chat para cada viaje. Hablando con buceadores, vimos que pocos necesitan una app para planificar un viaje, pero todos llevan una bitácora, y la mayoría de las apps de bitácora se han vuelto demasiado complicadas. Así que rehicimos DiveBubble como un registro de inmersiones sin complicaciones. Desde la versión 2.0, los viajes, sus chats y los gastos compartidos ya no están en la app. Tu cuenta sigue igual. Los datos de tus viajes anteriores se conservan y se eliminan junto con tu cuenta, o antes si nos lo pides en ${SUPPORT_EMAIL}.`,
      },
      {
        q: "¿Dónde se guardan mis datos? ¿Cumple con el RGPD?",
        a: "Sí. Somos una empresa danesa, y DiveBubble está diseñado y gestionado para cumplir con el RGPD. Tus datos se guardan en una infraestructura en la nube gestionada, cifrados en tránsito, y nunca los vendemos ni los usamos para publicidad. Consulta nuestra Política de privacidad (en inglés) para ver todos los detalles, incluidos tus derechos.",
      },
      {
        id: "delete-account",
        q: "¿Cómo elimino mi cuenta o ejerzo mis derechos de privacidad?",
        a: `Puedes eliminar tu cuenta de DiveBubble desde la app: ve a Perfil → Ajustes → Eliminar cuenta. También puedes pedir la eliminación escribiendo a ${SUPPORT_EMAIL}. Al eliminar tu cuenta, se borran de forma permanente tu perfil, tu bitácora, tu lista de buddies, tus certificaciones, tu equipo y tus sesiones. Las inmersiones que tus buddies guardaron en sus bitácoras siguen siendo suyas, y el historial compartido que otras personas aún pueden ver se anonimiza en lugar de borrarse, así que verán "Usuario eliminado" en lugar de tu nombre. Pueden quedar copias residuales temporalmente en las copias de seguridad hasta que se sobrescriban. Para cualquier otra cosa, como acceso, rectificación u otras cuestiones de privacidad, escribe a ${SUPPORT_EMAIL} y te responderemos en el plazo de un mes.`,
      },
      {
        q: "¿Cómo contacto con soporte?",
        a: `Escríbenos a ${SUPPORT_EMAIL} y te responderemos.`,
      },
    ],
  },
};

export default es;
